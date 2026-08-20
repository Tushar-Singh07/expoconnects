import 'package:freezed_annotation/freezed_annotation.dart';

part 'expo_model.freezed.dart';
part 'expo_model.g.dart';

@freezed
class ExpoModel with _$ExpoModel {
  const factory ExpoModel({
    @JsonKey(name: '_id') required String id,
    required String title,
    required String description,
    required String location,
    required DateTime startDate,
    required DateTime endDate,
    required String bannerUrl,
    required List<String> categories,
    @Default(0) double price,
    @Default(true) bool isFree,
    @Default([]) List<Map<String, String>> schedule,
    String? venueFloorPlanUrl,
    String? termsAndConditions,
    @Default(false) bool isFeatured,
    @Default(0) int capacity,
    @Default(0) int totalRegistered,
  }) = _ExpoModel;

  factory ExpoModel.fromJson(Map<String, dynamic> json) => _$ExpoModelFromJson(json);
}
