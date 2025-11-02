import 'package:json_annotation/json_annotation.dart';

part 'sliders_response_model.g.dart';

@JsonSerializable()
class SlidersResponseModel {
  final bool? success;
  final String? message;
  final List<SliderData>? data;

  SlidersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory SlidersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SlidersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SlidersResponseModelToJson(this);
}

@JsonSerializable()
class SliderData {
  final int? id;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  @JsonKey(name: 'slider_image')
  final String? sliderImage;

  SliderData({
    this.id,
    this.titleAr,
    this.titleEn,
    this.sliderImage,
  });

  factory SliderData.fromJson(Map<String, dynamic> json) =>
      _$SliderDataFromJson(json);

  Map<String, dynamic> toJson() => _$SliderDataToJson(this);
}
