import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:taskora_provider/features/auth/change_password/data/repositories/change_password_repository.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/cubits/change_password_state.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(const ChangePasswordState.initial());

  static ChangePasswordCubit get(BuildContext context) =>
      BlocProvider.of<ChangePasswordCubit>(context);

  final ChangePasswordRepository _changePasswordRepository = di<ChangePasswordRepository>();

  Future<void> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const ChangePasswordState.loading());

    try {
      final requestModel = ChangePasswordRequestModel(
        currentPassword: currentPassword,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      final response = await _changePasswordRepository
          .changePassword(requestModel)
          .timeout(const Duration(seconds: 20));

      if (response.success) {
        emit(ChangePasswordState.success(message: response.message));
      } else {
        emit(ChangePasswordState.error(message: response.message));
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(ChangePasswordState.error(message: errorMessage));
    } catch (e) {
      emit(ChangePasswordState.error(message: e.toString()));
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
