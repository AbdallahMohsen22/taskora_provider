import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';
import 'package:taskora_provider/features/order_details/presentation/widgets/total_service_container_item.dart';

class TotalServiceContainer extends StatelessWidget {
  const TotalServiceContainer({required this.orderDetails, super.key});

  final OrderDetailsData orderDetails;

  String _getPaymentMethod(BuildContext context) {
    final paymentMethod = orderDetails.details?.paymentMethod;
    if (paymentMethod != null && paymentMethod.isNotEmpty) {
      return paymentMethod;
    }
    return context.tr.cash ?? 'Cash';
  }

  String _calculateTotal() {
    final details = orderDetails.details;
    if (details?.totalPrice != null) {
      return details!.totalPrice!;
    }
    if (details?.acceptPrice != null) {
      return details!.acceptPrice!;
    }
    return '0';
  }

  @override
  Widget build(BuildContext context) {
    final details = orderDetails.details;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.total_service_cost,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          hGap15,
          TotalServiceContainerItem(
            serviceTitle: context.tr.payment_method,
            serviceValue: _getPaymentMethod(context),
          ),
          if (details?.subTotalPrice != null) ...[
            hGap15,
            TotalServiceContainerItem(
              serviceTitle: context.tr.subtotal,
              serviceValue: details!.subTotalPrice!,
            ),
          ],
          if (details?.discountValue != null &&
              details!.discountValue! > 0) ...[
            hGap15,
            TotalServiceContainerItem(
              serviceTitle: context.tr.discount ?? 'Discount',
              serviceValue: details.discountValue!.toStringAsFixed(2),
            ),
          ],
          if (details?.addedValue != null && details!.addedValue! > 0) ...[
            hGap15,
            TotalServiceContainerItem(
              serviceTitle: context.tr.serviceFee ?? 'Service Fee',
              serviceValue: details.addedValue!.toStringAsFixed(2),
            ),
          ],
          hGap15,
          TotalServiceContainerItem(
            serviceTitle: context.tr.total_service_cost_with_vat,
            serviceValue: _calculateTotal(),
          ),
        ],
      ),
    );
  }
}
