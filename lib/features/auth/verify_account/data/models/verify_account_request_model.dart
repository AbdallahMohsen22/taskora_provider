class VerifyAccountRequestModel {
  const VerifyAccountRequestModel({
    required this.phone,
    required this.otp,
    this.fcmDeviceToken,
  });

  factory VerifyAccountRequestModel.fromJson(Map<String, dynamic> json) {
    return VerifyAccountRequestModel(
      phone: json['phone'] ?? '',
      otp: json['otp'] ?? '',
      fcmDeviceToken: json['fcm_device_token'],
    );
  }
  final String phone;
  final String otp;
  final String? fcmDeviceToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{'phone': phone, 'otp': otp};
    if (fcmDeviceToken != null && fcmDeviceToken!.isNotEmpty) {
      map['fcm_device_token'] = fcmDeviceToken!;
    }
    return map;
  }
}
