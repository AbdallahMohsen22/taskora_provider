import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/pages/domain/entities/faq_entity.dart';

class FaqItem extends StatefulWidget {
  const FaqItem({required this.faq, super.key});

  final FaqEntity faq;

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final question = isArabic ? widget.faq.questionAr : widget.faq.questionEn;
    final answer = isArabic ? widget.faq.answerAr : widget.faq.answerEn;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                highlightColor: Colors.transparent,
                onPressed: () {
                  setState(() {
                    expanded = !expanded;
                  });
                },
                icon: Container(
                  width: 50.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: AppColors.grey.shade100,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    expanded ? Icons.remove : Icons.add,
                    size: 25.sp,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
              wGap5,
              Expanded(
                child: Text(
                  question ?? '',
                  style: CustomTextStyle.kTextStyleF16.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          if (expanded)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 50.w + 5.w),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 8.h, left: 4.w),
                    child: Text(
                      answer ?? '',
                      textAlign: TextAlign.justify,
                      style: CustomTextStyle.kTextStyleF12,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
