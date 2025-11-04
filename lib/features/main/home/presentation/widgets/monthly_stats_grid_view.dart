import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/features/main/home/data/models/monthly_stat_model.dart';
import 'package:taskora_provider/features/main/home/data/statistics_response_model.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/monthly_stat_item.dart';

class MonthlyStatsGridView extends StatelessWidget {
  const MonthlyStatsGridView({
    this.statisticsData,
    this.isLoadingStatistics = false,
    super.key,
  });

  final StatisticsData? statisticsData;
  final bool isLoadingStatistics;

  @override
  Widget build(BuildContext context) {
    final monthlyStats = _getMonthlyStats(context);

    if (isLoadingStatistics) {
      return SliverToBoxAdapter(
        child: Container(
          height: 200.h,
          padding: const EdgeInsets.all(16),
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return SliverGrid.builder(
      itemCount: monthlyStats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.4,
        mainAxisSpacing: 10.h,
        crossAxisSpacing: 10.w,
      ),
      itemBuilder: (context, index) {
        return MonthlyStatItem(monthlyStat: monthlyStats[index]);
      },
    );
  }

  List<MonthlyStatModel> _getMonthlyStats(BuildContext context) {
    final orders = statisticsData?.orders;

    return [
      MonthlyStatModel(
        title: context.tr.total_money,
        value: "${statisticsData?.balance ?? '0.00'} ﷼ ",
      ),
      MonthlyStatModel(
        title: context.tr.requests,
        value: (orders?.totalOrders ?? 0).toString(),
      ),
      MonthlyStatModel(
        title: context.tr.monthly_stats,
        value: (orders?.completedOrders ?? 0).toString(),
      ),
      MonthlyStatModel(
        title: context.tr.pending_orders,
        value: (orders?.pendingOrders ?? 0).toString(),
      ),
    ];
  }
}
