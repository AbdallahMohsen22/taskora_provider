import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/pages/data/mappers/about_mapper.dart';
import 'package:taskora_provider/features/pages/data/mappers/privacy_policy_mapper.dart';
import 'package:taskora_provider/features/pages/data/mappers/faq_mapper.dart';
import 'package:taskora_provider/features/pages/data/mappers/contact_us_mapper.dart';
import 'package:taskora_provider/features/pages/domain/entities/about_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/privacy_policy_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/faq_entity.dart';
import 'package:taskora_provider/features/pages/domain/entities/contact_us_entity.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';

class PagesRepositoryImpl implements PagesRepository {
  final ApiClient _apiClient = di<ApiClient>();

  @override
  Future<AboutEntity> getAboutApp() async {
    try {
      final response = await _apiClient.getAboutApp();
      return AboutMapper.toEntity(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<PrivacyPolicyEntity> getPrivacyPolicy() async {
    try {
      final response = await _apiClient.getPrivacyPolicy();
      return PrivacyPolicyMapper.toEntity(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<FaqEntity>> getFaqs() async {
    try {
      final response = await _apiClient.getFaqsQuestionAndAnswers();
      return FaqMapper.toEntityList(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ContactUsEntity> getContactUs() async {
    try {
      final response = await _apiClient.getContactUs();
      return ContactUsMapper.toEntity(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
