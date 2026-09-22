import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

Widget buildStepWidget({
  required BuildContext context,
  required int stepIndex,
  required int currentStep,
  required String title,
  required IconData icon,
}) {
  final isDone = currentStep > stepIndex;
  final isCurrent = currentStep == stepIndex;
  final isActive = isDone || isCurrent;

  return Column(
    children: [
      Container(
        width: 32.r,
        height: 32.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? AppColors.primary : AppColors.white,
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.grey.shade300,
            width: 2,
          ),
        ),
        child: Icon(
          isDone ? Icons.check_rounded : icon,
          size: 16.r,
          color: isActive ? AppColors.white : AppColors.grey.shade400,
        ),
      ),
      hGap8,
      Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: CustomTextStyle.kTextStyleF11.copyWith(
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          color: isActive ? AppColors.black : AppColors.grey.shade500,
        ),
      ),
    ],
  );
}
