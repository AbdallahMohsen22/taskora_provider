import 'package:json_annotation/json_annotation.dart';

part 'privacy_policy_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PrivacyPolicyResponseModel {
  final bool? success;
  final String? message;
  final PrivacyPolicyData? data;

  PrivacyPolicyResponseModel({
     this.success,
     this.message,
     this.data,
  });

  factory PrivacyPolicyResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPolicyResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PrivacyPolicyResponseModelToJson(this);
}

@JsonSerializable()
class PrivacyPolicyData {
  final int? id;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  PrivacyPolicyData({
    this.id,
    this.descriptionAr,
    this.descriptionEn,
  });

  factory PrivacyPolicyData.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPolicyDataFromJson(json);

  Map<String, dynamic> toJson() => _$PrivacyPolicyDataToJson(this);
}
