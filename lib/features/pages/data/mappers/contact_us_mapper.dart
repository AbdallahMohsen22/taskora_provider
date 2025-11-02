import 'package:taskora_provider/features/pages/data/models/contact_us_response_model.dart';
import 'package:taskora_provider/features/pages/domain/entities/contact_us_entity.dart';

class ContactUsMapper {
  static ContactUsEntity toEntity(ContactUsData? data) {
    if (data == null) {
      return ContactUsEntity();
    }

    return ContactUsEntity(
      id: data.id,
      phone: data.phone,
      email: data.email,
      address: data.address,
      whatsappNumber: data.whatsappNumber,
      taxNumber: data.taxNumber,
      addedValue: data.addedValue,
      documentGracePeriod: data.documentGracePeriod,
      forwardAfterMinutes: data.forwardAfterMinutes,
      facebook: data.facebook,
      instagram: data.instagram,
      twitter: data.twitter,
      tiktok: data.tiktok,
      snapchat: data.snapchat,
      youTube: data.youTube,
      whatsApp: data.whatsApp,
    );
  }
}
