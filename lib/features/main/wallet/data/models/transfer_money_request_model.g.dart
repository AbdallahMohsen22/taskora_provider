// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_money_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransferMoneyRequestModel _$TransferMoneyRequestModelFromJson(
  Map<String, dynamic> json,
) => TransferMoneyRequestModel(
  accountNumber: json['account_number'] as String,
  amount: json['amount'] as num,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$TransferMoneyRequestModelToJson(
  TransferMoneyRequestModel instance,
) => <String, dynamic>{
  'account_number': instance.accountNumber,
  'amount': instance.amount,
  'notes': instance.notes,
};
