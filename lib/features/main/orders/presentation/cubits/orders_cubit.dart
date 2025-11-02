import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/data/models/schedule_order_request_model.dart';
import 'package:taskora_provider/features/main/orders/data/repositories/orders_repository.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._ordersRepository) : super(const OrdersState.initial());

  static OrdersCubit get(BuildContext context) =>
      BlocProvider.of<OrdersCubit>(context);

  final OrdersRepository _ordersRepository;

  int _currentPage = 1;
  bool _hasMorePages = true;
  List<OrdersModel> _allOrders = [];
  bool _isLoadingMore = false;

  Future<void> loadOrders({int? page, bool loadMore = false}) async {
    if (loadMore) {
      // Load more orders for pagination
      if (!_hasMorePages) {
        logI('No more pages to load');
        return;
      }

      if (_isLoadingMore) {
        logI('Already loading more orders');
        return;
      }

      logI('Starting to load more orders for page ${_currentPage + 1}...');
      _isLoadingMore = true;

      // Emit loading state
      state.maybeWhen(
        success: (ordersData, isLoadingMore) {
          emit(
            OrdersState.success(ordersData: ordersData, isLoadingMore: true),
          );
        },
        orElse: () {
          logW('Cannot load more: not in success state');
          _isLoadingMore = false;
        },
      );

      // If we failed to emit loading state, return
      if (!_isLoadingMore) {
        return;
      }
    } else {
      // Initial load - API typically uses page 1 as first page
      _currentPage = page ?? 1;
      _allOrders = [];
      _hasMorePages = true;
      _isLoadingMore = false;
      emit(const OrdersState.loading());
    }

    try {
      final currentPageNum = loadMore ? _currentPage + 1 : _currentPage;
      logI('Fetching page: $currentPageNum (loadMore: $loadMore)');
      final response = await _ordersRepository.getAllOrders(
        page: currentPageNum,
      );

      if (response.success == true && response.data != null) {
        final ordersData = response.data!;
        logI(
          'API Response: current_page=${ordersData.currentPage}, items=${ordersData.data?.length}, nextPageUrl=${ordersData.nextPageUrl}',
        );

        if (ordersData.data != null && ordersData.data!.isNotEmpty) {
          if (loadMore) {
            logI(
              'Adding ${ordersData.data!.length} new orders to existing ${_allOrders.length} orders',
            );
            // Append new orders to existing ones
            _allOrders.addAll(ordersData.data!);
            _currentPage = currentPageNum;

            // Check if there are more pages
            _hasMorePages = ordersData.nextPageUrl != null;
            logI(
              'Has more pages: $_hasMorePages, nextPageUrl: ${ordersData.nextPageUrl}',
            );

            // Update the orders data with combined list
            final updatedData = OrdersData(
              currentPage: ordersData.currentPage,
              data: _allOrders,
              firstPageUrl: ordersData.firstPageUrl,
              from: 1,
              lastPage: ordersData.lastPage,
              lastPageUrl: ordersData.lastPageUrl,
              links: ordersData.links,
              nextPageUrl: ordersData.nextPageUrl,
              path: ordersData.path,
              perPage: ordersData.perPage,
              prevPageUrl: ordersData.prevPageUrl,
              to: _allOrders.length,
              total: ordersData.total,
            );

            _isLoadingMore = false;
            logI(
              'Emitting success state with ${_allOrders.length} total orders',
            );
            emit(
              OrdersState.success(
                ordersData: updatedData,
                isLoadingMore: false,
              ),
            );
            logI(
              'Loaded more orders for page $currentPageNum. Total orders: ${_allOrders.length}',
            );
          } else {
            // Initial load
            _allOrders = List.from(ordersData.data!);
            _currentPage = currentPageNum;
            _hasMorePages = ordersData.nextPageUrl != null;
            _isLoadingMore = false;

            emit(
              OrdersState.success(ordersData: ordersData, isLoadingMore: false),
            );
            logI('Loaded orders successfully for page ${page ?? 1}');
          }
        } else {
          if (loadMore) {
            _hasMorePages = false;
            _isLoadingMore = false;
            state.maybeWhen(
              success: (ordersData, isLoadingMore) {
                emit(
                  OrdersState.success(
                    ordersData: ordersData,
                    isLoadingMore: false,
                  ),
                );
              },
              orElse: () {},
            );
          } else {
            emit(const OrdersState.empty());
            logW('No orders found');
          }
        }
      } else {
        _isLoadingMore = false;
        emit(
          OrdersState.error(
            message: response.message ?? 'Failed to load orders',
          ),
        );
        logE('Error: ${response.message}');
      }
    } on DioException catch (e) {
      _isLoadingMore = false;
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(OrdersState.error(message: errorMessage));
      logE('Dio error loading orders: $errorMessage');
    } catch (e) {
      _isLoadingMore = false;
      emit(OrdersState.error(message: e.toString()));
      logE('Error loading orders: $e');
    }
  }

  Future<void> loadMoreOrders() async {
    await loadOrders(loadMore: true);
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) {
      return 'Network error occurred';
    }

    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message != null && message is String) {
        return message;
      }
    }

    return 'An error occurred while loading orders';
  }

  void refreshOrders() {
    loadOrders();
  }

  String? _lastScheduleMessage;

  String? get lastScheduleMessage => _lastScheduleMessage;

  Future<bool> scheduleOrder({
    required int orderId,
    required String startDate,
    required String startTime,
  }) async {
    try {
      logI('Scheduling order $orderId for $startDate at $startTime');
      _lastScheduleMessage = null;

      final request = ScheduleOrderRequestModel(
        dates: {
          orderId: ScheduleOrderDate(
            startDate: startDate,
            startTime: startTime,
          ),
        },
      );

      final response = await _ordersRepository.scheduleOrder(request);

      if (response.success == true) {
        _lastScheduleMessage =
            response.message ?? 'Orders have been scheduled successfully.';
        logI('Order scheduled successfully. Refreshing orders list...');
        // Refresh orders to get updated status
        await loadOrders();
        return true;
      } else {
        _lastScheduleMessage = response.message ?? 'Failed to schedule order.';
        logE('Failed to schedule order: ${response.message}');
        return false;
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      _lastScheduleMessage = errorMessage;
      logE('Dio error scheduling order: $errorMessage');
      return false;
    } catch (e) {
      _lastScheduleMessage = 'An error occurred while scheduling the order.';
      logE('Error scheduling order: $e');
      return false;
    }
  }
}
