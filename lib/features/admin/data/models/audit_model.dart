import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_model.freezed.dart';
part 'audit_model.g.dart';

@freezed
class AuditModel with _$AuditModel {
  const factory AuditModel({
    required String id,
    required String type,
    required DateTime timestamp,
    required String title,
    required String description,
    @Default({}) Map<String, dynamic> metadata,
  }) = _AuditModel;

  factory AuditModel.fromJson(Map<String, dynamic> json) => _$AuditModelFromJson(json);
}
