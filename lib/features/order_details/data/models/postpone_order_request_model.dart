import 'package:json_annotation/json_annotation.dart';

part 'postpone_order_request_model.g.dart';

@JsonSerializable()
class PostponeOrderRequestModel {
  @JsonKey(name: 'postponed_date')
  final String postponedDate;

  final String reason;
  final String status;

  PostponeOrderRequestModel({
    required this.postponedDate,
    required this.reason,
    this.status = 'postponed',
  });

  factory PostponeOrderRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PostponeOrderRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostponeOrderRequestModelToJson(this);
}
