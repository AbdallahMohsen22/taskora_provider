import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart' hide Location;
import 'package:location/location.dart';

class LocationService {
  Location location = Location();

  Future<void> checkAndRequestLocationService() async {
    var isServiceEnabled = await location.serviceEnabled();
    if (!isServiceEnabled) {
      isServiceEnabled = await location.requestService();
      if (!isServiceEnabled) {
        throw LocationServiceException();
      }
    }
  }

  Future<void> checkAndRequestLocationPermission() async {
    var permissionStatus = await location.hasPermission();
    if (permissionStatus == PermissionStatus.deniedForever) {
      throw LocationPermissionException();
    }
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        throw LocationPermissionException();
      }
    }
  }

  Future<LocationData> getLocation() async {
    try {
      await checkAndRequestLocationService().timeout(const Duration(seconds: 5));
      await checkAndRequestLocationPermission().timeout(const Duration(seconds: 5));
      return await location.getLocation().timeout(const Duration(seconds: 10));
    } catch (e) {
      debugPrint("LocationService: Failed to get location accurately: $e");
      // Return a dummy location or rethrow formatted error
      throw LocationServiceException();
    }
  }

  Future<String> getReadableLocation() async {
    try {
      final locData = await getLocation().timeout(const Duration(seconds: 15));
      if (locData.latitude == null || locData.longitude == null) {
        return "Unknown location";
      }
      final placeMarks = await placemarkFromCoordinates(
        locData.latitude!,
        locData.longitude!,
      ).timeout(const Duration(seconds: 5));

      if (placeMarks.isNotEmpty) {
        final place = placeMarks.first;
        return "${place.name ?? ''}, ${place.locality ?? ''}, ${place.country ?? ''}";
      }
    } catch (e) {
      debugPrint("LocationService: Error getting readable location: $e");
    }
    return "Unknown location";
  }
}

class LocationServiceException implements Exception {}

class LocationPermissionException implements Exception {}
