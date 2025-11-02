// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'about_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AboutResponseModel _$AboutResponseModelFromJson(Map<String, dynamic> json) =>
    AboutResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AboutData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AboutResponseModelToJson(AboutResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

AboutData _$AboutDataFromJson(Map<String, dynamic> json) => AboutData(
      id: (json['id'] as num?)?.toInt(),
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
    );

Map<String, dynamic> _$AboutDataToJson(AboutData instance) => <String, dynamic>{
      'id': instance.id,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
    };
