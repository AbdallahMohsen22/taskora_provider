import 'package:taskora_provider/features/main/home/data/statistics_response_model.dart';

sealed class StatisticsState {
  const StatisticsState();
}

class StatisticsInitial extends StatisticsState {
  const StatisticsInitial();
}

class StatisticsLoading extends StatisticsState {
  const StatisticsLoading();
}

class StatisticsSuccess extends StatisticsState {
  final StatisticsData statisticsData;

  const StatisticsSuccess({required this.statisticsData});
}

class StatisticsError extends StatisticsState {
  final String message;

  const StatisticsError({required this.message});
}

