import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_cubit.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_state.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/monthly_stats_grid_view.dart';
import 'package:taskora_provider/generated/assets.dart';

class HomeWithNoOrderWidget extends StatelessWidget {
  const HomeWithNoOrderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatisticsCubit, StatisticsState>(
      builder: (context, state) {
        final statisticsData = state is StatisticsSuccess
            ? state.statisticsData
            : null;
        final isLoadingStatistics = state is StatisticsLoading;
        final averageRatingString =
            statisticsData?.reviews?.averageRating ?? '0.0';
        final averageRating = (double.tryParse(averageRatingString) ?? 0.0)
            .toStringAsFixed(1);
        final reviewsCount = statisticsData?.reviews?.reviewsCount ?? 0;

        return SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
                balance: statisticsData?.balance,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.p16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      hGap15,
                      Row(
                        children: [
                          Text(
                            context.tr.review,
                            style: CustomTextStyle.kTextStyleF16,
                          ),
                          wGap15,
                          Text(
                            averageRating,
                            style: CustomTextStyle.kTextStyleF16,
                          ),
                          wGap10,
                          SvgPicture.asset(Assets.svgsActiveStar),
                          wGap10,
                          Text(
                            '($reviewsCount)',
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              color: AppColors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      hGap20,
                      Text(
                        context.tr.monthly_stats,
                        style: CustomTextStyle.kTextStyleF18.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      hGap15,
                      Text(
                        context.tr.all_services_for_home,
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: AppColors.grey.shade500,
                        ),
                      ),
                      hGap15,
                    ],
                  ),
                ),
              ),
              MonthlyStatsGridView(
                statisticsData: statisticsData,
                isLoadingStatistics: isLoadingStatistics,
              ),
              SliverToBoxAdapter(
                child: hGap40,
              ),
              const SliverToBoxAdapter(
                child: CarouselServiceWidget(),
              ),
              SliverToBoxAdapter(
                child: hGap30,
              ),
            ],
          ),
        );
      },
    );
  }
}
