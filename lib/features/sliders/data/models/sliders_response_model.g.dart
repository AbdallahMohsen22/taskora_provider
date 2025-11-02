// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sliders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SlidersResponseModel _$SlidersResponseModelFromJson(
        Map<String, dynamic> json) =>
    SlidersResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SliderData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SlidersResponseModelToJson(
        SlidersResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

SliderData _$SliderDataFromJson(Map<String, dynamic> json) => SliderData(
      id: (json['id'] as num?)?.toInt(),
      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,
      sliderImage: json['slider_image'] as String?,
    );

Map<String, dynamic> _$SliderDataToJson(SliderData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'slider_image': instance.sliderImage,
    };
