import 'package:flutter/material.dart';
import 'package:taskora_provider/core/shared/widgets/app_dialog.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';

class DefaultAlertDialog extends StatelessWidget {
  const DefaultAlertDialog({
    required this.btn1,
    required this.btn2,
    required this.title,
    super.key,
    this.onPressed1,
    this.onPressed2,
  });
  final String title;
  final String btn1;
  final String btn2;
  final VoidCallback? onPressed1;
  final VoidCallback? onPressed2;

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: title,
      icon: Icons.exit_to_app_rounded,
      iconColor: AppColors.error,
      actions: [
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.error,
            side: const BorderSide(color: AppColors.error),
          ),
          onPressed: onPressed1,
          child: Text(btn1),
        ),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.successGreen,
          ),
          onPressed: onPressed2,
          child: Text(btn2, style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
