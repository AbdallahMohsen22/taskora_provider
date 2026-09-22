import 'package:json_annotation/json_annotation.dart';

part 'gift_request_model.g.dart';

@JsonSerializable()
class GiftRequestModel {
  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  final String phone;
  final String amount;

  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  final String? message;

  @JsonKey(name: 'card_id', includeIfNull: false)
  final int? cardId;

  GiftRequestModel({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.amount,
    this.paymentMethod = 'wallet',
    this.message,
    this.cardId,
  });

  factory GiftRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GiftRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftRequestModelToJson(this);
}
