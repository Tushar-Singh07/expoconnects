// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LogModelImpl _$$LogModelImplFromJson(Map<String, dynamic> json) =>
    _$LogModelImpl(
      id: json['_id'] as String,
      level: json['level'] as String,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['createdAt'] as String),
      user: json['user'],
    );

Map<String, dynamic> _$$LogModelImplToJson(_$LogModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'level': instance.level,
      'message': instance.message,
      'createdAt': instance.timestamp.toIso8601String(),
      'user': instance.user,
    };
