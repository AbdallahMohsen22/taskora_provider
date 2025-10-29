import 'package:json_annotation/json_annotation.dart';

part 'location_updated_request_body.g.dart';

@JsonSerializable()
class LocationUpdatedRequestBody {
  final LocationData? location;
  @JsonKey(name: '_method')
  final String? method;

  LocationUpdatedRequestBody({
    this.location,
    this.method = 'PATCH',
  });

  factory LocationUpdatedRequestBody.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdatedRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$LocationUpdatedRequestBodyToJson(this);
}

@JsonSerializable()
class LocationData {
  final double? lat;
  @JsonKey(name: 'long')
  final double? lng;

  LocationData({
    this.lat,
    this.lng,
  });

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDataToJson(this);
}
