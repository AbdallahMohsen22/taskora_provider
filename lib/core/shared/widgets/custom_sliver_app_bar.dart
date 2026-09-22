import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/enums.dart';
import 'package:taskora_provider/core/shared/widgets/custom_search_text_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/wallet_cubit.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/unread_notifications_cubit.dart';
import 'package:taskora_provider/generated/assets.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({
    required Future<String> locationFuture,
    this.currentTab,
    this.searchController,
    this.onSearchChanged,
    super.key,
  }) : _locationFuture = locationFuture;

  final Future<String> _locationFuture;
  final Tabs? currentTab;
  final TextEditingController? searchController;
  final ValueChanged<String>? onSearchChanged;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: showSearchTextField(currentTab ?? Tabs.settings)
          ? 120.h
          : 70.h,
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        children: [
          SvgPicture.asset(Assets.svgsLocation),
          wGap8,
          Expanded(
            child: FutureBuilder<String>(
              future: _locationFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text(
                    context.tr.loading,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  );
                } else if (snapshot.hasError) {
                  return Text(
                    context.tr.error,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  );
                } else {
                  final loc = snapshot.data;
                  if (loc == null ||
                      loc.isEmpty ||
                      loc == "Unknown location" ||
                      loc == "Unknown") {
                    return Text(
                      context.tr.unknown,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    );
                  }
                  return Text(
                    loc,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  );
                }
              },
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(8.r),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(Routes.notifications);
                },
                child: BlocBuilder<UnreadNotificationsCubit, int>(
                  bloc: di<UnreadNotificationsCubit>(),
                  builder: (context, unreadCount) {
                    return Badge(
                      isLabelVisible: unreadCount > 0,
                      label: Text('$unreadCount'),
                      child: const Icon(
                        Icons.notifications_none,
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
              ),
              wGap10,
              Container(
                height: 27.h,
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.grey.withValues(alpha: 0.5),
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svgsWallet,
                      height: 16.h,
                      width: 22.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.grey,
                        BlendMode.srcIn,
                      ),
                    ),
                    wGap8,
                    BlocBuilder<WalletCubit, WalletState>(
                      bloc: di<WalletCubit>(),
                      builder: (context, state) {
                        final balanceText = switch (state) {
                          WalletSuccess(:final balance) => balance,
                          WalletLoading() => '...',
                          _ => '0.00',
                        };
                        return Text(
                          balanceText,
                          style: CustomTextStyle.kTextStyleF10.copyWith(
                            color: AppColors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      },
                    ),
                    wGap8,
                    SvgPicture.asset(
                      Assets.svgsRiyal,
                      height: 16.h,
                      width: 14.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.grey,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
      flexibleSpace: showSearchTextField(currentTab ?? Tabs.settings)
          ? FlexibleSpaceBar(
              background: Padding(
                padding: EdgeInsets.only(top: 60.h),
                child: CustomSearchTextField(
                  controller: searchController,
                  onChanged: onSearchChanged,
                ),
              ),
            )
          : null,
    );
  }
}
