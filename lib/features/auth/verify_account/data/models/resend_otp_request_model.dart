class ResendOtpRequestModel {
  const ResendOtpRequestModel({required this.phone});

  factory ResendOtpRequestModel.fromJson(Map<String, dynamic> json) {
    return ResendOtpRequestModel(
      phone: json['phone'] ?? '',
    );
  }

  final String phone;

  Map<String, dynamic> toJson() {
    return {'phone': phone};
  }
}
