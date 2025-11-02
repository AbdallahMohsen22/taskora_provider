import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/features/pages/domain/entities/faq_entity.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';

part 'faq_state.dart';

class FaqCubit extends Cubit<FaqState> {
  final PagesRepository _pagesRepository;

  FaqCubit(this._pagesRepository) : super(FaqInitial());

  Future<void> getFaqs() async {
    emit(FaqLoading());
    try {
      final faqs = await _pagesRepository.getFaqs();
      emit(FaqLoaded(faqs));
    } catch (e) {
      emit(FaqError(e.toString()));
    }
  }
}
