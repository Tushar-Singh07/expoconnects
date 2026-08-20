// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SystemStatsModel _$SystemStatsModelFromJson(Map<String, dynamic> json) {
  return _SystemStatsModel.fromJson(json);
}

/// @nodoc
mixin _$SystemStatsModel {
  int get totalExpos => throw _privateConstructorUsedError;
  int get totalExhibitors => throw _privateConstructorUsedError;
  int get totalVisitors => throw _privateConstructorUsedError;
  int get totalLeads => throw _privateConstructorUsedError;
  List<double> get registrationTrend => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SystemStatsModelCopyWith<SystemStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemStatsModelCopyWith<$Res> {
  factory $SystemStatsModelCopyWith(
          SystemStatsModel value, $Res Function(SystemStatsModel) then) =
      _$SystemStatsModelCopyWithImpl<$Res, SystemStatsModel>;
  @useResult
  $Res call(
      {int totalExpos,
      int totalExhibitors,
      int totalVisitors,
      int totalLeads,
      List<double> registrationTrend});
}

/// @nodoc
class _$SystemStatsModelCopyWithImpl<$Res, $Val extends SystemStatsModel>
    implements $SystemStatsModelCopyWith<$Res> {
  _$SystemStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalExpos = null,
    Object? totalExhibitors = null,
    Object? totalVisitors = null,
    Object? totalLeads = null,
    Object? registrationTrend = null,
  }) {
    return _then(_value.copyWith(
      totalExpos: null == totalExpos
          ? _value.totalExpos
          : totalExpos // ignore: cast_nullable_to_non_nullable
              as int,
      totalExhibitors: null == totalExhibitors
          ? _value.totalExhibitors
          : totalExhibitors // ignore: cast_nullable_to_non_nullable
              as int,
      totalVisitors: null == totalVisitors
          ? _value.totalVisitors
          : totalVisitors // ignore: cast_nullable_to_non_nullable
              as int,
      totalLeads: null == totalLeads
          ? _value.totalLeads
          : totalLeads // ignore: cast_nullable_to_non_nullable
              as int,
      registrationTrend: null == registrationTrend
          ? _value.registrationTrend
          : registrationTrend // ignore: cast_nullable_to_non_nullable
              as List<double>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemStatsModelImplCopyWith<$Res>
    implements $SystemStatsModelCopyWith<$Res> {
  factory _$$SystemStatsModelImplCopyWith(_$SystemStatsModelImpl value,
          $Res Function(_$SystemStatsModelImpl) then) =
      __$$SystemStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalExpos,
      int totalExhibitors,
      int totalVisitors,
      int totalLeads,
      List<double> registrationTrend});
}

/// @nodoc
class __$$SystemStatsModelImplCopyWithImpl<$Res>
    extends _$SystemStatsModelCopyWithImpl<$Res, _$SystemStatsModelImpl>
    implements _$$SystemStatsModelImplCopyWith<$Res> {
  __$$SystemStatsModelImplCopyWithImpl(_$SystemStatsModelImpl _value,
      $Res Function(_$SystemStatsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalExpos = null,
    Object? totalExhibitors = null,
    Object? totalVisitors = null,
    Object? totalLeads = null,
    Object? registrationTrend = null,
  }) {
    return _then(_$SystemStatsModelImpl(
      totalExpos: null == totalExpos
          ? _value.totalExpos
          : totalExpos // ignore: cast_nullable_to_non_nullable
              as int,
      totalExhibitors: null == totalExhibitors
          ? _value.totalExhibitors
          : totalExhibitors // ignore: cast_nullable_to_non_nullable
              as int,
      totalVisitors: null == totalVisitors
          ? _value.totalVisitors
          : totalVisitors // ignore: cast_nullable_to_non_nullable
              as int,
      totalLeads: null == totalLeads
          ? _value.totalLeads
          : totalLeads // ignore: cast_nullable_to_non_nullable
              as int,
      registrationTrend: null == registrationTrend
          ? _value._registrationTrend
          : registrationTrend // ignore: cast_nullable_to_non_nullable
              as List<double>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemStatsModelImpl implements _SystemStatsModel {
  const _$SystemStatsModelImpl(
      {required this.totalExpos,
      required this.totalExhibitors,
      required this.totalVisitors,
      required this.totalLeads,
      final List<double> registrationTrend = const []})
      : _registrationTrend = registrationTrend;

  factory _$SystemStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemStatsModelImplFromJson(json);

  @override
  final int totalExpos;
  @override
  final int totalExhibitors;
  @override
  final int totalVisitors;
  @override
  final int totalLeads;
  final List<double> _registrationTrend;
  @override
  @JsonKey()
  List<double> get registrationTrend {
    if (_registrationTrend is EqualUnmodifiableListView)
      return _registrationTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_registrationTrend);
  }

  @override
  String toString() {
    return 'SystemStatsModel(totalExpos: $totalExpos, totalExhibitors: $totalExhibitors, totalVisitors: $totalVisitors, totalLeads: $totalLeads, registrationTrend: $registrationTrend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemStatsModelImpl &&
            (identical(other.totalExpos, totalExpos) ||
                other.totalExpos == totalExpos) &&
            (identical(other.totalExhibitors, totalExhibitors) ||
                other.totalExhibitors == totalExhibitors) &&
            (identical(other.totalVisitors, totalVisitors) ||
                other.totalVisitors == totalVisitors) &&
            (identical(other.totalLeads, totalLeads) ||
                other.totalLeads == totalLeads) &&
            const DeepCollectionEquality()
                .equals(other._registrationTrend, _registrationTrend));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalExpos,
      totalExhibitors,
      totalVisitors,
      totalLeads,
      const DeepCollectionEquality().hash(_registrationTrend));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemStatsModelImplCopyWith<_$SystemStatsModelImpl> get copyWith =>
      __$$SystemStatsModelImplCopyWithImpl<_$SystemStatsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemStatsModelImplToJson(
      this,
    );
  }
}

abstract class _SystemStatsModel implements SystemStatsModel {
  const factory _SystemStatsModel(
      {required final int totalExpos,
      required final int totalExhibitors,
      required final int totalVisitors,
      required final int totalLeads,
      final List<double> registrationTrend}) = _$SystemStatsModelImpl;

  factory _SystemStatsModel.fromJson(Map<String, dynamic> json) =
      _$SystemStatsModelImpl.fromJson;

  @override
  int get totalExpos;
  @override
  int get totalExhibitors;
  @override
  int get totalVisitors;
  @override
  int get totalLeads;
  @override
  List<double> get registrationTrend;
  @override
  @JsonKey(ignore: true)
  _$$SystemStatsModelImplCopyWith<_$SystemStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
