import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

Container buildStatusContainer(BuildContext context, String status) {
  switch (status) {
    case "في انتظار التسعير":
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.grey.shade300,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Text(
          status,
          style: CustomTextStyle.kTextStyleF10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.white,
          ),
        ),
      );
    case "تمت العملية بنجاح":
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Text(
          status,
          style: CustomTextStyle.kTextStyleF10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.white,
          ),
        ),
      );
    case "تم الالغاء":
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.grey.shade300),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Text(
          status,
          style: CustomTextStyle.kTextStyleF10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.grey,
          ),
        ),
      );
    default:
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.grey.shade300,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Text(
          status,
          style: CustomTextStyle.kTextStyleF10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.white,
          ),
        ),
      );
  }
}
