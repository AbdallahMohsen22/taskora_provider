import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taskora_provider/core/constants/cache_constants.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/location/data/models/location_model.dart';
import 'package:taskora_provider/features/location/presentation/cubits/google_maps/google_maps_cubit.dart';
import 'package:taskora_provider/features/location/presentation/cubits/google_maps/google_maps_state.dart';
import 'package:taskora_provider/features/location/presentation/widgets/google_maps/google_maps_widget.dart';
import 'package:toastification/toastification.dart';

class SelectLocationView extends StatefulWidget {
  const SelectLocationView({super.key});

  @override
  State<SelectLocationView> createState() => _SelectLocationViewState();
}

class _SelectLocationViewState extends State<SelectLocationView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoogleMapsCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  locationFuture: LocationProvider.getLocation(),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const GoogleMapsWidget(
                          showConfirmButton: false,
                        ),
                        hGap40,
                        BlocBuilder<GoogleMapsCubit, GoogleMapsState>(
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (state.selectedLocation != null) {
                                    final locationModel = LocationModel(
                                      lat: state.selectedLocation!.latitude,
                                      lng: state.selectedLocation!.longitude,
                                      address: state.address ??
                                          '${state.selectedLocation!.latitude}, ${state.selectedLocation!.longitude}',
                                    );
                                    await CacheHelper.setData(
                                      CacheConstants.selectedLocation,
                                      jsonEncode(locationModel.toJson()),
                                    );
                                    if (context.mounted) {
                                      context.pushReplacementNamed(Routes.navBar);
                                    }
                                  } else {
                                    context.defaultSnackBar(
                                      title: context.tr.error,
                                      description:
                                          context.tr.please_select_a_location_first,
                                      type: ToastificationType.error,
                                    );
                                  }
                                },
                                child: Text(context.tr.common_confirm),
                              ),
                            );
                          },
                        ),
                        hGap20,
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              context.pushNamed(Routes.addNewLocation);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(context.tr.add_new_location),
                                wGap10,
                                Icon(
                                  Icons.add,
                                  size: 30.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                        hGap40,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
