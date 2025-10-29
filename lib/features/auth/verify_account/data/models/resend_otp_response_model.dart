class ResendOtpResponseModel {
  const ResendOtpResponseModel({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory ResendOtpResponseModel.fromJson(Map<String, dynamic> json) {
    return ResendOtpResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'],
      errors: json['errors'],
    );
  }

  final bool success;
  final String message;
  final dynamic data;
  final dynamic errors;

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data,
      'errors': errors,
    };
  }
}
