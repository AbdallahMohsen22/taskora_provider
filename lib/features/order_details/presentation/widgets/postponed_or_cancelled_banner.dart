import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

/// Shown in place of the linear tracking stepper when an order is postponed
/// or cancelled - those aren't points on that 4-step progression, so
/// forcing them onto it would misrepresent the order's real state.
class PostponedOrCancelledBanner extends StatelessWidget {
  const PostponedOrCancelledBanner({
    required this.isPostponed,
    this.postponedDate,
    this.reason,
    super.key,
  });

  final bool isPostponed;
  final String? postponedDate;
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final color = isPostponed ? AppColors.pendingOrange : AppColors.error;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isPostponed ? Icons.event_busy_outlined : Icons.cancel_outlined,
                color: color,
                size: 20.r,
              ),
              wGap10,
              Expanded(
                child: Text(
                  isPostponed
                      ? context.tr.order_is_postponed
                      : context.tr.order_is_cancelled,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          if (isPostponed && postponedDate != null) ...[
            hGap10,
            Text(
              '${context.tr.postponed_to}: $postponedDate',
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey.shade700,
              ),
            ),
          ],
          if (reason != null && reason!.isNotEmpty) ...[
            hGap8,
            Text(
              '${context.tr.reason}: $reason',
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey.shade700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
