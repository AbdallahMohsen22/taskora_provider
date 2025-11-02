import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/features/pages/domain/entities/privacy_policy_entity.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';

part 'privacy_policy_state.dart';

class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState> {
  final PagesRepository _pagesRepository;

  PrivacyPolicyCubit(this._pagesRepository) : super(PrivacyPolicyInitial());

  Future<void> getPrivacyPolicy() async {
    emit(PrivacyPolicyLoading());
    try {
      final privacyPolicyData = await _pagesRepository.getPrivacyPolicy();
      emit(PrivacyPolicyLoaded(privacyPolicyData));
    } catch (e) {
      emit(PrivacyPolicyError(e.toString()));
    }
  }
}
