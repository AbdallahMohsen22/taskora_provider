import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/notifications/data/models/notifications_response_model.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/notifications_list_cubit.dart';
import 'package:taskora_provider/features/notifications/presentation/widgets/notification_item_tile.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<NotificationsListCubit>()..loadNotifications(),
      child: Scaffold(
        backgroundColor: AppColors.grey.shade50,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.white,
          title: Text(
            context.tr.notifications,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            BlocBuilder<NotificationsListCubit, NotificationsListState>(
              builder: (context, state) {
                if (state is! NotificationsListSuccess) {
                  return const SizedBox.shrink();
                }
                return TextButton.icon(
                  onPressed: () =>
                      context.read<NotificationsListCubit>().markAllRead(),
                  icon: const Icon(Icons.done_all, size: 18),
                  label: Text(context.tr.mark_all_read),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<NotificationsListCubit, NotificationsListState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () =>
                  context.read<NotificationsListCubit>().loadNotifications(),
              child: switch (state) {
                NotificationsListInitial() ||
                NotificationsListLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                NotificationsListEmpty() => const _EmptyState(),
                NotificationsListError(:final message) => _ErrorState(
                  message: message,
                ),
                NotificationsListSuccess(
                  :final notifications,
                  :final hasNextPage,
                ) =>
                  _NotificationsList(
                    notifications: notifications,
                    hasNextPage: hasNextPage,
                  ),
              },
            );
          },
        ),
      ),
    );
  }
}

class _NotificationsList extends StatefulWidget {
  const _NotificationsList({
    required this.notifications,
    required this.hasNextPage,
  });

  final List<NotificationItem> notifications;
  final bool hasNextPage;

  @override
  State<_NotificationsList> createState() => _NotificationsListState();
}

class _NotificationsListState extends State<_NotificationsList> {
  int _lastTriggeredIndex = -1;

  void _checkAndLoadMore(int index) {
    if (widget.notifications.isNotEmpty &&
        index >= widget.notifications.length - 3 &&
        widget.hasNextPage &&
        index != _lastTriggeredIndex) {
      _lastTriggeredIndex = index;
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          context.read<NotificationsListCubit>().loadMoreNotifications();
        }
      });
    }
  }

  @override
  void didUpdateWidget(_NotificationsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.notifications.length != widget.notifications.length) {
      _lastTriggeredIndex = -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount:
          widget.notifications.length + (widget.hasNextPage ? 1 : 0),
      itemBuilder: (context, index) {
        _checkAndLoadMore(index);

        if (index < widget.notifications.length) {
          return NotificationItemTile(
            notification: widget.notifications[index],
          );
        }

        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.65,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.notifications_none_rounded,
                  size: 64,
                  color: AppColors.grey.shade300,
                ),
                const SizedBox(height: 12),
                Text(
                  context.tr.no_notifications,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.65,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: AppColors.grey.shade400,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.grey.shade600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () =>
                      context.read<NotificationsListCubit>().loadNotifications(),
                  child: Text(context.tr.retry),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
