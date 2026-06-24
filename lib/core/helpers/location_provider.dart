import 'package:taskora_provider/core/constants/cache_constants.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/helpers/cache_helper.dart';
import 'package:taskora_provider/core/service/location_service.dart';

class LocationProvider {
  static Future<String> getLocation() async {
    final cached = await CacheHelper.getData(CacheConstants.userLocation);

    if (cached != null &&
        cached is String &&
        cached.isNotEmpty &&
        cached != "Unknown location" &&
        cached != "Unknown" &&
        !cached.contains('+')) {
      return cached;
    }

    final locationService = di<LocationService>();
    final location = await locationService.getReadableLocation();

    if (location.isNotEmpty &&
        location != "Unknown location" &&
        location != "Unknown") {
      await CacheHelper.setData(CacheConstants.userLocation, location);
    }
    return location;
  }
}
