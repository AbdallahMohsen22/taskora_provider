import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/features/pages/domain/entities/about_entity.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';

part 'about_state.dart';

class AboutCubit extends Cubit<AboutState> {
  final PagesRepository _pagesRepository;

  AboutCubit(this._pagesRepository) : super(AboutInitial());

  Future<void> getAboutApp() async {
    emit(AboutLoading());
    try {
      final aboutData = await _pagesRepository.getAboutApp();
      emit(AboutLoaded(aboutData));
    } catch (e) {
      emit(AboutError(e.toString()));
    }
  }
}
