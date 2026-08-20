// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SystemStatsModelImpl _$$SystemStatsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SystemStatsModelImpl(
      totalExpos: (json['totalExpos'] as num).toInt(),
      totalExhibitors: (json['totalExhibitors'] as num).toInt(),
      totalVisitors: (json['totalVisitors'] as num).toInt(),
      totalLeads: (json['totalLeads'] as num).toInt(),
      registrationTrend: (json['registrationTrend'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SystemStatsModelImplToJson(
        _$SystemStatsModelImpl instance) =>
    <String, dynamic>{
      'totalExpos': instance.totalExpos,
      'totalExhibitors': instance.totalExhibitors,
      'totalVisitors': instance.totalVisitors,
      'totalLeads': instance.totalLeads,
      'registrationTrend': instance.registrationTrend,
    };
