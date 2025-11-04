import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/order_details/data/models/set_price_request_model.dart';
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

  Future<bool> setPrice(int orderId, String servicePrice) async {
    try {
      // Don't change state to loading to avoid losing current order details
      final requestModel = SetPriceRequestModel(servicePrice: servicePrice);
      final response = await _repository.setPrice(orderId, requestModel);

      if (response.success == true) {
        logI('Price set successfully for order ID: $orderId');
        // Refresh order details after setting price
        await getOrderDetails(orderId);
        return true;
      } else {
        logW('Failed to set price: ${response.message}');
        return false;
      }
    } catch (e) {
      logE('Error setting price: $e');
      return false;
    }
  }
}
