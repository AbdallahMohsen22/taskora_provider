import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/enums.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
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
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await context.read<OrdersCubit>().loadOrders();
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value.trim());
  }

  /// Local search by order number (falls back to the internal order id) -
  /// only filters orders already loaded on the client, since this searches
  /// client-side rather than querying the backend.
  List<OrdersModel> _filterOrders(List<OrdersModel> orders) {
    if (_searchQuery.isEmpty) return orders;
    final query = _searchQuery.toLowerCase();
    return orders.where((order) {
      final orderNumber = order.orderNumber?.toString() ?? '';
      final orderId = order.id?.toString() ?? '';
      return orderNumber.contains(query) || orderId.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isSearching = _searchQuery.isNotEmpty;

    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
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
                      searchController: _searchController,
                      onSearchChanged: _onSearchChanged,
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
                          final allOrders = ordersData.data ?? [];
                          final orders = _filterOrders(allOrders);
                          final hasNextPage =
                              !isSearching && ordersData.nextPageUrl != null;

                          if (isSearching && orders.isEmpty) {
                            return SliverToBoxAdapter(
                              child: _NoSearchResults(query: _searchQuery),
                            );
                          }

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

class _NoSearchResults extends StatelessWidget {
  const _NoSearchResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 60.h),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56.r,
              color: AppColors.grey.shade300,
            ),
            SizedBox(height: 12.h),
            Text(
              '${context.tr.no_results_for} "$query"',
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
