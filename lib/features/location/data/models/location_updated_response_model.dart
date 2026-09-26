import 'package:json_annotation/json_annotation.dart';

part 'location_updated_response_model.g.dart';

// The backend returns this as a number on some endpoints (e.g.
// update-location: `"balance": 1100`) and as a string on others
// (e.g. `"balance": "1100.00"`); normalize to String either way since a
// plain `as String?` cast throws when the backend sends a number.
String? _balanceFromJson(dynamic value) => value?.toString();

@JsonSerializable()
class LocationUpdatedResponseModel {
  final bool? success;
  final String? message;
  final UserData? data;

  LocationUpdatedResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory LocationUpdatedResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LocationUpdatedResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationUpdatedResponseModelToJson(this);
}

@JsonSerializable()
class UserData {
  final int? id;
  final String? role;
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final String? avatar;
  final String? email;
  final String? phone;
  final String? address;
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  final String? otp;
  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;
  @JsonKey(name: 'fcm_device_token')
  final String? fcmDeviceToken;
  final int? status;
  @JsonKey(name: 'area_id')
  final int? areaId;
  @JsonKey(fromJson: _balanceFromJson)
  final String? balance;
  final UserLocation? location;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  UserData({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.avatar,
    this.email,
    this.phone,
    this.address,
    this.emailVerifiedAt,
    this.otp,
    this.otpExpiresAt,
    this.fcmDeviceToken,
    this.status,
    this.areaId,
    this.balance,
    this.location,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}

@JsonSerializable()
class UserLocation {
  final double? lat;
  @JsonKey(name: 'long')
  final double? lng;

  UserLocation({
    this.lat,
    this.lng,
  });

  factory UserLocation.fromJson(Map<String, dynamic> json) =>
      _$UserLocationFromJson(json);

  Map<String, dynamic> toJson() => _$UserLocationToJson(this);
}
