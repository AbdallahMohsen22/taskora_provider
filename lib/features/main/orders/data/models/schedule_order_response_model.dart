import 'package:json_annotation/json_annotation.dart';

part 'schedule_order_response_model.g.dart';

@JsonSerializable()
class ScheduleOrderResponseModel {
  final bool? success;
  final String? message;
  final dynamic data;

  ScheduleOrderResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ScheduleOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleOrderResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleOrderResponseModelToJson(this);
}
