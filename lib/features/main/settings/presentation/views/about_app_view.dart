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
import 'package:taskora_provider/features/pages/presentation/cubits/about_cubit.dart';

class AboutAppView extends StatelessWidget {
  const AboutAppView({super.key});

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
                        context.tr.about_app,
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    hGap35,
                    BlocBuilder<AboutCubit, AboutState>(
                      builder: (context, state) {
                        if (state is AboutLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is AboutLoaded) {
                          final isArabic =
                              Localizations.localeOf(context).languageCode ==
                                  'ar';
                          final description = isArabic
                              ? state.aboutData.descriptionAr
                              : state.aboutData.descriptionEn;
                          return Text(
                            description ?? context.tr.about_app_description,
                            textAlign: TextAlign.start,
                            style: CustomTextStyle.kTextStyleF14.copyWith(),
                          );
                        } else if (state is AboutError) {
                          return Text(
                            context.tr.about_app_description,
                            textAlign: TextAlign.start,
                            style: CustomTextStyle.kTextStyleF14.copyWith(),
                          );
                        }
                        return Text(
                          context.tr.about_app_description,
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
