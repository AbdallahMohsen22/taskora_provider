import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';

part 'order_details_state.freezed.dart';

@freezed
class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState.initial() = _Initial;
  const factory OrderDetailsState.loading() = _Loading;
  const factory OrderDetailsState.success({
    required OrderDetailsData orderDetails,
  }) = _Success;
  const factory OrderDetailsState.error({
    required String message,
  }) = _Error;
}


