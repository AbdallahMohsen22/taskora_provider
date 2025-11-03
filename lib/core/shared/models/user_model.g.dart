// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 1;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as int?,
      role: fields[1] as String?,
      firstName: fields[2] as String?,
      lastName: fields[3] as String?,
      avatar: fields[4] as String?,
      email: fields[5] as String?,
      phone: fields[6] as String?,
      whatsappNumber: fields[7] as String?,
      address: fields[8] as String?,
      otpExpiresAt: fields[9] as String?,
      isActive: fields[10] as String?,
      bio: fields[11] as String?,
      createdAt: fields[12] as String?,
      updatedAt: fields[13] as String?,
      fcmDeviceToken: fields[14] as String?,
      status: fields[15] as int?,
      areaId: fields[16] as int?,
      balance: fields[17] as String?,
      location: fields[18] != null
          ? Map<String, dynamic>.from(fields[18] as Map)
          : null,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.role)
      ..writeByte(2)
      ..write(obj.firstName)
      ..writeByte(3)
      ..write(obj.lastName)
      ..writeByte(4)
      ..write(obj.avatar)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.phone)
      ..writeByte(7)
      ..write(obj.whatsappNumber)
      ..writeByte(8)
      ..write(obj.address)
      ..writeByte(9)
      ..write(obj.otpExpiresAt)
      ..writeByte(10)
      ..write(obj.isActive)
      ..writeByte(11)
      ..write(obj.bio)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.updatedAt)
      ..writeByte(14)
      ..write(obj.fcmDeviceToken)
      ..writeByte(15)
      ..write(obj.status)
      ..writeByte(16)
      ..write(obj.areaId)
      ..writeByte(17)
      ..write(obj.balance)
      ..writeByte(18)
      ..write(obj.location);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
