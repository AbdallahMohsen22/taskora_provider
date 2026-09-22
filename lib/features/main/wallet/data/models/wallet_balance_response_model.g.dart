// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_balance_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletBalanceResponseModel _$WalletBalanceResponseModelFromJson(
  Map<String, dynamic> json,
) => WalletBalanceResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : WalletBalanceData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WalletBalanceResponseModelToJson(
  WalletBalanceResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

WalletBalanceData _$WalletBalanceDataFromJson(Map<String, dynamic> json) =>
    WalletBalanceData(
      balance: json['balance'],
      availableBalance: json['available_balance'],
      heldBalance: json['held_balance'],
      reservedBalance: json['reserved_balance'],
    );

Map<String, dynamic> _$WalletBalanceDataToJson(WalletBalanceData instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'available_balance': instance.availableBalance,
      'held_balance': instance.heldBalance,
      'reserved_balance': instance.reservedBalance,
    };
