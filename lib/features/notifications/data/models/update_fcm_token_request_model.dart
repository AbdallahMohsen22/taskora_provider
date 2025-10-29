class UpdateFcmTokenRequestModel {
  UpdateFcmTokenRequestModel({required this.fcmDeviceToken});

  final String fcmDeviceToken;

  Map<String, dynamic> toJson() => {'fcm_device_token': fcmDeviceToken};
}
