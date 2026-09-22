import 'package:json_annotation/json_annotation.dart';

part 'gift_response_model.g.dart';

@JsonSerializable()
class GiftResponseModel {
  final bool? success;
  final String? message;
  final GiftResponseData? data;

  GiftResponseModel({this.success, this.message, this.data});

  factory GiftResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GiftResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftResponseModelToJson(this);
}

@JsonSerializable()
class GiftResponseData {
  @JsonKey(name: 'payment_url')
  final String? paymentUrl;

  GiftResponseData({this.paymentUrl});

  factory GiftResponseData.fromJson(Map<String, dynamic> json) =>
      _$GiftResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$GiftResponseDataToJson(this);
}
