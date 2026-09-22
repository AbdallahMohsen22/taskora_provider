import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/features/notifications/data/repositories/notifications_repository.dart';

/// A single shared instance (registered as a lazy singleton) so every
/// screen's bell-icon badge reflects the same count and updates live
/// whenever `refresh()` is called - e.g. after "mark all read" - without
/// depending on the app bar's host widget happening to rebuild.
class UnreadNotificationsCubit extends Cubit<int> {
  UnreadNotificationsCubit(this._repository) : super(0) {
    refresh();
  }

  final NotificationsRepository _repository;

  Future<void> refresh() async {
    final count = await _repository.getUnreadCount();
    emit(count);
  }
}
