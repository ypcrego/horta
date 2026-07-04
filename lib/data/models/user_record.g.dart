// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserRecord _$UserRecordFromJson(Map<String, dynamic> json) => _UserRecord(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  role: $enumDecode(_$UserRecordRoleEnumMap, json['role']),
  status: $enumDecode(_$UserRecordStatusEnumMap, json['status']),
  joinDate: json['join_date'] as String,
  lastAccess: json['last_access'] as String,
  avatar: json['avatar'] as String,
);

Map<String, dynamic> _$UserRecordToJson(_UserRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'role': _$UserRecordRoleEnumMap[instance.role]!,
      'status': _$UserRecordStatusEnumMap[instance.status]!,
      'join_date': instance.joinDate,
      'last_access': instance.lastAccess,
      'avatar': instance.avatar,
    };

const _$UserRecordRoleEnumMap = {
  UserRecordRole.coordinator: 'coordinator',
  UserRecordRole.volunteer: 'volunteer',
};

const _$UserRecordStatusEnumMap = {
  UserRecordStatus.active: 'active',
  UserRecordStatus.inactive: 'inactive',
  UserRecordStatus.pending: 'pending',
};
