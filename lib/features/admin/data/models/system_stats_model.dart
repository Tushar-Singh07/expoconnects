import 'package:freezed_annotation/freezed_annotation.dart';

part 'system_stats_model.freezed.dart';
part 'system_stats_model.g.dart';

@freezed
class SystemStatsModel with _$SystemStatsModel {
  const factory SystemStatsModel({
    required int totalExpos,
    required int totalExhibitors,
    required int totalVisitors,
    required int totalLeads,
    @Default([]) List<double> registrationTrend,
  }) = _SystemStatsModel;

  factory SystemStatsModel.fromJson(Map<String, dynamic> json) => _$SystemStatsModelFromJson(json);
}
