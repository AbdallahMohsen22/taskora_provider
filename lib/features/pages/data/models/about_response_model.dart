import 'package:json_annotation/json_annotation.dart';

part 'about_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AboutResponseModel {
  final bool? success;
  final String? message;
  final AboutData? data;

  AboutResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory AboutResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AboutResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AboutResponseModelToJson(this);
}

@JsonSerializable()
class AboutData {
  final int? id;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  AboutData({
    this.id,
    this.descriptionAr,
    this.descriptionEn,
  });

  factory AboutData.fromJson(Map<String, dynamic> json) =>
      _$AboutDataFromJson(json);

  Map<String, dynamic> toJson() => _$AboutDataToJson(this);
}
