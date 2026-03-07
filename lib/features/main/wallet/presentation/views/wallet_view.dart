import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora_provider/generated/assets.dart';

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomSliverAppBar(
              locationFuture: LocationProvider.getLocation(),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap15,
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      height: 270.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          hGap10,
                          Text(
                            context.tr.current_balance,
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          hGap15,
                          Row(
                            children: [
                              Text(
                                "5000",
                                style: CustomTextStyle.kTextStyleF20.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              wGap10,
                              SvgPicture.asset(
                                Assets.svgsRiyal,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.successGreen,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                          hGap15,
                          Text(
                            context.tr.card_number,
                            style: CustomTextStyle.kTextStyleF12.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey,
                            ),
                          ),
                          hGap8,
                          Text(
                            "1234 1234 1234 1234",
                            style: CustomTextStyle.kTextStyleF12.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppColors.grey,
                            ),
                          ),
                          hGap15,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                context.tr.expiry_date,
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                              ),
                              Text(
                                "12/24",
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    hGap30,
                    ElevatedButton(
                      onPressed: () {
                        context.pushNamed(Routes.sendMoney);
                      },
                      child: Text(context.tr.send_money),
                    ),
                    hGap40,
                    const CarouselServiceWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
