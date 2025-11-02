import 'package:taskora_provider/features/pages/data/models/privacy_policy_response_model.dart';
import 'package:taskora_provider/features/pages/domain/entities/privacy_policy_entity.dart';

class PrivacyPolicyMapper {
  static PrivacyPolicyEntity toEntity(PrivacyPolicyData? data) {
    if (data == null) {
      return PrivacyPolicyEntity();
    }

    return PrivacyPolicyEntity(
      id: data.id,
      descriptionAr: data.descriptionAr,
      descriptionEn: data.descriptionEn,
    );
  }
}
