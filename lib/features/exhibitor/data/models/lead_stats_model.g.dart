// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeadStatsModelImpl _$$LeadStatsModelImplFromJson(Map<String, dynamic> json) =>
    _$LeadStatsModelImpl(
      statusDistribution:
          Map<String, int>.from(json['statusDistribution'] as Map),
      growthTrend: (json['growthTrend'] as List<dynamic>)
          .map((e) => e as Map<String, dynamic>)
          .toList(),
      totalLeads: (json['totalLeads'] as num).toInt(),
    );

Map<String, dynamic> _$$LeadStatsModelImplToJson(
        _$LeadStatsModelImpl instance) =>
    <String, dynamic>{
      'statusDistribution': instance.statusDistribution,
      'growthTrend': instance.growthTrend,
      'totalLeads': instance.totalLeads,
    };
