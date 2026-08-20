import 'package:freezed_annotation/freezed_annotation.dart';

part 'lead_stats_model.freezed.dart';
part 'lead_stats_model.g.dart';

@freezed
class LeadStatsModel with _$LeadStatsModel {
  const factory LeadStatsModel({
    required Map<String, int> statusDistribution,
    required List<Map<String, dynamic>> growthTrend,
    required int totalLeads,
  }) = _LeadStatsModel;

  factory LeadStatsModel.fromJson(Map<String, dynamic> json) => _$LeadStatsModelFromJson(json);
}
