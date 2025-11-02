// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsResponseModel _$ContactUsResponseModelFromJson(
        Map<String, dynamic> json) =>
    ContactUsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ContactUsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContactUsResponseModelToJson(
        ContactUsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ContactUsData _$ContactUsDataFromJson(Map<String, dynamic> json) =>
    ContactUsData(
      id: (json['id'] as num?)?.toInt(),
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
      taxNumber: json['tax_number'] as String?,
      addedValue: (json['added_value'] as num?)?.toInt(),
      documentGracePeriod: (json['document_grace_period'] as num?)?.toInt(),
      forwardAfterMinutes: (json['forward_after_minutes'] as num?)?.toInt(),
      facebook: json['facebook'] as String?,
      instagram: json['instagram'] as String?,
      twitter: json['twitter'] as String?,
      tiktok: json['tiktok'] as String?,
      snapchat: json['snapchat'] as String?,
      youTube: json['youTube'] as String?,
      whatsApp: json['whatsApp'] as String?,
    );

Map<String, dynamic> _$ContactUsDataToJson(ContactUsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'whatsapp_number': instance.whatsappNumber,
      'tax_number': instance.taxNumber,
      'added_value': instance.addedValue,
      'document_grace_period': instance.documentGracePeriod,
      'forward_after_minutes': instance.forwardAfterMinutes,
      'facebook': instance.facebook,
      'instagram': instance.instagram,
      'twitter': instance.twitter,
      'tiktok': instance.tiktok,
      'snapchat': instance.snapchat,
      'youTube': instance.youTube,
      'whatsApp': instance.whatsApp,
    };
