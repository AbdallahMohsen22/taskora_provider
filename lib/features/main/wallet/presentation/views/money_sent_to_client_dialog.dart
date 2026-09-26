import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/generated/assets.dart';

class MoneySentToClientDialog extends StatelessWidget {
  const MoneySentToClientDialog({
    required this.amount,
    required this.recipientName,
    this.message,
    super.key,
  });

  final String amount;
  final String recipientName;
  final String? message;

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
                message ?? context.tr.sent,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              hGap25,
              Text(
                '$amount ر.س',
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
                    recipientName,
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
                onPressed: () {
                  // Return to the existing NavBar still underneath on the
                  // stack, rather than pushing a fresh one - that would
                  // recreate every tab's cubit and refetch all its data.
                  //
                  // Popping until route.settings.name == Routes.navBar is
                  // NOT safe: when the user was already logged in at app
                  // startup, MainView returns NavBar() directly as the
                  // content of the app's root route (named "/" by
                  // MaterialApp.home) - Routes.navBar is only ever used as
                  // a route name via the login flow's
                  // pushNamedAndRemoveUntil. In the startup case the
                  // predicate never matches, so popUntil overshoots past
                  // NavBar's own route and hits its
                  // PopScope(canPop: false), which synchronously shows the
                  // "close app?" dialog while the Navigator is still mid
                  // popUntil - crashing with a '!_debugLocked' assertion.
                  // isFirst is correct in both cases: NavBar's route is
                  // always the bottom of the stack, whichever name it has.
                  Navigator.of(
                    context,
                  ).popUntil((route) => route.isFirst);
                },
                child: Text(context.tr.come_back),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
