import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/shared/widgets/progress_indicator_widget.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/status_message_widget.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/tracking_steps_widget.dart';

/// Shows live progress for an order's real, active statuses
/// (pending/accepted/on_the_way-or-inspecting/completed). Postponed and
/// cancelled orders don't belong on this linear progression - render
/// PostponedOrCancelledBanner instead for those.
class TrackingOrderStatusContainer extends StatelessWidget {
  const TrackingOrderStatusContainer({
    required this.status,
    this.orderType,
    this.apiStatusLabel,
    super.key,
  });

  final String? status;
  final String? orderType;
  final String? apiStatusLabel;

  bool get _isInspectionFlow => orderType?.toLowerCase() == 'technician_priced';

  int get _stageIndex {
    switch (status?.toLowerCase()) {
      case 'pending':
        return 0;
      case 'accepted':
        return 1;
      case 'on_the_way':
      case 'technician_inspected':
      case 'price_set':
      case 'in_progress':
      case 'in-progress':
        return 2;
      case 'completed':
      case 'done':
      case 'finished':
        return 3;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stageIndex = _stageIndex;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        children: [
          if (stageIndex == 3)
            const SizedBox()
          else
            const ProgressIndicatorWidget(),
          hGap20,
          StatusMessageWidget(
            status: status,
            apiStatusLabel: apiStatusLabel,
          ),
          hGap20,
          TrackingStepsWidget(
            currentStep: stageIndex,
            isInspectionFlow: _isInspectionFlow,
          ),
        ],
      ),
    );
  }
}
