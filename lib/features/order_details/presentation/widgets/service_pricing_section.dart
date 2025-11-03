import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';

class ServicePricingSection extends StatelessWidget {
  const ServicePricingSection({required this.orderDetails, super.key});

  final OrderDetailsData orderDetails;

  @override
  Widget build(BuildContext context) {
    // Show pricing information if available
    final details = orderDetails.details;
    final hasPricing =
        details?.pricePerService != null ||
        details?.subTotalPrice != null ||
        details?.totalPrice != null;

    if (!hasPricing) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        hGap20,
        Text(
          context.tr.service_pricing,
          style: CustomTextStyle.kTextStyleF12.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.grey,
          ),
        ),
        hGap15,
        if (details?.pricePerService != null)
          _buildPricingRow(
            context,
            label: context.tr.price_per_service ?? 'Price per Service',
            value: details!.pricePerService!,
          ),
        if (details?.subTotalPrice != null) ...[
          hGap10,
          _buildPricingRow(
            context,
            label: context.tr.subtotal,
            value: details!.subTotalPrice!,
          ),
        ],
        if (details?.totalPrice != null) ...[
          hGap10,
          _buildPricingRow(
            context,
            label: context.tr.total_price,
            value: details!.totalPrice!,
            isTotal: true,
          ),
        ],
        hGap15,
      ],
    );
  }

  Widget _buildPricingRow(
    BuildContext context, {
    required String label,
    required String value,
    bool isTotal = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isTotal
            ? AppColors.primary.withValues(alpha: 0.1)
            : AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isTotal ? AppColors.primary : AppColors.grey.shade300,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
