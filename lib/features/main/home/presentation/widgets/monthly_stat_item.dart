import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/home/data/models/monthly_stat_model.dart';

class MonthlyStatItem extends StatelessWidget {
  const MonthlyStatItem({
    required this.monthlyStat,
    super.key,
  });

  final MonthlyStatModel monthlyStat;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            height: 90.h,
            margin: EdgeInsetsDirectional.only(
              start: 10.w,
              end: 10.w,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(
              child: Text(
                monthlyStat.value,
                style: CustomTextStyle.kTextStyleF24.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryBlue,
                ),
              ),
            ),
          ),
        ),
        hGap10,
        Text(
          monthlyStat.title,
          style: CustomTextStyle.kTextStyleF12,
        ),
      ],
    );
  }
}
