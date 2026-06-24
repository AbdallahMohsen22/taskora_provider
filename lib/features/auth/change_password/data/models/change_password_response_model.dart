class ChangePasswordResponseModel {
  const ChangePasswordResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'],
    );
  }

  final bool success;
  final String message;
  final dynamic data;

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data,
    };
  }
}
