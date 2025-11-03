class ResendOtpRequestModel {
  const ResendOtpRequestModel({
    required this.phone,
    this.fcmDeviceToken,
  });

  factory ResendOtpRequestModel.fromJson(Map<String, dynamic> json) {
    return ResendOtpRequestModel(
      phone: json['phone'] ?? '',
      fcmDeviceToken: json['fcm_device_token'],
    );
  }

  final String phone;
  final String? fcmDeviceToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{'phone': phone};
    if (fcmDeviceToken != null && fcmDeviceToken!.isNotEmpty) {
      map['fcm_device_token'] = fcmDeviceToken!;
    }
    return map;
  }
}
