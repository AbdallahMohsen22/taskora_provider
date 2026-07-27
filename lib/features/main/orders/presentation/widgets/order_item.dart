import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/config/app_navigator.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/router/route_arguments.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/home/data/models/order_model.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/order_dialog.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/generated/assets.dart';
import 'package:toastification/toastification.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({required this.order, super.key});

  final OrdersModel order;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.04),
            blurRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                context.tr.request_number,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                width: 4.w,
              ),
              Text(
                '#${order.orderNumber ?? order.id ?? ''}',
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: getOrderStatusColor(order.status ?? 'pending'),
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: Text(
                  getOrderStatusText(context, order.status ?? 'pending'),
                  style: CustomTextStyle.kTextStyleF10.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 18.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsLocation,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Flexible(
                child: Text(
                  _getLocationText(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey.shade400,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsTime,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Text(
                context.tr.date,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                _getFormattedDate(),
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsService,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Text(
                context.tr.services,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                "01 ${context.tr.service}",
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          Divider(
            height: 20.h,
            thickness: 1.h,
            color: AppColors.grey.shade300,
          ),
          Row(
            children: [
              Text(
                context.tr.total_price,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                context.tr.unknown,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton(
              onPressed: () {
                if (order.status == 'pending' &&
                    order.type == "subscription_order" &&
                    order.id != null) {
                  _showOrderDialog(context);
                } else if (order.id != null) {
                  context.pushNamed(
                    Routes.orderDetails,
                    arguments: OrderDetailsArgs(
                      orderId: order.id!,
                      user: order.user,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                disabledBackgroundColor: AppColors.grey.shade300,
              ),
              child: Text(
                order.status == 'pending' && order.type == "subscription_order"
                    ? context.tr.schedule
                    : context.tr.follow_up_on_the_order,
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLocationText() {
    // First check if address is directly on the order
    if (order.address != null && order.address!.isNotEmpty) {
      return order.address!;
    }

    // Then check if address is in the user object
    if (order.user?.address != null && order.user!.address!.isNotEmpty) {
      return order.user!.address!;
    }

    // Fallback: return empty string or a placeholder
    return '';
  }

  String _getFormattedDate() {
    if (order.startDate != null) {
      try {
        final date = DateTime.parse(order.startDate!);
        return date.stringFormat(DateFormatType.shortDayMonthYear);
      } catch (e) {
        return order.startDate ?? '';
      }
    }
    if (order.createdAt != null) {
      try {
        final date = DateTime.parse(order.createdAt!);
        return date.stringFormat(DateFormatType.shortDayMonthYear);
      } catch (e) {
        return order.createdAt ?? '';
      }
    }
    return '';
  }

  OrderModel _convertToOrderModel() {
    final customerName = order.user != null
        ? '${order.user!.firstName ?? ''} ${order.user!.lastName ?? ''}'.trim()
        : 'Customer';
    final phone = order.user?.phone ?? '';
    final address = _getLocationText();
    final distance = 0.0; // Distance not available in OrdersModel
    final price = 0.0; // Price not directly available
    final time = order.startDate != null
        ? _formatTimeFromDate(order.startDate!)
        : 'N/A';

    return OrderModel(
      customerName: customerName.isEmpty ? 'Customer' : customerName,
      phone: phone,
      address: address,
      distance: distance,
      price: price,
      time: time,
    );
  }

  String _formatTimeFromDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return date.stringFormat(DateFormatType.timeOnly);
    } catch (e) {
      return 'N/A';
    }
  }

  void _showOrderDialog(BuildContext context) {
    final orderModel = _convertToOrderModel();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return OrderDialog(
          order: orderModel,
          onAccept: () {
            dialogContext.pop(null);
          },
          onReject: () {
            dialogContext.pop(null);
          },
          onSchedule: () async {
            dialogContext.pop(null); // Close the order dialog first

            // Wait a bit for the dialog to fully close
            await Future.delayed(const Duration(milliseconds: 100));

            // Use the main context for pickers and cubit access
            if (!context.mounted) return;

            final dateController = TextEditingController();
            final timeController = TextEditingController();

            try {
              // Show date picker
              final pickedDate = await pickDate(
                selectedDate: DateTime.now(),
                context: context,
                dateController: dateController,
              );

              if (pickedDate == null || !context.mounted) {
                dateController.dispose();
                timeController.dispose();
                return;
              }

              // Show time picker
              final pickedTime = await pickTime(
                selectedTime: TimeOfDay.now(),
                context: context,
                timeController: timeController,
              );

              if (pickedTime == null || !context.mounted) {
                dateController.dispose();
                timeController.dispose();
                return;
              }

              // Format date as YYYY-MM-DD
              final date = pickedDate;
              final formattedDate =
                  '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

              // Format time as HH:mm (24-hour format)
              final time = pickedTime;
              final formattedTime =
                  '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

              // Schedule the order
              final cubit = context.read<OrdersCubit>();
              final success = await cubit.scheduleOrder(
                orderId: order.id!,
                startDate: formattedDate,
                startTime: formattedTime,
              );

              dateController.dispose();
              timeController.dispose();

              // Wait a bit to ensure all dialogs are closed
              await Future.delayed(const Duration(milliseconds: 300));

              // Get the root navigator context for toastification
              final navigatorContext = AppNavigator.navigatorKey.currentContext;

              if (navigatorContext == null || !navigatorContext.mounted) {
                // Fallback: use the original context if navigator context is not available
                if (context.mounted) {
                  final message =
                      cubit.lastScheduleMessage ??
                      (success
                          ? 'Orders have been scheduled successfully.'
                          : 'Failed to schedule order, please try again later.');

                  context.defaultSnackBar(
                    title: success ? context.tr.success : context.tr.error,
                    description: message,
                    type: success
                        ? ToastificationType.success
                        : ToastificationType.error,
                  );
                }
                return;
              }

              // Show snackbar with response message using navigator context
              final message =
                  cubit.lastScheduleMessage ??
                  (success
                      ? 'Orders have been scheduled successfully.'
                      : 'Failed to schedule order, please try again later.');

              navigatorContext.defaultSnackBar(
                title: success
                    ? navigatorContext.tr.success
                    : navigatorContext.tr.error,
                description: message,
                type: success
                    ? ToastificationType.success
                    : ToastificationType.error,
              );
            } catch (e) {
              dateController.dispose();
              timeController.dispose();

              // Wait a bit to ensure all dialogs are closed
              await Future.delayed(const Duration(milliseconds: 300));

              // Get the root navigator context for toastification
              final navigatorContext = AppNavigator.navigatorKey.currentContext;

              if (navigatorContext == null || !navigatorContext.mounted) {
                // Fallback: use the original context if navigator context is not available
                if (context.mounted) {
                  context.defaultSnackBar(
                    title: context.tr.error,
                    description:
                        'An error occurred while scheduling the order.',
                    type: ToastificationType.error,
                  );
                }
                return;
              }

              navigatorContext.defaultSnackBar(
                title: navigatorContext.tr.error,
                description: 'An error occurred while scheduling the order.',
                type: ToastificationType.error,
              );
            }
          },
        );
      },
    );
  }
}
