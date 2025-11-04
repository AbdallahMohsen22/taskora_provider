// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_status_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeStatusResponseModel _$ChangeStatusResponseModelFromJson(
        Map<String, dynamic> json) =>
    ChangeStatusResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChangeStatusResponseModelToJson(
    ChangeStatusResponseModel instance) {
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
