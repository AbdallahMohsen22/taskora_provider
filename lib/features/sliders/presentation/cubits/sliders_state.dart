import 'package:taskora_provider/features/sliders/data/models/sliders_response_model.dart';

sealed class SlidersState {
  const SlidersState();
}

class SlidersInitial extends SlidersState {
  const SlidersInitial();
}

class SlidersLoading extends SlidersState {
  const SlidersLoading();
}

class SlidersSuccess extends SlidersState {
  final List<SliderData> sliders;

  const SlidersSuccess({required this.sliders});
}

class SlidersError extends SlidersState {
  final String message;

  const SlidersError({required this.message});
}
