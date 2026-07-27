import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/intent_utils.dart';

class CustomerInfoContainer extends StatelessWidget {
  const CustomerInfoContainer({
    this.name,
    this.firstName,
    this.lastName,
    this.phone,
    this.avatar,
    this.address,
    this.lat,
    this.long,
    super.key,
  });

  final String? name;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? avatar;
  final String? address;
  final double? lat;
  final double? long;

  String _getFullName() {
    final trimmedName = name?.trim();
    if (trimmedName != null && trimmedName.isNotEmpty) return trimmedName;

    final composed = '${firstName ?? ''} ${lastName ?? ''}'.trim();
    return composed;
  }

  @override
  Widget build(BuildContext context) {
    final fullName = _getFullName();
    final hasPhone = phone != null && phone!.isNotEmpty;
    final hasAddress = address != null && address!.isNotEmpty;
    final hasLocation = lat != null && long != null;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.customer_information,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.grey.shade600,
            ),
          ),
          hGap15,
          Row(
            children: [
              _Avatar(avatar: avatar),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fullName.isNotEmpty
                          ? fullName
                          : context.tr.customer_name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      context.tr.customer_name,
                      style: CustomTextStyle.kTextStyleF11.copyWith(
                        color: AppColors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
              if (hasPhone)
                _CircleIconButton(
                  icon: Icons.call_rounded,
                  onTap: () => IntentUtils.makePhoneCall(phone!),
                ),
            ],
          ),

          if (hasPhone || hasAddress) ...[
            Padding(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              child: Divider(height: 1.h, color: AppColors.grey.shade100),
            ),
            if (hasPhone) ...[
              _InfoTile(
                icon: Icons.phone_rounded,
                label: context.tr.phoneNumber,
                value: phone!,
              ),
              if (hasAddress) SizedBox(height: 12.h),
            ],
            if (hasAddress)
              _InfoTile(
                icon: Icons.location_on_rounded,
                label: context.tr.customer_address,
                value: address!,
              ),
          ],

          if (hasLocation) ...[
            SizedBox(height: 12.h),
            _ViewOnMapTile(
              onTap: () => IntentUtils.openMap(lat!, long!),
            ),
          ],
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.avatar});

  final String? avatar;

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatar != null && avatar!.isNotEmpty;

    return Container(
      width: 56.w,
      height: 56.w,
      padding: EdgeInsets.all(2.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: hasAvatar
            ? CachedNetworkImage(
                imageUrl: '${ApiConstants.imageUrl}$avatar',
                fit: BoxFit.cover,
                placeholder: (context, url) => _placeholder(),
                errorWidget: (context, url, error) => _placeholder(),
              )
            : _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.easternBlueBackground,
      alignment: Alignment.center,
      child: Icon(
        Icons.person_rounded,
        color: AppColors.primary,
        size: 26.sp,
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue10,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  color: AppColors.grey.shade400,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ViewOnMapTile extends StatelessWidget {
  const _ViewOnMapTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryBlue10,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          child: Row(
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.map_rounded,
                  color: AppColors.white,
                  size: 16.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  context.tr.view_on_map,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.sp,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(9.r),
          child: Icon(icon, size: 18.sp, color: AppColors.white),
        ),
      ),
    );
  }
}
