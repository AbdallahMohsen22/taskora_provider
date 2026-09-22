import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora_provider/core/config/app_navigator.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/router/route_arguments.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/intent_utils.dart';
import 'package:taskora_provider/features/main/home/data/models/order_model.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/order_dialog.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/generated/assets.dart';
import 'package:toastification/toastification.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({required this.order, super.key});

  final OrdersModel order;

  bool get _isSubscriptionSchedule =>
      order.status == 'pending' && order.type == "subscription_order";

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final status = order.status ?? 'pending';
    final apiStatusLabel = isArabic ? order.statusLabelAr : order.statusLabelEn;
    final statusLabel = (apiStatusLabel?.isNotEmpty ?? false)
        ? apiStatusLabel!
        : getOrderStatusText(context, status);
    final serviceName = isArabic
        ? (order.service?.nameAr ?? order.service?.nameEn)
        : (order.service?.nameEn ?? order.service?.nameAr);
    final totalPrice = order.details?.totalPrice;
    final customerName = order.user?.name?.trim().isNotEmpty == true
        ? order.user!.name!
        : [
            order.user?.firstName,
            order.user?.lastName,
          ].where((e) => e != null && e.isNotEmpty).join(' ');

    final hasAddressText =
        (order.address?.isNotEmpty ?? false) ||
        (order.user?.address?.isNotEmpty ?? false);
    final userLat = order.user?.location?.lat;
    final userLong = order.user?.location?.long;
    final canOpenGps = !hasAddressText && userLat != null && userLong != null;

    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
            child: Row(
              children: [
                Text(
                  '#${order.orderNumber ?? order.id ?? ''}',
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: getOrderStatusColor(status),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    statusLabel,
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (customerName.isNotEmpty)
                  _InfoRow(
                    leading: _buildAvatar(),
                    child: Text(
                      customerName,
                      overflow: TextOverflow.ellipsis,
                      style: CustomTextStyle.kTextStyleF13.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (customerName.isNotEmpty) SizedBox(height: 10.h),
                _InfoRow(
                  icon: Assets.svgsLocation,
                  onTap: canOpenGps
                      ? () => IntentUtils.openMap(userLat, userLong)
                      : null,
                  child: canOpenGps
                      ? Row(
                          children: [
                            Flexible(
                              child: Text(
                                context.tr.view_on_map,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.primary,
                                ),
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.open_in_new_rounded,
                              size: 13.r,
                              color: AppColors.primary,
                            ),
                          ],
                        )
                      : Text(
                          _getLocationText(context),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.grey.shade500,
                          ),
                        ),
                ),
                SizedBox(height: 10.h),
                _InfoRow(
                  icon: Assets.svgsTime,
                  child: Text(
                    _getFormattedDate(),
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: AppColors.grey.shade500,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                _InfoRow(
                  icon: Assets.svgsService,
                  child: Text(
                    serviceName ?? context.tr.unknown,
                    overflow: TextOverflow.ellipsis,
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: AppColors.grey.shade500,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Divider(height: 1.h, color: AppColors.grey.shade200),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Text(
                      context.tr.total_price,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.grey.shade500,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      totalPrice != null
                          ? '$totalPrice ﷼'
                          : context.tr.unknown,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
            child: Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => _onActionPressed(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  disabledBackgroundColor: AppColors.grey.shade300,
                ),
                child: Text(
                  _isSubscriptionSchedule
                      ? context.tr.schedule
                      : context.tr.follow_up_on_the_order,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final avatarUrl = order.user?.avatar;
    if (avatarUrl == null || avatarUrl.isEmpty) {
      return CircleAvatar(
        radius: 12.r,
        backgroundColor: AppColors.grey.shade100,
        child: Icon(Icons.person, size: 14.r, color: AppColors.grey.shade400),
      );
    }
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: '${ApiConstants.imageUrl}$avatarUrl',
        width: 24.r,
        height: 24.r,
        fit: BoxFit.cover,
        placeholder: (context, url) => CircleAvatar(
          radius: 12.r,
          backgroundColor: AppColors.grey.shade100,
        ),
        errorWidget: (context, url, error) => CircleAvatar(
          radius: 12.r,
          backgroundColor: AppColors.grey.shade100,
          child: Icon(
            Icons.person,
            size: 14.r,
            color: AppColors.grey.shade400,
          ),
        ),
      ),
    );
  }

  Future<void> _onActionPressed(BuildContext context) async {
    if (_isSubscriptionSchedule && order.id != null) {
      _showOrderDialog(context);
      return;
    }
    if (order.id == null) return;

    final ordersCubit = context.read<OrdersCubit>();
    await context.pushNamed(
      Routes.orderDetails,
      arguments: OrderDetailsArgs(
        orderId: order.id!,
        user: order.user,
      ),
    );
    // The order's status may have changed on the details screen (accept,
    // postpone, cancel, complete) - refresh the list to reflect it.
    ordersCubit.refreshOrders();
  }

  String _getLocationText(BuildContext context) {
    // First check if address is directly on the order
    if (order.address != null && order.address!.isNotEmpty) {
      return order.address!;
    }

    // Then check if address is in the user object
    if (order.user?.address != null && order.user!.address!.isNotEmpty) {
      return order.user!.address!;
    }

    return context.tr.unknown;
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
    final address = order.address ?? order.user?.address ?? '';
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.child, this.icon, this.leading, this.onTap});

  final String? icon;
  final Widget? leading;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      children: [
        if (leading != null)
          leading!
        else if (icon != null)
          SvgPicture.asset(
            icon!,
            width: 16.w,
            height: 16.w,
            colorFilter: ColorFilter.mode(
              AppColors.grey.shade400,
              BlendMode.srcIn,
            ),
          ),
        SizedBox(width: 10.w),
        Expanded(child: child),
      ],
    );

    if (onTap == null) return row;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: row,
      ),
    );
  }
}
