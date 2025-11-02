import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/features/sliders/data/repositories/sliders_repository.dart';
import 'package:taskora_provider/features/sliders/presentation/cubits/sliders_state.dart';

class SlidersCubit extends Cubit<SlidersState> {
  SlidersCubit() : super(const SlidersInitial());

  static SlidersCubit get(BuildContext context) =>
      BlocProvider.of<SlidersCubit>(context);

  final SlidersRepository _slidersRepository = di<SlidersRepository>();

  Future<void> getSliders() async {
    emit(const SlidersLoading());

    try {
      final slidersResponse = await _slidersRepository.getSliders();

      if (slidersResponse.success == true && slidersResponse.data != null) {
        emit(SlidersSuccess(sliders: slidersResponse.data!));
      } else {
        emit(
          SlidersError(
            message: slidersResponse.message ?? 'Failed to load sliders',
          ),
        );
      }
    } on DioException catch (e) {
      // Extract user-friendly error message from DioException
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(SlidersError(message: errorMessage));
    } catch (e) {
      emit(SlidersError(message: e.toString()));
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
