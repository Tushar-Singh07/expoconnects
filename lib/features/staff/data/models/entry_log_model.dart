import 'package:freezed_annotation/freezed_annotation.dart';

part 'entry_log_model.freezed.dart';
part 'entry_log_model.g.dart';

@freezed
class EntryLogModel with _$EntryLogModel {
  const factory EntryLogModel({
    required String id,
    required String visitorName,
    required String expoTitle,
    required DateTime entryTime,
    @Default(true) bool isVerified,
    String? visitorPhoto,
  }) = _EntryLogModel;

  factory EntryLogModel.fromJson(Map<String, dynamic> json) => _$EntryLogModelFromJson(json);
}
