import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

Container buildStatusContainer(BuildContext context, String status) {
  final statusColor = getOrderStatusColor(status);
  final statusText = getOrderStatusText(context, status);
  
  // Special handling for cancelled status - white background with border
  final isCancelled = status.toLowerCase() == 'cancelled';
  
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: isCancelled ? AppColors.white : statusColor,
      border: isCancelled ? Border.all(color: AppColors.grey.shade300) : null,
      borderRadius: BorderRadius.circular(5.r),
    ),
    child: Text(
      statusText,
      style: CustomTextStyle.kTextStyleF10.copyWith(
        fontWeight: FontWeight.w400,
        color: isCancelled ? AppColors.grey : AppColors.white,
      ),
    ),
  );
}
