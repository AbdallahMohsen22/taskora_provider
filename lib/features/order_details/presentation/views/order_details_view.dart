import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/shared/widgets/help_us_improve_our_services_dialog.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/home/data/models/order_model.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/order_details_widget.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/service_pricing_section.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/total_service_container.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/tracking_order_status_container.dart';

class OrderDetailsView extends StatefulWidget {
  const OrderDetailsView({super.key});

  @override
  State<OrderDetailsView> createState() => _OrderDetailsViewState();
}

class _OrderDetailsViewState extends State<OrderDetailsView> {
  int currentTrackingStep = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 1;
        });
      }
    });
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 2;
        });
      }
    });
    Future.delayed(const Duration(seconds: 14), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 3;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments! as OrderModel;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  locationFuture: LocationProvider.getLocation(),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hGap30,
                        TrackingOrderStatusContainer(
                          currentTrackingStep: currentTrackingStep,
                        ),
                        if (currentTrackingStep == 2)
                          const ServicePricingSection(),
                        hGap20,
                        const OrderDetailsWidget(),
                        hGap20,
                        if (currentTrackingStep != 3)
                          TextButton(
                            onPressed: () {
                              context.pushNamedAndRemoveUntil(
                                Routes.navBar,
                                predicate: (route) => false,
                              );
                            },
                            child: Text(context.tr.cancel_order),
                          ),
                        if (currentTrackingStep == 3)
                          const TotalServiceContainer(),
                        hGap35,
                        if (currentTrackingStep == 3)
                          TextButton(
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
                        hGap35,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
