import 'package:taskora_provider/features/pages/domain/entities/about_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/privacy_policy_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/faq_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/contact_us_entity.dart';

abstract class PagesRepository {
  Future<AboutEntity> getAboutApp();
  Future<PrivacyPolicyEntity> getPrivacyPolicy();
  Future<List<FaqEntity>> getFaqs();
  Future<ContactUsEntity> getContactUs();
}
