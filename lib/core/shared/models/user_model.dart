import 'package:hive/hive.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_response_model.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
class UserModel {
  const UserModel({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.avatar,
    this.email,
    this.phone,
    this.whatsappNumber,
    this.address,
    this.otpExpiresAt,
    this.isActive,
    this.bio,
    this.createdAt,
    this.updatedAt,
    this.fcmDeviceToken,
    this.status,
    this.areaId,
    this.balance,
    this.location,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? locationMap;
    if (json['location'] != null) {
      if (json['location'] is Map<String, dynamic>) {
        final locationData = json['location'] as Map<String, dynamic>;
        locationMap = {
          'lat': locationData['lat'] != null
              ? (locationData['lat'] is num
                    ? (locationData['lat'] as num).toDouble()
                    : double.tryParse(locationData['lat'].toString()))
              : null,
          'long': locationData['long'] != null
              ? (locationData['long'] is num
                    ? (locationData['long'] as num).toDouble()
                    : double.tryParse(locationData['long'].toString()))
              : null,
        };
      }
    }

    return UserModel(
      id: json['id'],
      role: json['role'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      avatar: json['avatar'],
      email: json['email'],
      phone: json['phone'],
      whatsappNumber: json['whatsapp_number'],
      address: json['address'],
      otpExpiresAt: json['otp_expires_at'],
      isActive: json['is_active'],
      bio: json['bio'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      fcmDeviceToken: json['fcm_device_token'],
      status: json['status'],
      areaId: json['area_id'],
      // The backend returns this as a number on some endpoints (e.g.
      // update-location: `"balance": 1100`) and as a string on others
      // (e.g. `"balance": "1100.00"`); normalize to String either way
      // since assigning a raw int here throws at runtime.
      balance: json['balance']?.toString(),
      location: locationMap,
    );
  }

  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String? role;
  @HiveField(2)
  final String? firstName;
  @HiveField(3)
  final String? lastName;
  @HiveField(4)
  final String? avatar;
  @HiveField(5)
  final String? email;
  @HiveField(6)
  final String? phone;
  @HiveField(7)
  final String? whatsappNumber;
  @HiveField(8)
  final String? address;
  @HiveField(9)
  final String? otpExpiresAt;
  @HiveField(10)
  final String? isActive;
  @HiveField(11)
  final String? bio;
  @HiveField(12)
  final String? createdAt;
  @HiveField(13)
  final String? updatedAt;
  @HiveField(14)
  final String? fcmDeviceToken;
  @HiveField(15)
  final int? status;
  @HiveField(16)
  final int? areaId;
  @HiveField(17)
  final String? balance;
  @HiveField(18)
  final Map<String, dynamic>? location;

  /// Get location as UserLocation object (convenience method)
  UserLocation? get locationAsObject {
    if (location == null) return null;
    return UserLocation(
      lat: location!['lat'] != null
          ? (location!['lat'] is num
                ? (location!['lat'] as num).toDouble()
                : double.tryParse(location!['lat'].toString()))
          : null,
      lng: location!['long'] != null
          ? (location!['long'] is num
                ? (location!['long'] as num).toDouble()
                : double.tryParse(location!['long'].toString()))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'first_name': firstName,
      'last_name': lastName,
      'avatar': avatar,
      'email': email,
      'phone': phone,
      'whatsapp_number': whatsappNumber,
      'address': address,
      'otp_expires_at': otpExpiresAt,
      'is_active': isActive,
      'bio': bio,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'fcm_device_token': fcmDeviceToken,
      'status': status,
      'area_id': areaId,
      'balance': balance,
      'location': location,
    };
  }
}
