// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_order_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduleOrderResponseModel _$ScheduleOrderResponseModelFromJson(
        Map<String, dynamic> json) =>
    ScheduleOrderResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'],
    );

Map<String, dynamic> _$ScheduleOrderResponseModelToJson(
        ScheduleOrderResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
