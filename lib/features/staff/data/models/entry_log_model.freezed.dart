// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EntryLogModel _$EntryLogModelFromJson(Map<String, dynamic> json) {
  return _EntryLogModel.fromJson(json);
}

/// @nodoc
mixin _$EntryLogModel {
  String get id => throw _privateConstructorUsedError;
  String get visitorName => throw _privateConstructorUsedError;
  String get expoTitle => throw _privateConstructorUsedError;
  DateTime get entryTime => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  String? get visitorPhoto => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EntryLogModelCopyWith<EntryLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EntryLogModelCopyWith<$Res> {
  factory $EntryLogModelCopyWith(
          EntryLogModel value, $Res Function(EntryLogModel) then) =
      _$EntryLogModelCopyWithImpl<$Res, EntryLogModel>;
  @useResult
  $Res call(
      {String id,
      String visitorName,
      String expoTitle,
      DateTime entryTime,
      bool isVerified,
      String? visitorPhoto});
}

/// @nodoc
class _$EntryLogModelCopyWithImpl<$Res, $Val extends EntryLogModel>
    implements $EntryLogModelCopyWith<$Res> {
  _$EntryLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? visitorName = null,
    Object? expoTitle = null,
    Object? entryTime = null,
    Object? isVerified = null,
    Object? visitorPhoto = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      visitorName: null == visitorName
          ? _value.visitorName
          : visitorName // ignore: cast_nullable_to_non_nullable
              as String,
      expoTitle: null == expoTitle
          ? _value.expoTitle
          : expoTitle // ignore: cast_nullable_to_non_nullable
              as String,
      entryTime: null == entryTime
          ? _value.entryTime
          : entryTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      visitorPhoto: freezed == visitorPhoto
          ? _value.visitorPhoto
          : visitorPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EntryLogModelImplCopyWith<$Res>
    implements $EntryLogModelCopyWith<$Res> {
  factory _$$EntryLogModelImplCopyWith(
          _$EntryLogModelImpl value, $Res Function(_$EntryLogModelImpl) then) =
      __$$EntryLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String visitorName,
      String expoTitle,
      DateTime entryTime,
      bool isVerified,
      String? visitorPhoto});
}

/// @nodoc
class __$$EntryLogModelImplCopyWithImpl<$Res>
    extends _$EntryLogModelCopyWithImpl<$Res, _$EntryLogModelImpl>
    implements _$$EntryLogModelImplCopyWith<$Res> {
  __$$EntryLogModelImplCopyWithImpl(
      _$EntryLogModelImpl _value, $Res Function(_$EntryLogModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? visitorName = null,
    Object? expoTitle = null,
    Object? entryTime = null,
    Object? isVerified = null,
    Object? visitorPhoto = freezed,
  }) {
    return _then(_$EntryLogModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      visitorName: null == visitorName
          ? _value.visitorName
          : visitorName // ignore: cast_nullable_to_non_nullable
              as String,
      expoTitle: null == expoTitle
          ? _value.expoTitle
          : expoTitle // ignore: cast_nullable_to_non_nullable
              as String,
      entryTime: null == entryTime
          ? _value.entryTime
          : entryTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      visitorPhoto: freezed == visitorPhoto
          ? _value.visitorPhoto
          : visitorPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EntryLogModelImpl implements _EntryLogModel {
  const _$EntryLogModelImpl(
      {required this.id,
      required this.visitorName,
      required this.expoTitle,
      required this.entryTime,
      this.isVerified = true,
      this.visitorPhoto});

  factory _$EntryLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EntryLogModelImplFromJson(json);

  @override
  final String id;
  @override
  final String visitorName;
  @override
  final String expoTitle;
  @override
  final DateTime entryTime;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  final String? visitorPhoto;

  @override
  String toString() {
    return 'EntryLogModel(id: $id, visitorName: $visitorName, expoTitle: $expoTitle, entryTime: $entryTime, isVerified: $isVerified, visitorPhoto: $visitorPhoto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EntryLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.visitorName, visitorName) ||
                other.visitorName == visitorName) &&
            (identical(other.expoTitle, expoTitle) ||
                other.expoTitle == expoTitle) &&
            (identical(other.entryTime, entryTime) ||
                other.entryTime == entryTime) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.visitorPhoto, visitorPhoto) ||
                other.visitorPhoto == visitorPhoto));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, visitorName, expoTitle,
      entryTime, isVerified, visitorPhoto);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EntryLogModelImplCopyWith<_$EntryLogModelImpl> get copyWith =>
      __$$EntryLogModelImplCopyWithImpl<_$EntryLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EntryLogModelImplToJson(
      this,
    );
  }
}

abstract class _EntryLogModel implements EntryLogModel {
  const factory _EntryLogModel(
      {required final String id,
      required final String visitorName,
      required final String expoTitle,
      required final DateTime entryTime,
      final bool isVerified,
      final String? visitorPhoto}) = _$EntryLogModelImpl;

  factory _EntryLogModel.fromJson(Map<String, dynamic> json) =
      _$EntryLogModelImpl.fromJson;

  @override
  String get id;
  @override
  String get visitorName;
  @override
  String get expoTitle;
  @override
  DateTime get entryTime;
  @override
  bool get isVerified;
  @override
  String? get visitorPhoto;
  @override
  @JsonKey(ignore: true)
  _$$EntryLogModelImplCopyWith<_$EntryLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
