import 'package:json_annotation/json_annotation.dart';

part 'contact_us_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ContactUsResponseModel {
  final bool? success;
  final String? message;
  final ContactUsData? data;

  ContactUsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ContactUsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactUsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsResponseModelToJson(this);
}

@JsonSerializable()
class ContactUsData {
  final int? id;
  final String? phone;
  final String? email;
  final String? address;

  @JsonKey(name: 'whatsapp_number')
  final String? whatsappNumber;

  @JsonKey(name: 'tax_number')
  final String? taxNumber;

  @JsonKey(name: 'added_value')
  final int? addedValue;

  @JsonKey(name: 'document_grace_period')
  final int? documentGracePeriod;

  @JsonKey(name: 'forward_after_minutes')
  final int? forwardAfterMinutes;

  final String? facebook;
  final String? instagram;
  final String? twitter;
  final String? tiktok;
  final String? snapchat;
  final String? youTube;
  final String? whatsApp;

  ContactUsData({
    this.id,
    this.phone,
    this.email,
    this.address,
    this.whatsappNumber,
    this.taxNumber,
    this.addedValue,
    this.documentGracePeriod,
    this.forwardAfterMinutes,
    this.facebook,
    this.instagram,
    this.twitter,
    this.tiktok,
    this.snapchat,
    this.youTube,
    this.whatsApp,
  });

  factory ContactUsData.fromJson(Map<String, dynamic> json) =>
      _$ContactUsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsDataToJson(this);
}
