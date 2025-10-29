import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/service/location_service.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/location/data/repositories/location_update_repository.dart';

class LocationUpdateService {
  final LocationService _locationService = di<LocationService>();
  final LocationUpdateRepository _locationUpdateRepository =
      di<LocationUpdateRepository>();

  /// Updates the user's location on the server
  /// Returns true if successful, false otherwise
  Future<bool> updateUserLocation() async {
    try {
      // Get current location
      final locationData = await _locationService.getLocation();

      if (locationData.latitude == null || locationData.longitude == null) {
        return false;
      }

      // Update location on server
      final response = await _locationUpdateRepository.updateLocation(
        latitude: locationData.latitude!,
        longitude: locationData.longitude!,
      );

      return response.success ?? false;
    } catch (e) {
      // Log error but don't throw to avoid breaking the app flow
      logE('Failed to update location: $e');
      return false;
    }
  }

  /// Updates location with specific coordinates
  Future<bool> updateLocationWithCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await _locationUpdateRepository.updateLocation(
        latitude: latitude,
        longitude: longitude,
      );

      return response.success ?? false;
    } catch (e) {
      logE('Failed to update location with coordinates: $e');
      return false;
    }
  }
}
