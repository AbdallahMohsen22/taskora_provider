import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/home/data/models/order_model.dart';
import 'package:taskora_provider/generated/assets.dart';

class OrderDialog extends StatelessWidget {
  const OrderDialog({
    required this.order,
    required this.onAccept,
    required this.onReject,
    required this.onSchedule,
    super.key,
  });

  final OrderModel order;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onSchedule;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Container(
                width: 50.w,
                height: 50.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.imagesUser),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(
                order.customerName,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            hGap10,
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        order.price.toString(),
                        style: CustomTextStyle.kTextStyleF12,
                      ),
                      wGap5,
                      SvgPicture.asset(Assets.svgsRiyal),
                    ],
                  ),
                  Text(order.time, style: CustomTextStyle.kTextStyleF12),
                  Text(
                    order.distance.toString(),
                    style: CustomTextStyle.kTextStyleF12,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.svgsPhone,
                    colorFilter: const ColorFilter.mode(
                      AppColors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  wGap10,
                  Text(
                    order.phone,
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: AppColors.grey,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              child: Row(
                children: [
                  Text(
                    context.tr.fault_location,
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  wGap10,
                  Flexible(
                    child: Text(
                      order.address,
                      maxLines: 2,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.grey,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            hGap10,
            SizedBox(
              height: 200.h,
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: LatLng(24.7136, 46.6753), // Riyadh
                  zoom: 12,
                ),
                markers: {
                  const Marker(
                    markerId: MarkerId("pickup"),
                    position: LatLng(24.7136, 46.6753),
                  ),
                  const Marker(
                    markerId: MarkerId("drop"),
                    position: LatLng(24.6937, 46.6750),
                  ),
                },
                polylines: {
                  const Polyline(
                    polylineId: PolylineId("route"),
                    points: [
                      LatLng(24.7136, 46.6753),
                      LatLng(24.6937, 46.6750),
                    ],
                    color: AppColors.primaryBlue,
                    width: 4,
                  ),
                },
              ),
            ),
            hGap25,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppColors.primaryBlue,
                        side: const BorderSide(color: Colors.transparent),
                      ),
                      onPressed: onAccept,
                      child: Text(
                        context.tr.approve,
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  wGap8,
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppColors.grey.shade50,
                        side: BorderSide(color: AppColors.grey.shade400),
                      ),
                      onPressed: onSchedule,
                      child: Text(
                        context.tr.schedule,
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                  ),
                  wGap8,
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppColors.white,
                        side: const BorderSide(color: AppColors.error),
                      ),
                      onPressed: onReject,
                      child: Text(
                        context.tr.refuse,
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            hGap20,
          ],
        ),
      ),
    );
  }
}
