import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/enums.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_state.dart';
import 'package:taskora_provider/features/main/orders/presentation/widgets/orders_list.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await context.read<OrdersCubit>().loadOrders();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<OrdersCubit>()..loadOrders(),
      child: SafeArea(
        child: Scaffold(
          body: BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    CustomSliverAppBar(
                      locationFuture: LocationProvider.getLocation(),
                      currentTab: Tabs.requests,
                    ),
                    SliverPadding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: Dimensions.p16.w,
                        vertical: Dimensions.p16.h,
                      ),
                      sliver: state.when(
                        initial: () => const SliverToBoxAdapter(
                          child: SizedBox.shrink(),
                        ),
                        loading: () => const SliverToBoxAdapter(
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        success: (ordersData, isLoadingMore) {
                          final orders = ordersData.data ?? [];
                          final hasNextPage = ordersData.nextPageUrl != null;

                          return OrdersList(
                            orders: orders,
                            hasNextPage: hasNextPage && !isLoadingMore,
                          );
                        },
                        empty: () => const SliverToBoxAdapter(
                          child: Center(
                            child: Text('No orders found'),
                          ),
                        ),
                        error: (message) => SliverToBoxAdapter(
                          child: Center(
                            child: Column(
                              children: [
                                Text(message),
                                ElevatedButton(
                                  onPressed: () {
                                    context.read<OrdersCubit>().loadOrders();
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
