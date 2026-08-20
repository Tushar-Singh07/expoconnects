// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanyModelImpl _$$CompanyModelImplFromJson(Map<String, dynamic> json) =>
    _$CompanyModelImpl(
      id: json['_id'] as String,
      name: json['name'] as String,
      stallNumber: json['stallNumber'] as String,
      logoUrl: json['logoUrl'] as String?,
      description: json['description'] as String?,
      contactEmail: json['contactEmail'] as String?,
      website: json['website'] as String?,
      exhibitorAt: (json['exhibitorAt'] as List<dynamic>?)
              ?.map((e) => ExpoModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      products: (json['products'] as List<dynamic>?)
              ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CompanyModelImplToJson(_$CompanyModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'stallNumber': instance.stallNumber,
      'logoUrl': instance.logoUrl,
      'description': instance.description,
      'contactEmail': instance.contactEmail,
      'website': instance.website,
      'exhibitorAt': instance.exhibitorAt,
      'products': instance.products,
    };
