import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/constants/cache_constants.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/database/user_cache_service.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/repositories/verify_account_repository.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_state.dart';
import 'package:taskora_provider/features/location/domain/services/location_update_service.dart';

class VerifyAccountCubit extends Cubit<VerifyAccountState> {
  VerifyAccountCubit(this._userCubit)
    : super(const VerifyAccountState.initial());

  static VerifyAccountCubit get(BuildContext context) =>
      BlocProvider.of<VerifyAccountCubit>(context);

  final VerifyAccountRepository _verifyRepository =
      di<VerifyAccountRepository>();
  final LocationUpdateService _locationUpdateService =
      di<LocationUpdateService>();
  final UserCubit _userCubit;

  Future<void> verifyAccount({
    required String phone,
    required String otp,
  }) async {
    emit(const VerifyAccountState.loading());

    try {
      // Get FCM token from cache or Firebase
      String? fcmToken = await CacheHelper.getSecuredString(
        CacheConstants.fcmToken,
      );
      if (fcmToken == null || fcmToken.isEmpty) {
        try {
          fcmToken = await FirebaseMessaging.instance.getToken();
          if (fcmToken != null && fcmToken.isNotEmpty) {
            await CacheHelper.setSecuredString(
              CacheConstants.fcmToken,
              fcmToken,
            );
          }
        } catch (e) {
          logE('Failed to get FCM token: $e');
        }
      }

      final requestModel = VerifyAccountRequestModel(
        phone: phone,
        otp: otp,
        fcmDeviceToken: fcmToken,
      );
      final response = await _verifyRepository.verify(requestModel);

      if (response.success) {
        final data = response.data;
        final token = data?.accessToken;
        final user = data?.user;

        if (user == null) {
          emit(const VerifyAccountState.error(message: "User data not found"));
          return;
        }

        if (user.role != "technician") {
          logI("<<<<<<<<<< User role is not technician >>>>>>>>>>>>>>>>");
          emit(
            const VerifyAccountState.error(
              message: "User role is not technician",
            ),
          );
          return;
        }

        logI("<<<<<<<<<< User role is technician >>>>>>>>>>>>>>>>");

        if (token != null && token.isNotEmpty) {
          await CacheHelper.setSecuredString(
            ApiConstants.accessTokenKey,
            token,
          );
        }

        // Save user to cache
        await UserCacheService.saveUser(user);

        // Update UserCubit to refresh UI with new user data
        await _userCubit.updateUser(user);

        // Update location after successful verification
        try {
          await _locationUpdateService.updateUserLocation();
        } catch (e) {
          // Log error but don't fail the verification process
          logE('Failed to update location after verification: $e');
        }

        emit(VerifyAccountState.success(message: response.message ?? ''));
      } else {
        emit(
          VerifyAccountState.error(
            message: response.message ?? 'Verification failed',
          ),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(VerifyAccountState.error(message: errorMessage));
    } catch (e) {
      emit(VerifyAccountState.error(message: e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['errors'] is Map<String, dynamic>) {
        final errorsMap = data['errors'] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join('\n');
      }
      if (data['message'] != null) {
        return data['message'].toString();
      }
    }
    if (data is String) return data;
    return 'An error occurred. Please try again.';
  }
}
