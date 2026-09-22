part of 'notifications_list_cubit.dart';

sealed class NotificationsListState {
  const NotificationsListState();
}

class NotificationsListInitial extends NotificationsListState {
  const NotificationsListInitial();
}

class NotificationsListLoading extends NotificationsListState {
  const NotificationsListLoading();
}

class NotificationsListSuccess extends NotificationsListState {
  const NotificationsListSuccess({
    required this.notifications,
    this.hasNextPage = false,
    this.isLoadingMore = false,
  });

  final List<NotificationItem> notifications;
  final bool hasNextPage;
  final bool isLoadingMore;
}

class NotificationsListEmpty extends NotificationsListState {
  const NotificationsListEmpty();
}

class NotificationsListError extends NotificationsListState {
  const NotificationsListError(this.message);

  final String message;
}
