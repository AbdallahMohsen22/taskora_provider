import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/features/pages/domain/entities/contact_us_entity.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';

part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  final PagesRepository _pagesRepository;

  ContactUsCubit(this._pagesRepository) : super(ContactUsInitial());

  Future<void> getContactUs() async {
    emit(ContactUsLoading());
    try {
      final contactUsData = await _pagesRepository.getContactUs();
      emit(ContactUsLoaded(contactUsData));
    } catch (e) {
      emit(ContactUsError(e.toString()));
    }
  }
}
