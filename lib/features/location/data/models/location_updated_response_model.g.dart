// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_updated_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationUpdatedResponseModel _$LocationUpdatedResponseModelFromJson(
        Map<String, dynamic> json) =>
    LocationUpdatedResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UserData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LocationUpdatedResponseModelToJson(
        LocationUpdatedResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      id: (json['id'] as num?)?.toInt(),
      role: json['role'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatar: json['avatar'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      otp: json['otp'] as String?,
      otpExpiresAt: json['otp_expires_at'] as String?,
      fcmDeviceToken: json['fcm_device_token'] as String?,
      status: (json['status'] as num?)?.toInt(),
      areaId: (json['area_id'] as num?)?.toInt(),
      balance: json['balance'] as String?,
      location: json['location'] == null
          ? null
          : UserLocation.fromJson(json['location'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'email_verified_at': instance.emailVerifiedAt,
      'otp': instance.otp,
      'otp_expires_at': instance.otpExpiresAt,
      'fcm_device_token': instance.fcmDeviceToken,
      'status': instance.status,
      'area_id': instance.areaId,
      'balance': instance.balance,
      'location': instance.location,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

UserLocation _$UserLocationFromJson(Map<String, dynamic> json) => UserLocation(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['long'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$UserLocationToJson(UserLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.lng,
    };
