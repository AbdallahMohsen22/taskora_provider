import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/helpers/spacing.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';
import 'package:taskora_provider/generated/assets.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({required this.orderDetails, super.key});

  final OrderDetailsData orderDetails;

  String _getServiceName(BuildContext context) {
    // Try to get localized service name
    if (orderDetails.service?.nameAr != null &&
        Localizations.localeOf(context).languageCode == 'ar') {
      return orderDetails.service!.nameAr!;
    }
    if (orderDetails.service?.nameEn != null) {
      return orderDetails.service!.nameEn!;
    }
    return context.tr.services;
  }

  String _formatDateTime(String? dateString) {
    if (dateString == null) return '';
    try {
      final date = DateTime.parse(dateString);
      return '${date.stringFormat(DateFormatType.shortDayMonthYear)} ${date.stringFormat(DateFormatType.timeOnly)}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.order_details,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          hGap15,

          /// Order Number
          if (orderDetails.orderNumber != null)
            _buildDetailRow(
              context,
              icon: Assets.svgsService,
              label: context.tr.request_number,
              value: '#${orderDetails.orderNumber}',
            ),
          verticalSpace(12),

          if (orderDetails.orderNumber != null) horizontalSpace(12),

          /// Service Name
          _buildDetailRow(
            context,
            icon: Assets.svgsService,
            label: context.tr.services,
            value: _getServiceName(context),
          ),
          verticalSpace(12),

          if (orderDetails.startDate != null) horizontalSpace(12),

          /// Start Date/Time
          if (orderDetails.startDate != null)
            _buildDetailRow(
              context,
              icon: Assets.svgsTime,
              label: context.tr.date,
              value: _formatDateTime(orderDetails.startDate),
            ),
          verticalSpace(12),

          if (orderDetails.endDate != null) horizontalSpace(12),

          /// End Date/Time
          if (orderDetails.endDate != null)
            _buildDetailRow(
              context,
              icon: Assets.svgsTime,
              label: context.tr.end_date,
              value: _formatDateTime(orderDetails.endDate),
            ),
          verticalSpace(12),

          /// Additional Services
          if (orderDetails.additionalServices != null &&
              orderDetails.additionalServices!.isNotEmpty) ...[
            horizontalSpace(12),
            _buildDetailRow(
              context,
              icon: Assets.svgsService,
              label: context.tr.additional_services,
              value:
                  '${orderDetails.additionalServices!.length} ${context.tr.service}',
            ),
            verticalSpace(12),
          ],

          _buildPriceBreakdown(context),
        ],
      ),
    );
  }

  Widget _buildPriceBreakdown(BuildContext context) {
    final details = orderDetails.details;
    if (details == null) return const SizedBox.shrink();

    final hasAnyPricing = details.discountValue != null ||
        details.addedValue != null ||
        details.subTotalPrice != null ||
        details.totalPrice != null ||
        details.paymentMethod != null;
    if (!hasAnyPricing) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.price_details,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.grey.shade600,
              ),
            ),
            hGap10,
            if (details.discountValue != null)
              _buildPriceRow(
                context,
                label: context.tr.discount,
                amount: details.discountValue!,
              ),
            if (details.addedValue != null)
              _buildPriceRow(
                context,
                label: context.tr.added_value,
                amount: details.addedValue!,
              ),
            if (details.subTotalPrice != null)
              _buildPriceRow(
                context,
                label: context.tr.subtotal,
                amount: double.tryParse(details.subTotalPrice!) ?? 0,
              ),
            if (details.totalPrice != null) ...[
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Divider(height: 1.h, color: AppColors.grey.shade200),
              ),
              _buildPriceRow(
                context,
                label: context.tr.total_price,
                amount: double.tryParse(details.totalPrice!) ?? 0,
                isTotal: true,
              ),
            ],
            if (details.paymentMethod != null) ...[
              hGap10,
              _buildPaymentMethodRow(context, details.paymentMethod!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context, {
    required String label,
    required num amount,
    bool isTotal = false,
  }) {
    final textColor = isTotal ? AppColors.primary : AppColors.grey.shade600;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
              color: textColor,
            ),
          ),
          Row(
            children: [
              Text(
                amount.toStringAsFixed(2),
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
                  color: textColor,
                ),
              ),
              wGap5,
              SvgPicture.asset(
                Assets.svgsRiyal,
                height: 12.h,
                width: 10.w,
                colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodRow(BuildContext context, String method) {
    final isCash = method.toLowerCase() == 'cash';
    final label = isCash ? context.tr.cash : context.tr.online_payment;
    final icon = isCash ? Icons.payments_outlined : Icons.credit_card_outlined;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.tr.payment_method,
          style: CustomTextStyle.kTextStyleF12.copyWith(
            color: AppColors.grey.shade600,
          ),
        ),
        Row(
          children: [
            Icon(icon, size: 15.r, color: AppColors.grey.shade600),
            wGap5,
            Text(
              label,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required String icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            AppColors.grey.shade400,
            BlendMode.srcIn,
          ),
        ),
        wGap10,
        Flexible(
          child: Row(
            children: [
              Text(
                '$label: ',
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              Expanded(
                child: Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
