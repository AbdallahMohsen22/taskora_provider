import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/app_dialog.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart';
import 'package:toastification/toastification.dart';

/// Action buttons for transitioning an order's status, shown based on the
/// order's current status. Statuses not covered here (completed, cancelled,
/// postponed) show no actions.
class OrderActionButtons extends StatefulWidget {
  const OrderActionButtons({
    required this.orderId,
    required this.status,
    super.key,
  });

  final int orderId;
  final String? status;

  @override
  State<OrderActionButtons> createState() => _OrderActionButtonsState();
}

class _OrderActionButtonsState extends State<OrderActionButtons> {
  bool _isSubmitting = false;

  static const _onTheWayStatuses = {
    'on_the_way',
    'technician_inspected',
    'price_set',
    'in_progress',
    'in-progress',
  };

  Future<void> _run(
    Future<bool> Function() action, {
    String? successMessage,
  }) async {
    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);

    final success = await action();

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    context.defaultSnackBar(
      title: success ? context.tr.success : context.tr.error,
      description: success
          ? (successMessage ?? context.tr.order_updated_successfully)
          : context.tr.failed_to_update_order,
      type: success ? ToastificationType.success : ToastificationType.error,
    );
  }

  Future<void> _acceptOrder() async {
    final cubit = context.read<OrderDetailsCubit>();
    await _run(() => cubit.acceptOrder(widget.orderId));
  }

  Future<void> _startOnTheWay() async {
    final cubit = context.read<OrderDetailsCubit>();
    await _run(() => cubit.startOnTheWay(widget.orderId));
  }

  Future<void> _completeOrder() async {
    final cubit = context.read<OrderDetailsCubit>();
    await _run(() => cubit.completeOrder(widget.orderId));
  }

  Future<void> _cancelOrder() async {
    final reason = await _showReasonDialog(
      title: context.tr.cancel_order,
      icon: Icons.cancel_outlined,
      iconColor: AppColors.error,
    );
    if (reason == null || !mounted) return;

    final cubit = context.read<OrderDetailsCubit>();
    await _run(() => cubit.cancelOrder(widget.orderId, reason: reason));
  }

  Future<void> _postponeOrder() async {
    final result = await _showPostponeDialog();
    if (result == null || !mounted) return;

    final cubit = context.read<OrderDetailsCubit>();
    await _run(
      () => cubit.postponeOrder(
        widget.orderId,
        postponedDate: result.$1,
        reason: result.$2,
      ),
      successMessage: context.tr.order_postponed_successfully,
    );
  }

  Future<String?> _showReasonDialog({
    required String title,
    required IconData icon,
    required Color iconColor,
  }) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AppDialog(
          title: title,
          icon: icon,
          iconColor: iconColor,
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLines: 3,
            maxLength: 250,
            decoration: InputDecoration(
              labelText: dialogContext.tr.reason,
              hintText: dialogContext.tr.enter_reason,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
          actions: [
            OutlinedButton(
              onPressed: () => dialogContext.pop(null),
              child: Text(dialogContext.tr.common_cancel),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) {
                final isValid = value.text.trim().isNotEmpty;
                return OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: iconColor,
                  ),
                  onPressed: isValid
                      ? () => Navigator.of(
                          dialogContext,
                        ).pop(value.text.trim())
                      : null,
                  child: Text(
                    dialogContext.tr.common_confirm,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Future<(String, String)?> _showPostponeDialog() {
    final reasonController = TextEditingController();
    DateTime? pickedDate;
    TimeOfDay? pickedTime;

    return showDialog<(String, String)>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            final isValid =
                pickedDate != null &&
                pickedTime != null &&
                reasonController.text.trim().isNotEmpty;

            return AppDialog(
              title: dialogContext.tr.postpone_order,
              icon: Icons.event_busy_outlined,
              iconColor: AppColors.pendingOrange,
              message: dialogContext.tr.select_new_date_and_time,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PickerRow(
                    icon: Icons.calendar_today_outlined,
                    label: dialogContext.tr.start_date,
                    value: pickedDate?.stringFormat(
                      DateFormatType.dayMonthYear,
                    ),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: dialogContext,
                        initialDate: pickedDate ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(DateTime.now().year + 2),
                      );
                      if (date != null) {
                        setDialogState(() => pickedDate = date);
                      }
                    },
                  ),
                  hGap10,
                  _PickerRow(
                    icon: Icons.access_time_rounded,
                    label: dialogContext.tr.start_time,
                    value: pickedTime == null
                        ? null
                        : formatTimeOfDay(pickedTime!),
                    onTap: () async {
                      final time = await showTimePicker(
                        context: dialogContext,
                        initialTime: pickedTime ?? TimeOfDay.now(),
                      );
                      if (time != null) {
                        setDialogState(() => pickedTime = time);
                      }
                    },
                  ),
                  hGap10,
                  TextField(
                    controller: reasonController,
                    maxLines: 3,
                    maxLength: 250,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: InputDecoration(
                      labelText: dialogContext.tr.reason,
                      hintText: dialogContext.tr.enter_reason,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                OutlinedButton(
                  onPressed: () => dialogContext.pop(null),
                  child: Text(dialogContext.tr.common_cancel),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.pendingOrange,
                  ),
                  onPressed: isValid
                      ? () {
                          final combined = DateTime(
                            pickedDate!.year,
                            pickedDate!.month,
                            pickedDate!.day,
                            pickedTime!.hour,
                            pickedTime!.minute,
                          );
                          final formatted =
                              '${combined.year.toString().padLeft(4, '0')}-'
                              '${combined.month.toString().padLeft(2, '0')}-'
                              '${combined.day.toString().padLeft(2, '0')} '
                              '${combined.hour.toString().padLeft(2, '0')}:'
                              '${combined.minute.toString().padLeft(2, '0')}';
                          Navigator.of(dialogContext).pop((
                            formatted,
                            reasonController.text.trim(),
                          ));
                        }
                      : null,
                  child: Text(
                    dialogContext.tr.common_confirm,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.status?.toLowerCase();
    if (status == null) return const SizedBox.shrink();

    final primaryActions = <Widget>[];
    if (status == 'pending') {
      primaryActions.add(
        _buildButton(
          label: context.tr.accept_order,
          color: AppColors.success,
          onPressed: _acceptOrder,
        ),
      );
    } else if (status == 'accepted') {
      primaryActions.add(
        _buildButton(
          label: context.tr.start_heading,
          color: AppColors.primary,
          onPressed: _startOnTheWay,
        ),
      );
    } else if (_onTheWayStatuses.contains(status)) {
      primaryActions.add(
        _buildButton(
          label: context.tr.complete_order,
          color: AppColors.success,
          onPressed: _completeOrder,
        ),
      );
    }

    // 'postponed' can still be re-postponed or cancelled per the backend's
    // own can_postpone/can_cancel flags on that status - don't assume a
    // postponed order is a dead end.
    final canPostpone =
        status == 'pending' || status == 'accepted' || status == 'postponed';
    final canCancel = canPostpone || _onTheWayStatuses.contains(status);

    if (primaryActions.isEmpty && !canCancel) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...primaryActions,
        if (canCancel) ...[
          if (primaryActions.isNotEmpty) hGap10,
          Row(
            children: [
              if (canPostpone)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSubmitting ? null : _postponeOrder,
                    child: Text(context.tr.postpone_order),
                  ),
                ),
              if (canPostpone) wGap10,
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                  ),
                  onPressed: _isSubmitting ? null : _cancelOrder,
                  child: Text(context.tr.cancel_order),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(backgroundColor: color),
      onPressed: _isSubmitting ? null : onPressed,
      child: _isSubmitting
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}

/// A tappable row styled to look like a form field, used for the date/time
/// pickers inside the postpone dialog.
class _PickerRow extends StatelessWidget {
  const _PickerRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade300),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.r, color: AppColors.grey.shade600),
            wGap10,
            Expanded(
              child: Text(
                value ?? label,
                style: CustomTextStyle.kTextStyleF13.copyWith(
                  color: value == null
                      ? AppColors.grey.shade500
                      : AppColors.grey.shade900,
                  fontWeight: value == null ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18.r,
              color: AppColors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
