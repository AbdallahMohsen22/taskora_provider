import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/send_money_dialog.dart';
import 'package:taskora_provider/generated/assets.dart';

class SendMoneyView extends StatelessWidget {
  const SendMoneyView({super.key});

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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hGap10,
                        Text(
                          context.tr.send_money,
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        hGap35,
                        CustomFormField(
                          stream: const Stream.empty(),
                          onChanged: (value) {},
                          hint: context.tr.account_number,
                        ),
                        hGap15,
                        CustomFormField(
                          postIcon: Padding(
                            padding: EdgeInsets.all(10.r),
                            child: SvgPicture.asset(
                              Assets.svgsRiyal,
                              height: 20.h,
                              width: 20.w,
                            ),
                          ),
                          stream: const Stream.empty(),
                          onChanged: (value) {},
                          hint: context.tr.amount,
                        ),
                      ],
                    ),
                    hGap30,
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => const SendMoneyDialog(),
                        );
                      },
                      child: Text(context.tr.send),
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
