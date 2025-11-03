import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/order_details/data/repositories/order_details_repository.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this._repository)
    : super(const OrderDetailsState.initial());

  static OrderDetailsCubit get(context) =>
      BlocProvider.of<OrderDetailsCubit>(context);

  final OrderDetailsRepository _repository;

  Future<void> getOrderDetails(int orderId) async {
    try {
      emit(const OrderDetailsState.loading());

      final response = await _repository.getOrderDetails(orderId);

      if (response.success == true && response.data != null) {
        emit(OrderDetailsState.success(orderDetails: response.data!));
        logI('Order details loaded successfully for order ID: $orderId');
      } else {
        emit(
          OrderDetailsState.error(
            message: response.message ?? 'Failed to load order details',
          ),
        );
        logW('Failed to load order details: ${response.message}');
      }
    } catch (e) {
      logE('Error loading order details: $e');
      emit(
        OrderDetailsState.error(
          message: 'An error occurred while loading order details',
        ),
      );
    }
  }
}
