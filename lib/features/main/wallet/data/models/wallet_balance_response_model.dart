import 'package:json_annotation/json_annotation.dart';

part 'wallet_balance_response_model.g.dart';

@JsonSerializable()
class WalletBalanceResponseModel {
  final bool? success;
  final String? message;
  final WalletBalanceData? data;

  WalletBalanceResponseModel({this.success, this.message, this.data});

  factory WalletBalanceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WalletBalanceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletBalanceResponseModelToJson(this);
}

@JsonSerializable()
class WalletBalanceData {
  final dynamic balance;

  @JsonKey(name: 'available_balance')
  final dynamic availableBalance;

  @JsonKey(name: 'held_balance')
  final dynamic heldBalance;

  @JsonKey(name: 'reserved_balance')
  final dynamic reservedBalance;

  WalletBalanceData({
    this.balance,
    this.availableBalance,
    this.heldBalance,
    this.reservedBalance,
  });

  /// The response shape for held/reserved balance hasn't been confirmed
  /// against a real backend sample - this tries the likely field names and
  /// falls back gracefully to null (hidden in the UI) if none match.
  String get balanceText => (availableBalance ?? balance)?.toString() ?? '0.00';

  String? get heldBalanceText => (heldBalance ?? reservedBalance)?.toString();

  factory WalletBalanceData.fromJson(Map<String, dynamic> json) =>
      _$WalletBalanceDataFromJson(json);

  Map<String, dynamic> toJson() => _$WalletBalanceDataToJson(this);
}
