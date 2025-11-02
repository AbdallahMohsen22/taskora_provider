import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';

part 'orders_state.freezed.dart';

@freezed
class OrdersState with _$OrdersState {
  const factory OrdersState.initial() = _Initial;
  const factory OrdersState.loading() = _Loading;
  const factory OrdersState.success({
    required OrdersData ordersData,
    @Default(false) bool isLoadingMore,
  }) = _Success;
  const factory OrdersState.empty() = _Empty;
  const factory OrdersState.error({
    required String message,
  }) = _Error;
}
