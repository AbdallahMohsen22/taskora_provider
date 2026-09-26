import 'package:json_annotation/json_annotation.dart';

part 'transfer_money_response_model.g.dart';

@JsonSerializable()
class TransferMoneyResponseModel {
  final bool? success;
  final String? message;
  final TransferMoneyData? data;

  TransferMoneyResponseModel({this.success, this.message, this.data});

  factory TransferMoneyResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransferMoneyResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransferMoneyResponseModelToJson(this);
}

@JsonSerializable()
class TransferMoneyData {
  final num? amount;
  final TransferParty? sender;
  final TransferParty? receiver;

  TransferMoneyData({this.amount, this.sender, this.receiver});

  factory TransferMoneyData.fromJson(Map<String, dynamic> json) =>
      _$TransferMoneyDataFromJson(json);

  Map<String, dynamic> toJson() => _$TransferMoneyDataToJson(this);
}

@JsonSerializable()
class TransferParty {
  final int? id;
  final String? name;
  final String? phone;

  @JsonKey(name: 'remaining_balance')
  final String? remainingBalance;

  TransferParty({this.id, this.name, this.phone, this.remainingBalance});

  factory TransferParty.fromJson(Map<String, dynamic> json) =>
      _$TransferPartyFromJson(json);

  Map<String, dynamic> toJson() => _$TransferPartyToJson(this);
}
