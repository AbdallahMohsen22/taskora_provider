import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/router/route_arguments.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/notifications/data/models/notifications_response_model.dart';

class NotificationItemTile extends StatelessWidget {
  const NotificationItemTile({required this.notification, super.key});

  final NotificationItem notification;

  IconData get _icon {
    switch (notification.data?.type) {
      case 'order_cancelled':
        return Icons.cancel_outlined;
      case 'order_postponed':
        return Icons.event_busy_outlined;
      case 'order_completed':
        return Icons.check_circle_outline;
      case 'price_set':
        return Icons.payments_outlined;
      case 'order_created':
      default:
        return Icons.assignment_outlined;
    }
  }

  String get _relativeTime {
    final raw = notification.createdAt;
    if (raw == null) return '';
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return '';
    return parsed.toLocal().stringFormat(DateFormatType.timeAgo);
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = notification.readAt == null;
    final orderId = notification.orderId;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: orderId == null
              ? null
              : () => context.pushNamed(
                  Routes.orderDetails,
                  arguments: OrderDetailsArgs(orderId: orderId),
                ),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: isUnread ? AppColors.primary : Colors.transparent,
                  width: 3,
                ),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (isUnread ? AppColors.primary : AppColors.grey)
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _icon,
                    size: 20,
                    color: isUnread ? AppColors.primary : AppColors.grey,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (notification.title.isNotEmpty)
                            Expanded(
                              child: Text(
                                notification.title,
                                style: CustomTextStyle.kTextStyleF14.copyWith(
                                  fontWeight: isUnread
                                      ? FontWeight.w700
                                      : FontWeight.w600,
                                ),
                              ),
                            ),
                          if (_relativeTime.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Text(
                              _relativeTime,
                              style: CustomTextStyle.kTextStyleF10.copyWith(
                                color: AppColors.grey.shade400,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (notification.displayBody.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          notification.displayBody,
                          style: CustomTextStyle.kTextStyleF13.copyWith(
                            color:
                                (isUnread ? AppColors.primary : AppColors.grey)
                                    .withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
