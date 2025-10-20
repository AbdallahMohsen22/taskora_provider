import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

class ServicePricingSection extends StatelessWidget {
  const ServicePricingSection({super.key});

  @override
  Widget build(BuildContext context) {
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
        CustomFormField(
          hint: context.tr.service_pricing,
          stream: const Stream.empty(),
          onChanged: (value) {},
        ),
        hGap15,
        ElevatedButton(
          onPressed: () {},
          child: Text(context.tr.common_confirm),
        ),
      ],
    );
  }
}
