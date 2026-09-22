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

  /// Accept a pending order.
  Future<bool> acceptOrder(int orderId) => _changeStatus(orderId, 'accepted');

  /// Technician is heading to the service location.
  Future<bool> startOnTheWay(int orderId) =>
      _changeStatus(orderId, 'on_the_way');

  /// Mark the order as completed.
  Future<bool> completeOrder(int orderId) =>
      _changeStatus(orderId, 'completed');

  Future<bool> _changeStatus(int orderId, String orderStatus) async {
    try {
      final response = await _repository.changeStatus(orderId, orderStatus);
      if (response.success == true) {
        logI('Order $orderId status changed to $orderStatus');
        await getOrderDetails(orderId);
        return true;
      } else {
        logW('Failed to change order $orderId status to $orderStatus: ${response.message}');
        return false;
      }
    } catch (e) {
      logE('Error changing order $orderId status to $orderStatus: $e');
      return false;
    }
  }

  /// Postpone an order to a new date/time with a reason.
  Future<bool> postponeOrder(
    int orderId, {
    required String postponedDate,
    required String reason,
  }) async {
    try {
      final response = await _repository.postponeOrder(
        orderId,
        postponedDate: postponedDate,
        reason: reason,
      );
      if (response.success == true) {
        logI('Order $orderId postponed to $postponedDate');
        await getOrderDetails(orderId);
        return true;
      } else {
        logW('Failed to postpone order $orderId: ${response.message}');
        return false;
      }
    } catch (e) {
      logE('Error postponing order $orderId: $e');
      return false;
    }
  }

  /// Cancel an order with a reason.
  Future<bool> cancelOrder(int orderId, {required String reason}) async {
    try {
      final response = await _repository.cancelOrder(orderId, reason: reason);
      if (response.success == true) {
        logI('Order $orderId cancelled');
        await getOrderDetails(orderId);
        return true;
      } else {
        logW('Failed to cancel order $orderId: ${response.message}');
        return false;
      }
    } catch (e) {
      logE('Error cancelling order $orderId: $e');
      return false;
    }
  }
}
