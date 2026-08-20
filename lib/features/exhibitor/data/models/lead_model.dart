import 'package:freezed_annotation/freezed_annotation.dart';

part 'lead_model.freezed.dart';
part 'lead_model.g.dart';

enum LeadStatus { hot, warm, cold }

@freezed
class VisitorInfo with _$VisitorInfo {
  const factory VisitorInfo({
    required String name,
    required String email,
  }) = _VisitorInfo;

  factory VisitorInfo.fromJson(Map<String, dynamic> json) => _$VisitorInfoFromJson(json);
}

@freezed
class LeadModel with _$LeadModel {
  const factory LeadModel({
    @JsonKey(name: '_id') required String id,
    required VisitorInfo visitor,
    @JsonKey(name: 'createdAt') required DateTime capturedAt,
    @Default(LeadStatus.warm) LeadStatus status,
    String? notes,
  }) = _LeadModel;

  factory LeadModel.fromJson(Map<String, dynamic> json) => _$LeadModelFromJson(json);
}
