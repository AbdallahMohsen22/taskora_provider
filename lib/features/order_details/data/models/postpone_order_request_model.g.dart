// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'postpone_order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostponeOrderRequestModel _$PostponeOrderRequestModelFromJson(
  Map<String, dynamic> json,
) => PostponeOrderRequestModel(
  postponedDate: json['postponed_date'] as String,
  reason: json['reason'] as String,
  status: json['status'] as String? ?? 'postponed',
);

Map<String, dynamic> _$PostponeOrderRequestModelToJson(
  PostponeOrderRequestModel instance,
) => <String, dynamic>{
  'postponed_date': instance.postponedDate,
  'reason': instance.reason,
  'status': instance.status,
};
