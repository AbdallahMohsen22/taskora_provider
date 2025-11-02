import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/features/main/home/data/repositories/statistics_repository.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  StatisticsCubit() : super(const StatisticsInitial());

  static StatisticsCubit get(BuildContext context) =>
      BlocProvider.of<StatisticsCubit>(context);

  final StatisticsRepository _statisticsRepository = di<StatisticsRepository>();

  Future<void> getStatistics() async {
    emit(const StatisticsLoading());

    try {
      final statisticsResponse = await _statisticsRepository.getStatistics();

      if (statisticsResponse.success == true &&
          statisticsResponse.data != null) {
        emit(StatisticsSuccess(statisticsData: statisticsResponse.data!));
      } else {
        emit(
          StatisticsError(
            message:
                statisticsResponse.message ?? 'Failed to load statistics',
          ),
        );
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(StatisticsError(message: errorMessage));
    } catch (e) {
      emit(StatisticsError(message: e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      // Check for validation errors first
      if (data["errors"] is Map<String, dynamic>) {
        final errorsMap = data["errors"] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join("\n");
      }
      // Fallback to message field
      if (data["message"] != null) {
        return data["message"].toString();
      }
    }
    if (data is String) return data;
    return "An error occurred. Please try again.";
  }
}

