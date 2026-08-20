// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['_id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      token: json['token'] as String?,
      profileImage: json['profileImage'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'role': _$UserRoleEnumMap[instance.role]!,
      'token': instance.token,
      'profileImage': instance.profileImage,
    };

const _$UserRoleEnumMap = {
  UserRole.visitor: 'visitor',
  UserRole.exhibitor: 'exhibitor',
  UserRole.staff: 'staff',
  UserRole.admin: 'admin',
};
