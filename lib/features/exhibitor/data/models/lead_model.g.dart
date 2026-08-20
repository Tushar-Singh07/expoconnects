// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VisitorInfoImpl _$$VisitorInfoImplFromJson(Map<String, dynamic> json) =>
    _$VisitorInfoImpl(
      name: json['name'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$$VisitorInfoImplToJson(_$VisitorInfoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
    };

_$LeadModelImpl _$$LeadModelImplFromJson(Map<String, dynamic> json) =>
    _$LeadModelImpl(
      id: json['_id'] as String,
      visitor: VisitorInfo.fromJson(json['visitor'] as Map<String, dynamic>),
      capturedAt: DateTime.parse(json['createdAt'] as String),
      status: $enumDecodeNullable(_$LeadStatusEnumMap, json['status']) ??
          LeadStatus.warm,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$LeadModelImplToJson(_$LeadModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'visitor': instance.visitor,
      'createdAt': instance.capturedAt.toIso8601String(),
      'status': _$LeadStatusEnumMap[instance.status]!,
      'notes': instance.notes,
    };

const _$LeadStatusEnumMap = {
  LeadStatus.hot: 'hot',
  LeadStatus.warm: 'warm',
  LeadStatus.cold: 'cold',
};
