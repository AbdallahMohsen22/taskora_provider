// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_money_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransferMoneyResponseModel _$TransferMoneyResponseModelFromJson(
  Map<String, dynamic> json,
) => TransferMoneyResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : TransferMoneyData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TransferMoneyResponseModelToJson(
  TransferMoneyResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

TransferMoneyData _$TransferMoneyDataFromJson(Map<String, dynamic> json) =>
    TransferMoneyData(
      amount: json['amount'] as num?,
      sender: json['sender'] == null
          ? null
          : TransferParty.fromJson(json['sender'] as Map<String, dynamic>),
      receiver: json['receiver'] == null
          ? null
          : TransferParty.fromJson(json['receiver'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransferMoneyDataToJson(TransferMoneyData instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'sender': instance.sender,
      'receiver': instance.receiver,
    };

TransferParty _$TransferPartyFromJson(Map<String, dynamic> json) =>
    TransferParty(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      remainingBalance: json['remaining_balance'] as String?,
    );

Map<String, dynamic> _$TransferPartyToJson(TransferParty instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'remaining_balance': instance.remainingBalance,
    };
