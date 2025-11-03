import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/privacy_policy_cubit.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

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
                    Center(
                      child: Text(
                        context.tr.privacyPolicy,
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    hGap35,
                    BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
                      builder: (context, state) {
                        if (state is PrivacyPolicyLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is PrivacyPolicyLoaded) {
                          final isArabic =
                              Localizations.localeOf(context).languageCode ==
                                  'ar';
                          final description = isArabic
                              ? state.privacyPolicyData.descriptionAr
                              : state.privacyPolicyData.descriptionEn;
                          return Text(
                            description ??
                                context.tr.privacy_policy_description,
                            textAlign: TextAlign.start,
                            style: CustomTextStyle.kTextStyleF14.copyWith(),
                          );
                        } else if (state is PrivacyPolicyError) {
                          return Text(
                            context.tr.privacy_policy_description,
                            textAlign: TextAlign.start,
                            style: CustomTextStyle.kTextStyleF14.copyWith(),
                          );
                        }
                        return Text(
                          context.tr.privacy_policy_description,
                          textAlign: TextAlign.start,
                          style: CustomTextStyle.kTextStyleF14.copyWith(),
                        );
                      },
                    ),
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
