// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_updated_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationUpdatedRequestBody _$LocationUpdatedRequestBodyFromJson(
        Map<String, dynamic> json) =>
    LocationUpdatedRequestBody(
      location: json['location'] == null
          ? null
          : LocationData.fromJson(json['location'] as Map<String, dynamic>),
      method: json['_method'] as String? ?? 'PATCH',
    );

Map<String, dynamic> _$LocationUpdatedRequestBodyToJson(
        LocationUpdatedRequestBody instance) =>
    <String, dynamic>{
      'location': instance.location,
      '_method': instance.method,
    };

LocationData _$LocationDataFromJson(Map<String, dynamic> json) => LocationData(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['long'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LocationDataToJson(LocationData instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.lng,
    };
