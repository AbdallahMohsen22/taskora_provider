// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_policy_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivacyPolicyResponseModel _$PrivacyPolicyResponseModelFromJson(
        Map<String, dynamic> json) =>
    PrivacyPolicyResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PrivacyPolicyData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PrivacyPolicyResponseModelToJson(
        PrivacyPolicyResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

PrivacyPolicyData _$PrivacyPolicyDataFromJson(Map<String, dynamic> json) =>
    PrivacyPolicyData(
      id: (json['id'] as num?)?.toInt(),
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
    );

Map<String, dynamic> _$PrivacyPolicyDataToJson(PrivacyPolicyData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
    };
