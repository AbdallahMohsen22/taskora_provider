import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora_provider/features/auth/login/data/repositories/login_repository.dart';
import 'package:taskora_provider/features/auth/login/presentation/cubits/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState.initial());

  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  final LoginRepository _loginRepository = di<LoginRepository>();

  Future<void> login({
    required String phoneNumber,
  }) async {
    emit(const LoginState.loading());

    try {
      final requestModel = LoginRequestModel(
        phoneNumber: phoneNumber,
      );

      final loginResponse = await _loginRepository
          .login(requestModel)
          .timeout(const Duration(seconds: 20));

      if (loginResponse.success) {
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
