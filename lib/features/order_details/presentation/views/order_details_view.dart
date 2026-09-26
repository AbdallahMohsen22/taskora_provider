import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/shared/widgets/help_us_improve_our_services_dialog.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_state.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/customer_info_container.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/order_action_buttons.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/order_details_widget.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/postponed_or_cancelled_banner.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/service_pricing_section.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/total_service_container.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/tracking_order_status_container.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({required this.orderId, this.customer, super.key});

  final int orderId;

  /// Customer info passed in from the orders list (the order-details API
  /// endpoint itself does not return a `user` object, only `user_id`).
  final OrderUser? customer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (orderDetails) {
                final status = orderDetails.status?.toLowerCase();
                final isPostponed = status == 'postponed';
                final isCancelled = status == 'cancelled';
                final isCompleted =
                    status == 'completed' ||
                    status == 'done' ||
                    status == 'finished';
                final isArabic =
                    Localizations.localeOf(context).languageCode == 'ar';
                final apiStatusLabel = isArabic
                    ? orderDetails.statusLabelAr
                    : orderDetails.statusLabelEn;

                return CustomScrollView(
                  slivers: [
                    CustomSliverAppBar(
                      locationFuture: LocationProvider.getLocation(),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.p16.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            hGap30,
                            if (isPostponed || isCancelled)
                              PostponedOrCancelledBanner(
                                isPostponed: isPostponed,
                                postponedDate: orderDetails.postponedDate,
                                reason: isPostponed
                                    ? orderDetails.postponeReason
                                    : orderDetails.cancellationReason,
                              )
                            else
                              TrackingOrderStatusContainer(
                                status: orderDetails.status,
                                orderType: orderDetails.type,
                                apiStatusLabel: apiStatusLabel,
                              ),

                            // Show ServicePricingSection if:
                            // 1. Order type is technician_priced (to allow setting price)
                            // 2. Or if the technician has inspected and set a price
                            if (orderDetails.type?.toLowerCase() ==
                                    'technician_priced' ||
                                status == 'technician_inspected' ||
                                status == 'price_set')
                              ServicePricingSection(
                                orderDetails: orderDetails,
                                orderId: orderId,
                              ),
                            hGap20,
                            if (customer != null) ...[
                              CustomerInfoContainer(
                                name: customer!.name,
                                firstName: customer!.firstName,
                                lastName: customer!.lastName,
                                phone: customer!.phone,
                                avatar: customer!.avatar,
                                address: customer!.address,
                                lat: customer!.location?.lat,
                                long: customer!.location?.long,
                              ),
                              hGap20,
                            ] else if (orderDetails.user != null) ...[
                              CustomerInfoContainer(
                                name: orderDetails.user!.name,
                                firstName: orderDetails.user!.firstName,
                                lastName: orderDetails.user!.lastName,
                                phone: orderDetails.user!.phone,
                                avatar: orderDetails.user!.avatar,
                                address: orderDetails.user!.address,
                                lat: orderDetails.user!.location?.lat,
                                long: orderDetails.user!.location?.long,
                              ),
                              hGap20,
                            ],
                            OrderDetailsWidget(
                              orderDetails: orderDetails,
                            ),
                            hGap20,
                            OrderActionButtons(
                              orderId: orderId,
                              status: orderDetails.status,
                            ),
                            hGap20,
                            /*if (!isCompleted)
                              TextButton(
                                onPressed: () {
                                  context.pushNamedAndRemoveUntil(
                                    Routes.navBar,
                                    predicate: (route) => false,
                                  );
                                },
                                child: Text(context.tr.cancel_order),
                              ),*/
                            if (isCompleted)
                              TotalServiceContainer(
                                orderDetails: orderDetails,
                              ),
                            hGap35,
                            /*if (isCompleted)
                              Center(
                                child: TextButton(
                                  style: const ButtonStyle(
                                    foregroundColor: WidgetStatePropertyAll(
                                      AppColors.success,
                                    ),
                                  ),
                                  onPressed: () {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) =>
                                          const HelpUsImproveOurServicesDialog(),
                                    );
                                  },
                                  child: Text(context.tr.customer_rating),
                                ),
                              ),*/
                            hGap35,
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      message,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<OrderDetailsCubit>().getOrderDetails(
                          orderId,
                        );
                      },
                      child: Text(context.tr.retry),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
