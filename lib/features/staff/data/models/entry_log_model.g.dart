// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EntryLogModelImpl _$$EntryLogModelImplFromJson(Map<String, dynamic> json) =>
    _$EntryLogModelImpl(
      id: json['id'] as String,
      visitorName: json['visitorName'] as String,
      expoTitle: json['expoTitle'] as String,
      entryTime: DateTime.parse(json['entryTime'] as String),
      isVerified: json['isVerified'] as bool? ?? true,
      visitorPhoto: json['visitorPhoto'] as String?,
    );

Map<String, dynamic> _$$EntryLogModelImplToJson(_$EntryLogModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'visitorName': instance.visitorName,
      'expoTitle': instance.expoTitle,
      'entryTime': instance.entryTime.toIso8601String(),
      'isVerified': instance.isVerified,
      'visitorPhoto': instance.visitorPhoto,
    };
