// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftRequestModel _$GiftRequestModelFromJson(Map<String, dynamic> json) =>
    GiftRequestModel(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      phone: json['phone'] as String,
      amount: json['amount'] as String,
      paymentMethod: json['payment_method'] as String? ?? 'wallet',
      message: json['message'] as String?,
      cardId: (json['card_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GiftRequestModelToJson(GiftRequestModel instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'amount': instance.amount,
      'payment_method': instance.paymentMethod,
      'message': instance.message,
      'card_id': ?instance.cardId,
    };
