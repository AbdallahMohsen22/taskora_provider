// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_price_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetPriceResponseModel _$SetPriceResponseModelFromJson(
        Map<String, dynamic> json) =>
    SetPriceResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$SetPriceResponseModelToJson(
    SetPriceResponseModel instance) {
  final val = <String, dynamic>{
    'success': instance.success,
    'message': instance.message,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('data', instance.data);
  return val;
}
