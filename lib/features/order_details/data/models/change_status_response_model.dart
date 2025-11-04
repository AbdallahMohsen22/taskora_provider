import 'package:json_annotation/json_annotation.dart';

part 'change_status_response_model.g.dart';

@JsonSerializable()
class ChangeStatusResponseModel {
  final bool? success;
  final String? message;

  @JsonKey(includeIfNull: false)
  final Map<String, dynamic>? data;

  ChangeStatusResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ChangeStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChangeStatusResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeStatusResponseModelToJson(this);

  // Helper method to check if the operation was successful
  bool get isSuccessful => success == true;
}