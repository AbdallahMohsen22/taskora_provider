import 'package:taskora_provider/features/pages/data/models/faq_response_model.dart';
import 'package:taskora_provider/features/pages/domain/entities/faq_entity.dart';

class FaqMapper {
  static List<FaqEntity> toEntityList(List<FaqData>? dataList) {
    if (dataList == null) {
      return [];
    }

    return dataList.map((data) => toEntity(data)).toList();
  }

  static FaqEntity toEntity(FaqData data) {
    return FaqEntity(
      id: data.id,
      questionAr: data.questionAr,
      questionEn: data.questionEn,
      answerAr: data.answerAr,
      answerEn: data.answerEn,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }
}
