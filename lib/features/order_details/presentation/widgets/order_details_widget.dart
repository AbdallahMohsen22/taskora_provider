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

  String _formatDate(String? dateString) {
    if (dateString == null) return '';
    try {
      final date = DateTime.parse(dateString);
      return date.stringFormat(DateFormatType.shortDayMonthYear);
    } catch (e) {
      return dateString;
    }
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
        ],
      ),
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
