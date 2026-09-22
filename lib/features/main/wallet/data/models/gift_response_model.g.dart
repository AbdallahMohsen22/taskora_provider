// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftResponseModel _$GiftResponseModelFromJson(Map<String, dynamic> json) =>
    GiftResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : GiftResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GiftResponseModelToJson(GiftResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

GiftResponseData _$GiftResponseDataFromJson(Map<String, dynamic> json) =>
    GiftResponseData(paymentUrl: json['payment_url'] as String?);

Map<String, dynamic> _$GiftResponseDataToJson(GiftResponseData instance) =>
    <String, dynamic>{'payment_url': instance.paymentUrl};
