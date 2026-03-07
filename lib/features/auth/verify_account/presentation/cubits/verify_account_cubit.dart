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
      // Get FCM token from cache or Firebase with timeout
      String? fcmToken;
      try {
        fcmToken = await CacheHelper.getSecuredString(
          CacheConstants.fcmToken,
        ).timeout(const Duration(seconds: 3));
      } catch (e) {
        logE('Failed to get FCM token from cache: $e');
        fcmToken = null;
      }
      if (fcmToken == null || fcmToken.isEmpty) {
        try {
          fcmToken = await FirebaseMessaging.instance
              .getToken()
              .timeout(const Duration(seconds: 5));
          if (fcmToken != null && fcmToken.isNotEmpty) {
            await CacheHelper.setSecuredString(
              CacheConstants.fcmToken,
              fcmToken,
            );
          }
        } catch (e) {
          logE('FCM token retrieval failed or timed out: $e');
          // Proceed with null token rather than hanging
          fcmToken = null;
        }
      }

      final requestModel = VerifyAccountRequestModel(
        phone: phone,
        otp: otp,
        fcmDeviceToken: fcmToken,
      );
      
      final response = await _verifyRepository.verify(requestModel).timeout(
            const Duration(seconds: 20),
            onTimeout: () => throw Exception("Verification timed out"),
          );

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

        // Save user to cache with timeout
        try {
          await UserCacheService.saveUser(user).timeout(const Duration(seconds: 3));
        } catch (e) {
          logE('Failed to save user to cache: $e');
        }

        // Update UserCubit to refresh UI
        try {
          await _userCubit.updateUser(user).timeout(const Duration(seconds: 3));
        } catch (e) {
          logE('Failed to update user cubit: $e');
        }

        // Update location in background - do NOT await this to prevent hanging
        _locationUpdateService.updateUserLocation().then((success) {
          if (success) {
            logI('Location updated successfully in background after verification');
          } else {
            logW('Location update failed in background after verification');
          }
        }).catchError((e) {
          logE('Error updating location in background: $e');
        });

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
      logE('Verification process failed: $e');
      final msg = e is Exception ? e.toString().replaceAll('Exception: ', '') : e.toString();
      emit(VerifyAccountState.error(message: msg));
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
