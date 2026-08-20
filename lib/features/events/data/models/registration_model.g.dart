// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegistrationModelImpl _$$RegistrationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RegistrationModelImpl(
      id: json['_id'] as String,
      expo: ExpoModel.fromJson(json['expo'] as Map<String, dynamic>),
      qrCode: json['qrCode'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$RegistrationModelImplToJson(
        _$RegistrationModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'expo': instance.expo,
      'qrCode': instance.qrCode,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
    };
