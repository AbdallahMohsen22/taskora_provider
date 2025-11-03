import 'package:json_annotation/json_annotation.dart';

part 'update_profile_response_model.g.dart';

@JsonSerializable()
class UpdateProfileResponseModel {
  final bool? success;
  final String? message;
  final UserData? data;

  UpdateProfileResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileResponseModelToJson(this);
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
  final String? balance;
  final Location? location;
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
class Location {
  final double? lat;
  final double? long;

  Location({
    this.lat,
    this.long,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}