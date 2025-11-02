import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/features/main/orders/presentation/widgets/order_item.dart';

class OrdersList extends StatefulWidget {
  const OrdersList({
    required this.orders,
    required this.hasNextPage,
    super.key,
  });

  final List<OrdersModel> orders;
  final bool hasNextPage;

  @override
  State<OrdersList> createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {
  int _lastTriggeredIndex = -1;

  void _checkAndLoadMore(int index) {
    // Check if we need to load more when reaching near the end
    // Trigger when we're 3 items from the end
    if (widget.orders.isNotEmpty &&
        index >= widget.orders.length - 3 &&
        widget.hasNextPage &&
        index != _lastTriggeredIndex) {
      _lastTriggeredIndex = index;

      logI('Triggering load more at index $index');
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          context.read<OrdersCubit>().loadMoreOrders();
        }
      });
    }
  }

  @override
  void didUpdateWidget(OrdersList oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset when the list changes
    if (oldWidget.orders.length != widget.orders.length) {
      _lastTriggeredIndex = -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          // Check if we need to load more
          _checkAndLoadMore(index);

          if (index < widget.orders.length) {
            return OrderItem(order: widget.orders[index]);
          }

          // Loading indicator at the bottom
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(),
            ),
          );
        },
        childCount: widget.hasNextPage
            ? widget.orders.length + 1
            : widget.orders.length,
      ),
    );
  }
}
