import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/database/user_cache_service.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora_provider/features/auth/login/data/repositories/login_repository.dart';
import 'package:taskora_provider/features/auth/login/presentation/cubits/login_state.dart';
import 'package:taskora_provider/features/location/domain/services/location_update_service.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/fcm_token_cubit.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState.initial());

  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  final LoginRepository _loginRepository = di<LoginRepository>();
  final LocationUpdateService _locationUpdateService = di<LocationUpdateService>();

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const LoginState.loading());

    try {
      final requestModel = LoginRequestModel(
        email: email,
        password: password,
      );

      final loginResponse = await _loginRepository
          .login(requestModel)
          .timeout(const Duration(seconds: 20));

      if (loginResponse.success) {
        final data = loginResponse.data;
        final token = data?.accessToken;
        final user = data?.user;

        if (user == null) {
          emit(const LoginState.error(message: "User data not found"));
          return;
        }

        if (user.role != "technician") {
          logI("<<<<<<<<<< User role is not technician >>>>>>>>>>>>>>>>");
          emit(
            const LoginState.error(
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
          await di<UserCubit>().updateUser(user).timeout(const Duration(seconds: 3));
        } catch (e) {
          logE('Failed to update user cubit: $e');
        }

        // Update location in background - do NOT await this to prevent hanging
        _locationUpdateService.updateUserLocation().then((success) {
          if (success) {
            logI('Location updated successfully in background after login');
          } else {
            logW('Location update failed in background after login');
          }
        }).catchError((e) {
          logE('Error updating location in background: $e');
        });

        // Register FCM device token with backend so push notifications can be delivered
        if (user.id != null) {
          di<FcmTokenCubit>().start(userId: user.id!).catchError((e) {
            logE('Error registering FCM token after login: $e');
          });
        }

        emit(LoginState.success(message: loginResponse.message));
      } else {
        emit(LoginState.error(message: loginResponse.message));
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(LoginState.error(message: errorMessage));
    } catch (e) {
      emit(LoginState.error(message: e.toString()));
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
