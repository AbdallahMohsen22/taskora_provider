import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

class StatusMessageWidget extends StatelessWidget {
  const StatusMessageWidget({
    required this.status,
    this.apiStatusLabel,
    super.key,
  });

  /// The raw status key (e.g. "on_the_way"), used to pick the subtext and
  /// as a fallback headline if the backend didn't send a label.
  final String? status;

  /// The backend's own localized label for the current status
  /// (`status_label_ar`/`status_label_en`) - preferred over the local
  /// translation since it always matches exactly what the backend means by
  /// this status, including any future statuses this app doesn't know yet.
  final String? apiStatusLabel;

  String _subtext(BuildContext context) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return context.tr.waiting_for_order_confirmation;
      case 'accepted':
        return context.tr.technician_is_on_the_way;
      case 'on_the_way':
        return context.tr.on_the_way_to_service_location;
      case 'technician_inspected':
        return context.tr.the_technician_is_checking_now;
      case 'price_set':
        return context.tr.waiting_for_service_pricing;
      case 'completed':
      case 'done':
      case 'finished':
        return context.tr.contribute_to_the_development_of_our_services;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final headline = (apiStatusLabel?.isNotEmpty ?? false)
        ? apiStatusLabel!
        : getOrderStatusText(context, status ?? 'pending');
    final subtext = _subtext(context);

    return Center(
      child: Column(
        children: [
          Text(
            headline,
            textAlign: TextAlign.center,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          if (subtext.isNotEmpty) ...[
            hGap8,
            Text(
              subtext,
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF13.copyWith(
                color: AppColors.grey.shade600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
