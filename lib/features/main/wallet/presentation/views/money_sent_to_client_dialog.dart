import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/generated/assets.dart';

class MoneySentToClientDialog extends StatelessWidget {
  const MoneySentToClientDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = ScreenUtil().screenHeight;
    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        vertical: screenHeight * 0.1,
        horizontal: 20.w,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.sent,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              hGap25,
              Text(
                'مبلغ 5000 ر.س',
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              hGap15,
              Row(
                children: [
                  Text(
                    context.tr.to,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  wGap10,
                  Text(
                    'احمد عبد الحميد',
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
              hGap25,
              Center(
                child: CircleAvatar(
                  backgroundColor: AppColors.grey.shade50,
                  radius: 100.r,
                  child: Padding(
                    padding: EdgeInsets.all(30.r),
                    child: SvgPicture.asset(
                      Assets.svgsCelebrate,
                    ),
                  ),
                ),
              ),
              hGap30,
              ElevatedButton(
                onPressed: () => context.pushNamedAndRemoveUntil(
                  Routes.navBar,
                  predicate: (route) => false,
                ),
                child: Text(context.tr.come_back),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
