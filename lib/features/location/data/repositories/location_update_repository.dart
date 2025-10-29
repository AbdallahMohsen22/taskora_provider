import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_request_body.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_response_model.dart';

class LocationUpdateRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<LocationUpdatedResponseModel> updateLocation({
    required double latitude,
    required double longitude,
  }) async {
    final requestBody = LocationUpdatedRequestBody(
      location: LocationData(
        lat: latitude,
        lng: longitude,
      ),
    );

    return _apiClient.updateLocation(requestBody);
  }
}
