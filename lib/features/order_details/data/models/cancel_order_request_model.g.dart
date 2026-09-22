// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelOrderRequestModel _$CancelOrderRequestModelFromJson(
  Map<String, dynamic> json,
) => CancelOrderRequestModel(
  reason: json['reason'] as String,
  status: json['status'] as String? ?? 'cancelled',
);

Map<String, dynamic> _$CancelOrderRequestModelToJson(
  CancelOrderRequestModel instance,
) => <String, dynamic>{'reason': instance.reason, 'status': instance.status};
