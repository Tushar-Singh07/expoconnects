import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_model.freezed.dart';
part 'log_model.g.dart';

@freezed
class LogModel with _$LogModel {
  const factory LogModel({
    @JsonKey(name: '_id') required String id,
    required String level,
    required String message,
    @JsonKey(name: 'createdAt') required DateTime timestamp,
    dynamic user, // Can be String ID or populated User map
  }) = _LogModel;

  factory LogModel.fromJson(Map<String, dynamic> json) => _$LogModelFromJson(json);
}
