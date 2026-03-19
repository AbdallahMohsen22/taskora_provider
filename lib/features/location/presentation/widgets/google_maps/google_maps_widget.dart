import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taskora_provider/features/location/presentation/cubits/google_maps/google_maps_cubit.dart';
import 'package:taskora_provider/features/location/presentation/cubits/google_maps/google_maps_state.dart';
import 'package:taskora_provider/features/location/presentation/widgets/google_maps/google_maps_content.dart';

class GoogleMapsWidget extends StatelessWidget {
  const GoogleMapsWidget({
    this.onLocationSelected,
    this.initialLocation,
    this.showConfirmButton = true,
    super.key,
  });

  final ValueChanged<LatLng>? onLocationSelected;
  final LatLng? initialLocation;
  final bool showConfirmButton;

  @override
  Widget build(BuildContext context) {
    GoogleMapsCubit? existingCubit;
    try {
      existingCubit = BlocProvider.of<GoogleMapsCubit>(context);
    } catch (_) {}

    final content = BlocListener<GoogleMapsCubit, GoogleMapsState>(
      listenWhen: (previous, current) =>
          previous.selectedLocation != current.selectedLocation &&
          !showConfirmButton,
      listener: (context, state) {
        if (state.selectedLocation != null) {
          onLocationSelected?.call(state.selectedLocation!);
        }
      },
      child: GoogleMapsContent(
        onLocationSelected: onLocationSelected,
        showConfirmButton: showConfirmButton,
      ),
    );

    if (existingCubit != null) {
      return content;
    }

    return BlocProvider(
      create: (context) => GoogleMapsCubit(initialLocation: initialLocation),
      child: content,
    );
  }
}
