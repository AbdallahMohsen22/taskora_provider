import 'package:json_annotation/json_annotation.dart';

part 'set_price_response_model.g.dart';

@JsonSerializable()
class SetPriceResponseModel {
  final bool? success;
  final String? message;

  @JsonKey(includeIfNull: false)
  final Map<String, dynamic>? data;

  SetPriceResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory SetPriceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SetPriceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SetPriceResponseModelToJson(this);
}