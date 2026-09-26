import 'package:json_annotation/json_annotation.dart';

part 'transfer_money_request_model.g.dart';

@JsonSerializable()
class TransferMoneyRequestModel {
  @JsonKey(name: 'account_number')
  final String accountNumber;

  final num amount;

  final String? notes;

  TransferMoneyRequestModel({
    required this.accountNumber,
    required this.amount,
    this.notes,
  });

  factory TransferMoneyRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TransferMoneyRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransferMoneyRequestModelToJson(this);
}
