// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faq_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FaqResponseModel _$FaqResponseModelFromJson(Map<String, dynamic> json) =>
    FaqResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FaqData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FaqResponseModelToJson(FaqResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

FaqData _$FaqDataFromJson(Map<String, dynamic> json) => FaqData(
      id: (json['id'] as num?)?.toInt(),
      questionAr: json['question_ar'] as String?,
      questionEn: json['question_en'] as String?,
      answerAr: json['answer_ar'] as String?,
      answerEn: json['answer_en'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$FaqDataToJson(FaqData instance) => <String, dynamic>{
      'id': instance.id,
      'question_ar': instance.questionAr,
      'question_en': instance.questionEn,
      'answer_ar': instance.answerAr,
      'answer_en': instance.answerEn,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
