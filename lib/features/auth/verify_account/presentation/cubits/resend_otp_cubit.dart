import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/constants/cache_constants.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/repositories/resend_otp_repository.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_state.dart';

class ResendOtpCubit extends Cubit<ResendOtpState> {
  ResendOtpCubit() : super(const ResendOtpState.initial());

  static ResendOtpCubit get(BuildContext context) =>
      BlocProvider.of<ResendOtpCubit>(context);

  final ResendOtpRepository _resendOtpRepository = di<ResendOtpRepository>();

  Future<void> resendOtp({
    required String phoneNumber,
  }) async {
    emit(const ResendOtpState.loading());

    try {
      // Get FCM token from cache or Firebase with timeout
      String? fcmToken;
      try {
        fcmToken = await CacheHelper.getSecuredString(
          CacheConstants.fcmToken,
        ).timeout(const Duration(seconds: 3));
      } catch (e) {
        logE('Failed to get FCM token from cache: $e');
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
          logE('Failed to get FCM token from Firebase: $e');
          fcmToken = null;
        }
      }

      final requestModel = ResendOtpRequestModel(
        phone: phoneNumber,
        fcmDeviceToken: fcmToken,
      );

      final resendOtpResponse = await _resendOtpRepository
          .resendOtp(requestModel)
          .timeout(const Duration(seconds: 20));

      if (resendOtpResponse.success) {
        emit(ResendOtpState.success(message: resendOtpResponse.message));
      } else {
        emit(ResendOtpState.error(message: resendOtpResponse.message));
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(ResendOtpState.error(message: errorMessage));
    } catch (e) {
      emit(ResendOtpState.error(message: e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      // Check for validation errors first
      if (data["errors"] is Map<String, dynamic>) {
        final errorsMap = data["errors"] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join("\n");
      }
      // Fallback to message field
      if (data["message"] != null) {
        return data["message"].toString();
      }
    }
    if (data is String) return data;
    return "An error occurred. Please try again.";
  }
}
