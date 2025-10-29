
import 'package:taskora_provider/core/shared/models/user_model.dart';

class UpdateFcmTokenResponseModel {
  UpdateFcmTokenResponseModel({this.success, this.message, this.userData});

  factory UpdateFcmTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdateFcmTokenResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      userData: json['data'] != null ? UserModel.fromJson(json['data']) : null,
    );
  }

  final bool? success;
  final String? message;
  final UserModel? userData;

  @override
  String toString() {
    return 'UpdateFcmTokenResponseModel(success: $success, message: $message, userData: $userData)';
  }
}
