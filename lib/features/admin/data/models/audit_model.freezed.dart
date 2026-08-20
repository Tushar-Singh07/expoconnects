// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuditModel _$AuditModelFromJson(Map<String, dynamic> json) {
  return _AuditModel.fromJson(json);
}

/// @nodoc
mixin _$AuditModel {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuditModelCopyWith<AuditModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditModelCopyWith<$Res> {
  factory $AuditModelCopyWith(
          AuditModel value, $Res Function(AuditModel) then) =
      _$AuditModelCopyWithImpl<$Res, AuditModel>;
  @useResult
  $Res call(
      {String id,
      String type,
      DateTime timestamp,
      String title,
      String description,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$AuditModelCopyWithImpl<$Res, $Val extends AuditModel>
    implements $AuditModelCopyWith<$Res> {
  _$AuditModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? timestamp = null,
    Object? title = null,
    Object? description = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditModelImplCopyWith<$Res>
    implements $AuditModelCopyWith<$Res> {
  factory _$$AuditModelImplCopyWith(
          _$AuditModelImpl value, $Res Function(_$AuditModelImpl) then) =
      __$$AuditModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      DateTime timestamp,
      String title,
      String description,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$AuditModelImplCopyWithImpl<$Res>
    extends _$AuditModelCopyWithImpl<$Res, _$AuditModelImpl>
    implements _$$AuditModelImplCopyWith<$Res> {
  __$$AuditModelImplCopyWithImpl(
      _$AuditModelImpl _value, $Res Function(_$AuditModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? timestamp = null,
    Object? title = null,
    Object? description = null,
    Object? metadata = null,
  }) {
    return _then(_$AuditModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditModelImpl implements _AuditModel {
  const _$AuditModelImpl(
      {required this.id,
      required this.type,
      required this.timestamp,
      required this.title,
      required this.description,
      final Map<String, dynamic> metadata = const {}})
      : _metadata = metadata;

  factory _$AuditModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuditModelImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  final DateTime timestamp;
  @override
  final String title;
  @override
  final String description;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  String toString() {
    return 'AuditModel(id: $id, type: $type, timestamp: $timestamp, title: $title, description: $description, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuditModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, timestamp, title,
      description, const DeepCollectionEquality().hash(_metadata));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditModelImplCopyWith<_$AuditModelImpl> get copyWith =>
      __$$AuditModelImplCopyWithImpl<_$AuditModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditModelImplToJson(
      this,
    );
  }
}

abstract class _AuditModel implements AuditModel {
  const factory _AuditModel(
      {required final String id,
      required final String type,
      required final DateTime timestamp,
      required final String title,
      required final String description,
      final Map<String, dynamic> metadata}) = _$AuditModelImpl;

  factory _AuditModel.fromJson(Map<String, dynamic> json) =
      _$AuditModelImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  DateTime get timestamp;
  @override
  String get title;
  @override
  String get description;
  @override
  Map<String, dynamic> get metadata;
  @override
  @JsonKey(ignore: true)
  _$$AuditModelImplCopyWith<_$AuditModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
