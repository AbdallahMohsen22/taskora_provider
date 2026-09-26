import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart';
import 'package:taskora_provider/generated/assets.dart';

class ServicePricingSection extends StatefulWidget {
  const ServicePricingSection({
    required this.orderDetails,
    required this.orderId,
    super.key,
  });

  final OrderDetailsData orderDetails;
  final int orderId;

  @override
  State<ServicePricingSection> createState() => _ServicePricingSectionState();
}

class _ServicePricingSectionState extends State<ServicePricingSection> {
  final TextEditingController _priceController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _handleSetPrice() async {
    final priceText = _priceController.text.trim();
    if (priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr.please_enter_a_price)),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final cubit = context.read<OrderDetailsCubit>();
    final success = await cubit.setPrice(widget.orderId, priceText);

    setState(() {
      _isSubmitting = false;
    });

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr.price_set_successfully)),
      );
      _priceController.clear();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr.failed_to_set_price)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = widget.orderDetails.details;
    final isTechnicianPriced =
        widget.orderDetails.type?.toLowerCase() == 'technician_priced';
    final hasPricing =
        details?.pricePerService != null ||
        details?.subTotalPrice != null ||
        details?.totalPrice != null;

    // Show pricing section if:
    // 1. Order type is technician_priced (to allow setting price)
    // 2. Or if pricing information is already available
    if (!isTechnicianPriced && !hasPricing) {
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
        // If technician_priced and price not set yet, show input form
        if (isTechnicianPriced && !hasPricing) ...[
          TextFormField(
            controller: _priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
            ],
            decoration: InputDecoration(
              labelText: context.tr.service_price,
              hintText: context.tr.enter_price,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(
                  Assets.svgsRiyal,
                  height: 9.h,
                  width: 9.w,
                ),
              ),
            ),
          ),
          hGap15,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _handleSetPrice,
              child: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(context.tr.set_price),
            ),
          ),
        ],
        // Show pricing information if available
        if (hasPricing) ...[
          if (details?.pricePerService != null)
            _buildPricingRow(
              context,
              label: context.tr.price_per_service,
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
            "${value} ﷼ ",
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
