import 'package:freezed_annotation/freezed_annotation.dart';
import 'expo_model.dart';

part 'registration_model.freezed.dart';
part 'registration_model.g.dart';

@freezed
class RegistrationModel with _$RegistrationModel {
  const factory RegistrationModel({
    @JsonKey(name: '_id') required String id,
    required ExpoModel expo,
    required String qrCode,
    required String status,
    required DateTime createdAt,
  }) = _RegistrationModel;

  factory RegistrationModel.fromJson(Map<String, dynamic> json) => _$RegistrationModelFromJson(json);
}
