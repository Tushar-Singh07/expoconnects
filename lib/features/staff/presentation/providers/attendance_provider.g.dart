// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$staffAssignmentsHash() => r'ba2b0522ee83b6b53085ad1d47452aaa45f176cb';

/// See also [staffAssignments].
@ProviderFor(staffAssignments)
final staffAssignmentsProvider =
    AutoDisposeFutureProvider<List<dynamic>>.internal(
  staffAssignments,
  name: r'staffAssignmentsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$staffAssignmentsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef StaffAssignmentsRef = AutoDisposeFutureProviderRef<List<dynamic>>;
String _$todayEntriesCountHash() => r'ec19736c2b3a1c292c0a9ced7ce880f3582796e8';

/// See also [todayEntriesCount].
@ProviderFor(todayEntriesCount)
final todayEntriesCountProvider = AutoDisposeProvider<int>.internal(
  todayEntriesCount,
  name: r'todayEntriesCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$todayEntriesCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TodayEntriesCountRef = AutoDisposeProviderRef<int>;
String _$attendanceNotifierHash() =>
    r'3dcfb1c79938cc6d3865316783ceabf7931f6a91';

/// See also [AttendanceNotifier].
@ProviderFor(AttendanceNotifier)
final attendanceNotifierProvider = AutoDisposeAsyncNotifierProvider<
    AttendanceNotifier, List<EntryLogModel>>.internal(
  AttendanceNotifier.new,
  name: r'attendanceNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$attendanceNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AttendanceNotifier = AutoDisposeAsyncNotifier<List<EntryLogModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
