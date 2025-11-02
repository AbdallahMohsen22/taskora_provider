import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/build_fallback_image.dart';
import 'package:taskora_provider/features/sliders/data/models/sliders_response_model.dart';
import 'package:taskora_provider/features/sliders/presentation/cubits/sliders_cubit.dart';
import 'package:taskora_provider/features/sliders/presentation/cubits/sliders_state.dart';
import 'package:taskora_provider/generated/assets.dart';

class CarouselServiceWidget extends StatefulWidget {
  const CarouselServiceWidget({super.key});

  @override
  State<CarouselServiceWidget> createState() => _CarouselServiceWidgetState();
}

class _CarouselServiceWidgetState extends State<CarouselServiceWidget> {
  int activeIndex = 0;

  // @override
  // void initState() {
  //   super.initState();
  //   // Load sliders when widget initializes
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     context.read<SlidersCubit>().getSliders();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<SlidersCubit>()..getSliders(),
      child: BlocBuilder<SlidersCubit, SlidersState>(
        builder: (context, state) {
          return switch (state) {
            SlidersLoading() => _buildLoadingWidget(),
            SlidersSuccess() => _buildCarousel(state.sliders),
            SlidersError() => _buildErrorWidget(state.message),
            SlidersInitial() => _buildLoadingWidget(),
          };
        },
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      height: 160.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.grey.withValues(alpha: 0.1),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Container(
      height: 160.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.grey.withValues(alpha: 0.1),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: AppColors.grey,
              size: 32.sp,
            ),
            SizedBox(height: 8.h),
            Text(
              'Failed to load sliders',
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarousel(List<SliderData> sliders) {
    if (sliders.isEmpty) {
      return _buildEmptyWidget();
    }

    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: sliders.length,
          options: CarouselOptions(
            height: 160.h,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            enlargeCenterPage:
            true, // optional, makes the center item stand out
            viewportFraction:
            0.85, // 👈 controls the space between items (0.8–0.9 works well)
            onPageChanged: (index, reason) {
              setState(() => activeIndex = index);
            },
          ),
          itemBuilder: (context, index, realIndex) {
            final slider = sliders[index];
            final imageUrl = "${ApiConstants.imageUrl}${slider.sliderImage}";

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  height: 160.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorWidget: (context, error, stackTrace) {
                    return const BuildFallbackImage();
                  },
                  progressIndicatorBuilder:
                      (context, child, loadingProgress) {
                    return Container(
                      height: 160.h,
                      color: AppColors.grey.withValues(alpha: 0.1),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },
                )
                    : const BuildFallbackImage(),
              ),
            );
          },
        ),
        SizedBox(height: 12.h),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: sliders.length,
          effect: ExpandingDotsEffect(
            dotHeight: 8.h,
            dotWidth: 16.w,
            activeDotColor: AppColors.primary,
            dotColor: AppColors.grey.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyWidget() {
    return Container(
      height: 160.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.grey.withValues(alpha: 0.1),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_outlined,
              color: AppColors.grey,
              size: 32.sp,
            ),
            SizedBox(height: 8.h),
            Text(
              'No sliders available',
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
