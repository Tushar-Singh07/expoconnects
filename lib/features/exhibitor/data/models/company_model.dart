import 'package:freezed_annotation/freezed_annotation.dart';
import 'product_model.dart';
import '../../../events/data/models/expo_model.dart';

part 'company_model.freezed.dart';
part 'company_model.g.dart';

@freezed
class CompanyModel with _$CompanyModel {
  const factory CompanyModel({
    @JsonKey(name: '_id') required String id,
    required String name,
    required String stallNumber,
    String? logoUrl,
    String? description,
    String? contactEmail,
    String? website,
    @Default([]) List<ExpoModel> exhibitorAt,
    @Default([]) List<ProductModel> products,
  }) = _CompanyModel;

  factory CompanyModel.fromJson(Map<String, dynamic> json) => _$CompanyModelFromJson(json);
}
