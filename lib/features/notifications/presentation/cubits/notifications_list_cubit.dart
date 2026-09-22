import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/notifications/data/models/notifications_response_model.dart';
import 'package:taskora_provider/features/notifications/data/repositories/notifications_repository.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/unread_notifications_cubit.dart';

part 'notifications_list_state.dart';

class NotificationsListCubit extends Cubit<NotificationsListState> {
  NotificationsListCubit(this._repository, this._unreadCubit)
    : super(const NotificationsListInitial());

  final NotificationsRepository _repository;
  final UnreadNotificationsCubit _unreadCubit;

  int _currentPage = 1;
  bool _hasMorePages = true;
  List<NotificationItem> _allNotifications = [];
  bool _isLoadingMore = false;

  Future<void> loadNotifications({bool loadMore = false}) async {
    if (loadMore) {
      if (!_hasMorePages || _isLoadingMore) return;

      _isLoadingMore = true;
      final current = state;
      if (current is NotificationsListSuccess) {
        emit(
          NotificationsListSuccess(
            notifications: current.notifications,
            hasNextPage: current.hasNextPage,
            isLoadingMore: true,
          ),
        );
      } else {
        _isLoadingMore = false;
        return;
      }
    } else {
      _currentPage = 1;
      _allNotifications = [];
      _hasMorePages = true;
      _isLoadingMore = false;
      emit(const NotificationsListLoading());
    }

    try {
      final pageToFetch = loadMore ? _currentPage + 1 : _currentPage;
      final response = await _repository.getNotifications(page: pageToFetch);
      final page = response.data?.data ?? [];

      if (loadMore) {
        _allNotifications = [..._allNotifications, ...page];
        _currentPage = pageToFetch;
      } else {
        _allNotifications = page;
      }

      _hasMorePages = response.data?.nextPageUrl != null;
      _isLoadingMore = false;

      if (_allNotifications.isEmpty) {
        emit(const NotificationsListEmpty());
      } else {
        emit(
          NotificationsListSuccess(
            notifications: _allNotifications,
            hasNextPage: _hasMorePages,
          ),
        );
      }
    } catch (e) {
      logE('Error loading notifications: $e');
      _isLoadingMore = false;
      if (loadMore) {
        // Keep showing what we already have rather than losing the list.
        emit(
          NotificationsListSuccess(
            notifications: _allNotifications,
            hasNextPage: _hasMorePages,
          ),
        );
      } else {
        emit(NotificationsListError(e.toString()));
      }
    }
  }

  Future<void> loadMoreNotifications() => loadNotifications(loadMore: true);

  Future<void> markAllRead() async {
    try {
      await _repository.markAllRead();
      await loadNotifications();
      await _unreadCubit.refresh();
    } catch (e) {
      logE('Error marking notifications as read: $e');
    }
  }
}
