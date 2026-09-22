import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';

/// Shared dialog shell used across the app: a rounded card with an optional
/// icon badge, a title, optional message/custom content, and a row of
/// full-width actions. Use [AppDialog.confirm] for a plain confirm/cancel
/// prompt, or build one directly (as OrderActionButtons does) when a dialog
/// needs its own form content.
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.title,
    required this.actions,
    this.message,
    this.icon,
    this.iconColor,
    this.content,
    super.key,
  });

  final String title;
  final String? message;
  final IconData? icon;
  final Color? iconColor;
  final Widget? content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.primary;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 28.r),
              ),
              hGap15,
            ],
            Text(
              title,
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (message != null) ...[
              hGap8,
              Text(
                message!,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF13.copyWith(
                  color: AppColors.grey.shade600,
                ),
              ),
            ],
            if (content != null) ...[
              hGap15,
              content!,
            ],
            hGap20,
            Row(
              children: [
                for (var i = 0; i < actions.length; i++) ...[
                  if (i > 0) wGap10,
                  Expanded(child: actions[i]),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// A plain confirm/cancel prompt. Returns `true` if confirmed, `false` if
  /// cancelled, `null` if dismissed without a choice.
  static Future<bool?> confirm({
    required BuildContext context,
    required String title,
    required String confirmLabel,
    String? message,
    String? cancelLabel,
    IconData icon = Icons.help_outline_rounded,
    Color? iconColor,
    bool isDestructive = false,
  }) {
    final color =
        iconColor ?? (isDestructive ? AppColors.error : AppColors.primary);

    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AppDialog(
        title: title,
        message: message,
        icon: icon,
        iconColor: color,
        actions: [
          OutlinedButton(
            onPressed: () => dialogContext.pop(false),
            child: Text(cancelLabel ?? dialogContext.tr.common_cancel),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(backgroundColor: color),
            onPressed: () => dialogContext.pop(true),
            child: Text(
              confirmLabel,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
