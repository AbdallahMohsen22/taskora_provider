import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/features/main/home/data/models/monthly_stat_model.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/monthly_stat_item.dart';

class MonthlyStatsGridView extends StatelessWidget {
  const MonthlyStatsGridView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final monthlyStats = getMonthlyStats(context);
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
}
