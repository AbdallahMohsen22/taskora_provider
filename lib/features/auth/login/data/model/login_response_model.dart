import 'package:taskora_provider/core/shared/models/data_model.dart';

class LoginResponseModel {
  LoginResponseModel({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] != null ? DataModel.fromJson(json['data']) : null,
      errors: json['errors'] as String?,
    );
  }

  final bool success;
  final String message;
  final DataModel? data;
  final String? errors;

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
    };
  }
}
