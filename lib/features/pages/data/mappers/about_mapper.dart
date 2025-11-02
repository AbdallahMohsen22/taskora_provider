import 'package:taskora_provider/features/pages/data/models/about_response_model.dart';
import 'package:taskora_provider/features/pages/domain/entities/about_entity.dart';

class AboutMapper {
  static AboutEntity toEntity(AboutData? data) {
    if (data == null) {
      return AboutEntity();
    }

    return AboutEntity(
      id: data.id,
      descriptionAr: data.descriptionAr,
      descriptionEn: data.descriptionEn,
    );
  }
}
