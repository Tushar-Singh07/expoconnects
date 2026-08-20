// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expo_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExpoModel _$ExpoModelFromJson(Map<String, dynamic> json) {
  return _ExpoModel.fromJson(json);
}

/// @nodoc
mixin _$ExpoModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  String get bannerUrl => throw _privateConstructorUsedError;
  List<String> get categories => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  bool get isFree => throw _privateConstructorUsedError;
  List<Map<String, String>> get schedule => throw _privateConstructorUsedError;
  String? get venueFloorPlanUrl => throw _privateConstructorUsedError;
  String? get termsAndConditions => throw _privateConstructorUsedError;
  bool get isFeatured => throw _privateConstructorUsedError;
  int get capacity => throw _privateConstructorUsedError;
  int get totalRegistered => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExpoModelCopyWith<ExpoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExpoModelCopyWith<$Res> {
  factory $ExpoModelCopyWith(ExpoModel value, $Res Function(ExpoModel) then) =
      _$ExpoModelCopyWithImpl<$Res, ExpoModel>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String title,
      String description,
      String location,
      DateTime startDate,
      DateTime endDate,
      String bannerUrl,
      List<String> categories,
      double price,
      bool isFree,
      List<Map<String, String>> schedule,
      String? venueFloorPlanUrl,
      String? termsAndConditions,
      bool isFeatured,
      int capacity,
      int totalRegistered});
}

/// @nodoc
class _$ExpoModelCopyWithImpl<$Res, $Val extends ExpoModel>
    implements $ExpoModelCopyWith<$Res> {
  _$ExpoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? bannerUrl = null,
    Object? categories = null,
    Object? price = null,
    Object? isFree = null,
    Object? schedule = null,
    Object? venueFloorPlanUrl = freezed,
    Object? termsAndConditions = freezed,
    Object? isFeatured = null,
    Object? capacity = null,
    Object? totalRegistered = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bannerUrl: null == bannerUrl
          ? _value.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String,
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      isFree: null == isFree
          ? _value.isFree
          : isFree // ignore: cast_nullable_to_non_nullable
              as bool,
      schedule: null == schedule
          ? _value.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<Map<String, String>>,
      venueFloorPlanUrl: freezed == venueFloorPlanUrl
          ? _value.venueFloorPlanUrl
          : venueFloorPlanUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      termsAndConditions: freezed == termsAndConditions
          ? _value.termsAndConditions
          : termsAndConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      isFeatured: null == isFeatured
          ? _value.isFeatured
          : isFeatured // ignore: cast_nullable_to_non_nullable
              as bool,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      totalRegistered: null == totalRegistered
          ? _value.totalRegistered
          : totalRegistered // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExpoModelImplCopyWith<$Res>
    implements $ExpoModelCopyWith<$Res> {
  factory _$$ExpoModelImplCopyWith(
          _$ExpoModelImpl value, $Res Function(_$ExpoModelImpl) then) =
      __$$ExpoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String title,
      String description,
      String location,
      DateTime startDate,
      DateTime endDate,
      String bannerUrl,
      List<String> categories,
      double price,
      bool isFree,
      List<Map<String, String>> schedule,
      String? venueFloorPlanUrl,
      String? termsAndConditions,
      bool isFeatured,
      int capacity,
      int totalRegistered});
}

/// @nodoc
class __$$ExpoModelImplCopyWithImpl<$Res>
    extends _$ExpoModelCopyWithImpl<$Res, _$ExpoModelImpl>
    implements _$$ExpoModelImplCopyWith<$Res> {
  __$$ExpoModelImplCopyWithImpl(
      _$ExpoModelImpl _value, $Res Function(_$ExpoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? location = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? bannerUrl = null,
    Object? categories = null,
    Object? price = null,
    Object? isFree = null,
    Object? schedule = null,
    Object? venueFloorPlanUrl = freezed,
    Object? termsAndConditions = freezed,
    Object? isFeatured = null,
    Object? capacity = null,
    Object? totalRegistered = null,
  }) {
    return _then(_$ExpoModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bannerUrl: null == bannerUrl
          ? _value.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String,
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      isFree: null == isFree
          ? _value.isFree
          : isFree // ignore: cast_nullable_to_non_nullable
              as bool,
      schedule: null == schedule
          ? _value._schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<Map<String, String>>,
      venueFloorPlanUrl: freezed == venueFloorPlanUrl
          ? _value.venueFloorPlanUrl
          : venueFloorPlanUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      termsAndConditions: freezed == termsAndConditions
          ? _value.termsAndConditions
          : termsAndConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      isFeatured: null == isFeatured
          ? _value.isFeatured
          : isFeatured // ignore: cast_nullable_to_non_nullable
              as bool,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      totalRegistered: null == totalRegistered
          ? _value.totalRegistered
          : totalRegistered // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExpoModelImpl implements _ExpoModel {
  const _$ExpoModelImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.title,
      required this.description,
      required this.location,
      required this.startDate,
      required this.endDate,
      required this.bannerUrl,
      required final List<String> categories,
      this.price = 0,
      this.isFree = true,
      final List<Map<String, String>> schedule = const [],
      this.venueFloorPlanUrl,
      this.termsAndConditions,
      this.isFeatured = false,
      this.capacity = 0,
      this.totalRegistered = 0})
      : _categories = categories,
        _schedule = schedule;

  factory _$ExpoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExpoModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String location;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final String bannerUrl;
  final List<String> _categories;
  @override
  List<String> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey()
  final double price;
  @override
  @JsonKey()
  final bool isFree;
  final List<Map<String, String>> _schedule;
  @override
  @JsonKey()
  List<Map<String, String>> get schedule {
    if (_schedule is EqualUnmodifiableListView) return _schedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedule);
  }

  @override
  final String? venueFloorPlanUrl;
  @override
  final String? termsAndConditions;
  @override
  @JsonKey()
  final bool isFeatured;
  @override
  @JsonKey()
  final int capacity;
  @override
  @JsonKey()
  final int totalRegistered;

  @override
  String toString() {
    return 'ExpoModel(id: $id, title: $title, description: $description, location: $location, startDate: $startDate, endDate: $endDate, bannerUrl: $bannerUrl, categories: $categories, price: $price, isFree: $isFree, schedule: $schedule, venueFloorPlanUrl: $venueFloorPlanUrl, termsAndConditions: $termsAndConditions, isFeatured: $isFeatured, capacity: $capacity, totalRegistered: $totalRegistered)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExpoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.bannerUrl, bannerUrl) ||
                other.bannerUrl == bannerUrl) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.isFree, isFree) || other.isFree == isFree) &&
            const DeepCollectionEquality().equals(other._schedule, _schedule) &&
            (identical(other.venueFloorPlanUrl, venueFloorPlanUrl) ||
                other.venueFloorPlanUrl == venueFloorPlanUrl) &&
            (identical(other.termsAndConditions, termsAndConditions) ||
                other.termsAndConditions == termsAndConditions) &&
            (identical(other.isFeatured, isFeatured) ||
                other.isFeatured == isFeatured) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            (identical(other.totalRegistered, totalRegistered) ||
                other.totalRegistered == totalRegistered));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      location,
      startDate,
      endDate,
      bannerUrl,
      const DeepCollectionEquality().hash(_categories),
      price,
      isFree,
      const DeepCollectionEquality().hash(_schedule),
      venueFloorPlanUrl,
      termsAndConditions,
      isFeatured,
      capacity,
      totalRegistered);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExpoModelImplCopyWith<_$ExpoModelImpl> get copyWith =>
      __$$ExpoModelImplCopyWithImpl<_$ExpoModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExpoModelImplToJson(
      this,
    );
  }
}

abstract class _ExpoModel implements ExpoModel {
  const factory _ExpoModel(
      {@JsonKey(name: '_id') required final String id,
      required final String title,
      required final String description,
      required final String location,
      required final DateTime startDate,
      required final DateTime endDate,
      required final String bannerUrl,
      required final List<String> categories,
      final double price,
      final bool isFree,
      final List<Map<String, String>> schedule,
      final String? venueFloorPlanUrl,
      final String? termsAndConditions,
      final bool isFeatured,
      final int capacity,
      final int totalRegistered}) = _$ExpoModelImpl;

  factory _ExpoModel.fromJson(Map<String, dynamic> json) =
      _$ExpoModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get location;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  String get bannerUrl;
  @override
  List<String> get categories;
  @override
  double get price;
  @override
  bool get isFree;
  @override
  List<Map<String, String>> get schedule;
  @override
  String? get venueFloorPlanUrl;
  @override
  String? get termsAndConditions;
  @override
  bool get isFeatured;
  @override
  int get capacity;
  @override
  int get totalRegistered;
  @override
  @JsonKey(ignore: true)
  _$$ExpoModelImplCopyWith<_$ExpoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
