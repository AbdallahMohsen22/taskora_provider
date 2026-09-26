import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart' hide Location;
import 'package:location/location.dart';

class LocationService {
  Location location = Location();
  bool _settingsApplied = false;

  Future<void> _applySettingsOnce() async {
    if (_settingsApplied) return;
    _settingsApplied = true;
    try {
      // LocationAccuracy.high/navigation (the package default) hold out for
      // a full GPS fix, which routinely takes well past 10s indoors or with
      // a weak signal - exactly what was timing out here. balanced also
      // uses network/cell positioning, so it resolves in a couple of
      // seconds in those cases at the cost of some precision we don't need
      // just to tag an order/profile location.
      await location.changeSettings(accuracy: LocationAccuracy.balanced);
    } catch (_) {
      // Non-fatal: getLocation() below still works with default settings.
    }
  }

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
      await _applySettingsOnce();
      return await location.getLocation().timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint("LocationService: Failed to get location accurately: $e");
      // Return a dummy location or rethrow formatted error
      throw LocationServiceException();
    }
  }

  Future<String> getReadableLocation() async {
    LocationData? locData;
    try {
      locData = await getLocation().timeout(const Duration(seconds: 20));
    } catch (e) {
      debugPrint("LocationService: Error getting location: $e");
      return "Unknown location";
    }

    if (locData.latitude == null || locData.longitude == null) {
      return "Unknown location";
    }

    try {
      final placeMarks = await placemarkFromCoordinates(
        locData.latitude!,
        locData.longitude!,
      ).timeout(const Duration(seconds: 5));

      if (placeMarks.isNotEmpty) {
        final place = placeMarks.first;
        final rawCity = place.locality?.isNotEmpty == true
            ? place.locality!
            : (place.administrativeArea?.isNotEmpty == true
                ? place.administrativeArea!
                : '');
        
        final city = (rawCity.isNotEmpty && !rawCity.contains('+')) ? rawCity : '';
        final country = (place.country != null && !place.country!.contains('+')) ? place.country! : '';
        
        final parts = [city, country]
            .where((part) => part.isNotEmpty)
            .toList();
        
        if (parts.isNotEmpty) {
          return parts.join(', ');
        }
      }
    } catch (e) {
      debugPrint("LocationService: Geocoding failed, using coordinates fallback: $e");
    }

    return "${locData.latitude!.toStringAsFixed(4)}, ${locData.longitude!.toStringAsFixed(4)}";
  }
}

class LocationServiceException implements Exception {}

class LocationPermissionException implements Exception {}
