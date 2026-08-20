// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExpoModelImpl _$$ExpoModelImplFromJson(Map<String, dynamic> json) =>
    _$ExpoModelImpl(
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      bannerUrl: json['bannerUrl'] as String,
      categories: (json['categories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      price: (json['price'] as num?)?.toDouble() ?? 0,
      isFree: json['isFree'] as bool? ?? true,
      schedule: (json['schedule'] as List<dynamic>?)
              ?.map((e) => Map<String, String>.from(e as Map))
              .toList() ??
          const [],
      venueFloorPlanUrl: json['venueFloorPlanUrl'] as String?,
      termsAndConditions: json['termsAndConditions'] as String?,
      isFeatured: json['isFeatured'] as bool? ?? false,
      capacity: (json['capacity'] as num?)?.toInt() ?? 0,
      totalRegistered: (json['totalRegistered'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ExpoModelImplToJson(_$ExpoModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'bannerUrl': instance.bannerUrl,
      'categories': instance.categories,
      'price': instance.price,
      'isFree': instance.isFree,
      'schedule': instance.schedule,
      'venueFloorPlanUrl': instance.venueFloorPlanUrl,
      'termsAndConditions': instance.termsAndConditions,
      'isFeatured': instance.isFeatured,
      'capacity': instance.capacity,
      'totalRegistered': instance.totalRegistered,
    };
