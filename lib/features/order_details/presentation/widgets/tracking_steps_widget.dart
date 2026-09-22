import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/step_widget.dart';

class TrackingStepsWidget extends StatelessWidget {
  const TrackingStepsWidget({
    required this.currentStep,
    required this.isInspectionFlow,
    super.key,
  });

  final int currentStep;

  /// Technician-priced orders go through an inspection/pricing stage
  /// instead of a physical "on the way" stage at the same position.
  final bool isInspectionFlow;

  @override
  Widget build(BuildContext context) {
    final steps = <(String, IconData)>[
      (getOrderStatusText(context, 'pending'), Icons.hourglass_empty_rounded),
      (getOrderStatusText(context, 'accepted'), Icons.thumb_up_outlined),
      isInspectionFlow
          ? (
              getOrderStatusText(context, 'price_set'),
              Icons.price_check_outlined,
            )
          : (
              getOrderStatusText(context, 'on_the_way'),
              Icons.directions_car_filled_outlined,
            ),
      (getOrderStatusText(context, 'completed'), Icons.flag_outlined),
    ];

    return Row(
      children: List.generate(
        steps.length * 2 - 1,
        (index) {
          if (index.isEven) {
            final stepIndex = index ~/ 2;
            final (title, icon) = steps[stepIndex];
            return Expanded(
              child: buildStepWidget(
                context: context,
                stepIndex: stepIndex,
                title: title,
                icon: icon,
                currentStep: currentStep,
              ),
            );
          }
          final connectorStepIndex = index ~/ 2;
          final isConnectorDone = currentStep > connectorStepIndex;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 20.h),
              child: SizedBox(
                height: 2.h,
                child: ColoredBox(
                  color: isConnectorDone
                      ? AppColors.primary
                      : AppColors.grey.shade300,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
