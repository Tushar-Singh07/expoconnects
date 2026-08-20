// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$adminNotifierHash() => r'57b91f7101244418d3c4314a5d0eacd6fde41bf1';

/// See also [AdminNotifier].
@ProviderFor(AdminNotifier)
final adminNotifierProvider =
    AutoDisposeAsyncNotifierProvider<AdminNotifier, SystemStatsModel>.internal(
  AdminNotifier.new,
  name: r'adminNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$adminNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AdminNotifier = AutoDisposeAsyncNotifier<SystemStatsModel>;
String _$auditFeedNotifierHash() => r'2df389d7230a52cc59675175f94f04c4e376e1ac';

/// See also [AuditFeedNotifier].
@ProviderFor(AuditFeedNotifier)
final auditFeedNotifierProvider = AutoDisposeAsyncNotifierProvider<
    AuditFeedNotifier, List<AuditModel>>.internal(
  AuditFeedNotifier.new,
  name: r'auditFeedNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$auditFeedNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuditFeedNotifier = AutoDisposeAsyncNotifier<List<AuditModel>>;
String _$systemLogsNotifierHash() =>
    r'3ce1ed45ee4f8828dd8643c9487826ec07f44699';

/// See also [SystemLogsNotifier].
@ProviderFor(SystemLogsNotifier)
final systemLogsNotifierProvider = AutoDisposeAsyncNotifierProvider<
    SystemLogsNotifier, List<LogModel>>.internal(
  SystemLogsNotifier.new,
  name: r'systemLogsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$systemLogsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SystemLogsNotifier = AutoDisposeAsyncNotifier<List<LogModel>>;
String _$pendingUsersNotifierHash() =>
    r'd086a536bc8a61db92a8ead8f8c40668027b8bd2';

/// See also [PendingUsersNotifier].
@ProviderFor(PendingUsersNotifier)
final pendingUsersNotifierProvider = AutoDisposeAsyncNotifierProvider<
    PendingUsersNotifier, List<UserModel>>.internal(
  PendingUsersNotifier.new,
  name: r'pendingUsersNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pendingUsersNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PendingUsersNotifier = AutoDisposeAsyncNotifier<List<UserModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
