// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lead_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VisitorInfo _$VisitorInfoFromJson(Map<String, dynamic> json) {
  return _VisitorInfo.fromJson(json);
}

/// @nodoc
mixin _$VisitorInfo {
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VisitorInfoCopyWith<VisitorInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VisitorInfoCopyWith<$Res> {
  factory $VisitorInfoCopyWith(
          VisitorInfo value, $Res Function(VisitorInfo) then) =
      _$VisitorInfoCopyWithImpl<$Res, VisitorInfo>;
  @useResult
  $Res call({String name, String email});
}

/// @nodoc
class _$VisitorInfoCopyWithImpl<$Res, $Val extends VisitorInfo>
    implements $VisitorInfoCopyWith<$Res> {
  _$VisitorInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VisitorInfoImplCopyWith<$Res>
    implements $VisitorInfoCopyWith<$Res> {
  factory _$$VisitorInfoImplCopyWith(
          _$VisitorInfoImpl value, $Res Function(_$VisitorInfoImpl) then) =
      __$$VisitorInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String email});
}

/// @nodoc
class __$$VisitorInfoImplCopyWithImpl<$Res>
    extends _$VisitorInfoCopyWithImpl<$Res, _$VisitorInfoImpl>
    implements _$$VisitorInfoImplCopyWith<$Res> {
  __$$VisitorInfoImplCopyWithImpl(
      _$VisitorInfoImpl _value, $Res Function(_$VisitorInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
  }) {
    return _then(_$VisitorInfoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VisitorInfoImpl implements _VisitorInfo {
  const _$VisitorInfoImpl({required this.name, required this.email});

  factory _$VisitorInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$VisitorInfoImplFromJson(json);

  @override
  final String name;
  @override
  final String email;

  @override
  String toString() {
    return 'VisitorInfo(name: $name, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VisitorInfoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, email);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VisitorInfoImplCopyWith<_$VisitorInfoImpl> get copyWith =>
      __$$VisitorInfoImplCopyWithImpl<_$VisitorInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VisitorInfoImplToJson(
      this,
    );
  }
}

abstract class _VisitorInfo implements VisitorInfo {
  const factory _VisitorInfo(
      {required final String name,
      required final String email}) = _$VisitorInfoImpl;

  factory _VisitorInfo.fromJson(Map<String, dynamic> json) =
      _$VisitorInfoImpl.fromJson;

  @override
  String get name;
  @override
  String get email;
  @override
  @JsonKey(ignore: true)
  _$$VisitorInfoImplCopyWith<_$VisitorInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LeadModel _$LeadModelFromJson(Map<String, dynamic> json) {
  return _LeadModel.fromJson(json);
}

/// @nodoc
mixin _$LeadModel {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  VisitorInfo get visitor => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime get capturedAt => throw _privateConstructorUsedError;
  LeadStatus get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeadModelCopyWith<LeadModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeadModelCopyWith<$Res> {
  factory $LeadModelCopyWith(LeadModel value, $Res Function(LeadModel) then) =
      _$LeadModelCopyWithImpl<$Res, LeadModel>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      VisitorInfo visitor,
      @JsonKey(name: 'createdAt') DateTime capturedAt,
      LeadStatus status,
      String? notes});

  $VisitorInfoCopyWith<$Res> get visitor;
}

/// @nodoc
class _$LeadModelCopyWithImpl<$Res, $Val extends LeadModel>
    implements $LeadModelCopyWith<$Res> {
  _$LeadModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? visitor = null,
    Object? capturedAt = null,
    Object? status = null,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      visitor: null == visitor
          ? _value.visitor
          : visitor // ignore: cast_nullable_to_non_nullable
              as VisitorInfo,
      capturedAt: null == capturedAt
          ? _value.capturedAt
          : capturedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LeadStatus,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $VisitorInfoCopyWith<$Res> get visitor {
    return $VisitorInfoCopyWith<$Res>(_value.visitor, (value) {
      return _then(_value.copyWith(visitor: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LeadModelImplCopyWith<$Res>
    implements $LeadModelCopyWith<$Res> {
  factory _$$LeadModelImplCopyWith(
          _$LeadModelImpl value, $Res Function(_$LeadModelImpl) then) =
      __$$LeadModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      VisitorInfo visitor,
      @JsonKey(name: 'createdAt') DateTime capturedAt,
      LeadStatus status,
      String? notes});

  @override
  $VisitorInfoCopyWith<$Res> get visitor;
}

/// @nodoc
class __$$LeadModelImplCopyWithImpl<$Res>
    extends _$LeadModelCopyWithImpl<$Res, _$LeadModelImpl>
    implements _$$LeadModelImplCopyWith<$Res> {
  __$$LeadModelImplCopyWithImpl(
      _$LeadModelImpl _value, $Res Function(_$LeadModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? visitor = null,
    Object? capturedAt = null,
    Object? status = null,
    Object? notes = freezed,
  }) {
    return _then(_$LeadModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      visitor: null == visitor
          ? _value.visitor
          : visitor // ignore: cast_nullable_to_non_nullable
              as VisitorInfo,
      capturedAt: null == capturedAt
          ? _value.capturedAt
          : capturedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LeadStatus,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeadModelImpl implements _LeadModel {
  const _$LeadModelImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.visitor,
      @JsonKey(name: 'createdAt') required this.capturedAt,
      this.status = LeadStatus.warm,
      this.notes});

  factory _$LeadModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeadModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final VisitorInfo visitor;
  @override
  @JsonKey(name: 'createdAt')
  final DateTime capturedAt;
  @override
  @JsonKey()
  final LeadStatus status;
  @override
  final String? notes;

  @override
  String toString() {
    return 'LeadModel(id: $id, visitor: $visitor, capturedAt: $capturedAt, status: $status, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeadModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.visitor, visitor) || other.visitor == visitor) &&
            (identical(other.capturedAt, capturedAt) ||
                other.capturedAt == capturedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, visitor, capturedAt, status, notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeadModelImplCopyWith<_$LeadModelImpl> get copyWith =>
      __$$LeadModelImplCopyWithImpl<_$LeadModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeadModelImplToJson(
      this,
    );
  }
}

abstract class _LeadModel implements LeadModel {
  const factory _LeadModel(
      {@JsonKey(name: '_id') required final String id,
      required final VisitorInfo visitor,
      @JsonKey(name: 'createdAt') required final DateTime capturedAt,
      final LeadStatus status,
      final String? notes}) = _$LeadModelImpl;

  factory _LeadModel.fromJson(Map<String, dynamic> json) =
      _$LeadModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  VisitorInfo get visitor;
  @override
  @JsonKey(name: 'createdAt')
  DateTime get capturedAt;
  @override
  LeadStatus get status;
  @override
  String? get notes;
  @override
  @JsonKey(ignore: true)
  _$$LeadModelImplCopyWith<_$LeadModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
