import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

class StatusMessageWidget extends StatelessWidget {
  const StatusMessageWidget({
    required this.currentStep,
    super.key,
  });

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = [
      (context.tr.waiting_for_order_confirmation, ''),
      (
        context.tr.order_confirmed,
        context.tr.technician_is_on_the_way,
      ),
      (
        context.tr.the_technician_is_checking_now,
        context.tr.waiting_for_service_pricing,
      ),
      (
        context.tr.price_approved,
        context.tr.contribute_to_the_development_of_our_services,
      ),
    ];

    final step = steps[currentStep];

    final textStyle = CustomTextStyle.kTextStyleF14.copyWith(
      fontWeight: FontWeight.w500,
    );

    return Center(
      child: Column(
        children: <Widget>[
          Text(
            step.$1,
            textAlign: TextAlign.center,
            style: textStyle,
          ),
          hGap15,
          Text(
            step.$2,
            textAlign: TextAlign.center,
            style: textStyle,
          ),
        ],
      ),
    );
  }
}
