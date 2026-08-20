// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lead_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LeadStatsModel _$LeadStatsModelFromJson(Map<String, dynamic> json) {
  return _LeadStatsModel.fromJson(json);
}

/// @nodoc
mixin _$LeadStatsModel {
  Map<String, int> get statusDistribution => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get growthTrend =>
      throw _privateConstructorUsedError;
  int get totalLeads => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeadStatsModelCopyWith<LeadStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeadStatsModelCopyWith<$Res> {
  factory $LeadStatsModelCopyWith(
          LeadStatsModel value, $Res Function(LeadStatsModel) then) =
      _$LeadStatsModelCopyWithImpl<$Res, LeadStatsModel>;
  @useResult
  $Res call(
      {Map<String, int> statusDistribution,
      List<Map<String, dynamic>> growthTrend,
      int totalLeads});
}

/// @nodoc
class _$LeadStatsModelCopyWithImpl<$Res, $Val extends LeadStatsModel>
    implements $LeadStatsModelCopyWith<$Res> {
  _$LeadStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusDistribution = null,
    Object? growthTrend = null,
    Object? totalLeads = null,
  }) {
    return _then(_value.copyWith(
      statusDistribution: null == statusDistribution
          ? _value.statusDistribution
          : statusDistribution // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      growthTrend: null == growthTrend
          ? _value.growthTrend
          : growthTrend // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      totalLeads: null == totalLeads
          ? _value.totalLeads
          : totalLeads // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeadStatsModelImplCopyWith<$Res>
    implements $LeadStatsModelCopyWith<$Res> {
  factory _$$LeadStatsModelImplCopyWith(_$LeadStatsModelImpl value,
          $Res Function(_$LeadStatsModelImpl) then) =
      __$$LeadStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Map<String, int> statusDistribution,
      List<Map<String, dynamic>> growthTrend,
      int totalLeads});
}

/// @nodoc
class __$$LeadStatsModelImplCopyWithImpl<$Res>
    extends _$LeadStatsModelCopyWithImpl<$Res, _$LeadStatsModelImpl>
    implements _$$LeadStatsModelImplCopyWith<$Res> {
  __$$LeadStatsModelImplCopyWithImpl(
      _$LeadStatsModelImpl _value, $Res Function(_$LeadStatsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusDistribution = null,
    Object? growthTrend = null,
    Object? totalLeads = null,
  }) {
    return _then(_$LeadStatsModelImpl(
      statusDistribution: null == statusDistribution
          ? _value._statusDistribution
          : statusDistribution // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      growthTrend: null == growthTrend
          ? _value._growthTrend
          : growthTrend // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      totalLeads: null == totalLeads
          ? _value.totalLeads
          : totalLeads // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeadStatsModelImpl implements _LeadStatsModel {
  const _$LeadStatsModelImpl(
      {required final Map<String, int> statusDistribution,
      required final List<Map<String, dynamic>> growthTrend,
      required this.totalLeads})
      : _statusDistribution = statusDistribution,
        _growthTrend = growthTrend;

  factory _$LeadStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeadStatsModelImplFromJson(json);

  final Map<String, int> _statusDistribution;
  @override
  Map<String, int> get statusDistribution {
    if (_statusDistribution is EqualUnmodifiableMapView)
      return _statusDistribution;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_statusDistribution);
  }

  final List<Map<String, dynamic>> _growthTrend;
  @override
  List<Map<String, dynamic>> get growthTrend {
    if (_growthTrend is EqualUnmodifiableListView) return _growthTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_growthTrend);
  }

  @override
  final int totalLeads;

  @override
  String toString() {
    return 'LeadStatsModel(statusDistribution: $statusDistribution, growthTrend: $growthTrend, totalLeads: $totalLeads)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeadStatsModelImpl &&
            const DeepCollectionEquality()
                .equals(other._statusDistribution, _statusDistribution) &&
            const DeepCollectionEquality()
                .equals(other._growthTrend, _growthTrend) &&
            (identical(other.totalLeads, totalLeads) ||
                other.totalLeads == totalLeads));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_statusDistribution),
      const DeepCollectionEquality().hash(_growthTrend),
      totalLeads);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeadStatsModelImplCopyWith<_$LeadStatsModelImpl> get copyWith =>
      __$$LeadStatsModelImplCopyWithImpl<_$LeadStatsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeadStatsModelImplToJson(
      this,
    );
  }
}

abstract class _LeadStatsModel implements LeadStatsModel {
  const factory _LeadStatsModel(
      {required final Map<String, int> statusDistribution,
      required final List<Map<String, dynamic>> growthTrend,
      required final int totalLeads}) = _$LeadStatsModelImpl;

  factory _LeadStatsModel.fromJson(Map<String, dynamic> json) =
      _$LeadStatsModelImpl.fromJson;

  @override
  Map<String, int> get statusDistribution;
  @override
  List<Map<String, dynamic>> get growthTrend;
  @override
  int get totalLeads;
  @override
  @JsonKey(ignore: true)
  _$$LeadStatsModelImplCopyWith<_$LeadStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
