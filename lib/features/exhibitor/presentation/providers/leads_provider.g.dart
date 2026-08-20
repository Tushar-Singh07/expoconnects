// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leads_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$enrollmentRequestsHash() =>
    r'b9465c19c20eba47a40cdec0775018b1ad4a5243';

/// See also [enrollmentRequests].
@ProviderFor(enrollmentRequests)
final enrollmentRequestsProvider =
    AutoDisposeFutureProvider<List<dynamic>>.internal(
  enrollmentRequests,
  name: r'enrollmentRequestsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$enrollmentRequestsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef EnrollmentRequestsRef = AutoDisposeFutureProviderRef<List<dynamic>>;
String _$hotLeadsCountHash() => r'7030652a712e53006fabe4d4055aebba88890e1c';

/// See also [hotLeadsCount].
@ProviderFor(hotLeadsCount)
final hotLeadsCountProvider = AutoDisposeProvider<AsyncValue<int>>.internal(
  hotLeadsCount,
  name: r'hotLeadsCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$hotLeadsCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef HotLeadsCountRef = AutoDisposeProviderRef<AsyncValue<int>>;
String _$companyNotifierHash() => r'63d5ec7f6b95a41069b3e6a90f179791e2fd10bb';

/// See also [CompanyNotifier].
@ProviderFor(CompanyNotifier)
final companyNotifierProvider =
    AutoDisposeAsyncNotifierProvider<CompanyNotifier, CompanyModel>.internal(
  CompanyNotifier.new,
  name: r'companyNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$companyNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CompanyNotifier = AutoDisposeAsyncNotifier<CompanyModel>;
String _$leadsNotifierHash() => r'9f273087551d115ada247ec5d8d3b2805dbe1849';

/// See also [LeadsNotifier].
@ProviderFor(LeadsNotifier)
final leadsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<LeadsNotifier, List<LeadModel>>.internal(
  LeadsNotifier.new,
  name: r'leadsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$leadsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LeadsNotifier = AutoDisposeAsyncNotifier<List<LeadModel>>;
String _$leadStatsNotifierHash() => r'c237e2e831f6c9b6515bdaf486fde5870c0af1e2';

/// See also [LeadStatsNotifier].
@ProviderFor(LeadStatsNotifier)
final leadStatsNotifierProvider = AutoDisposeAsyncNotifierProvider<
    LeadStatsNotifier, LeadStatsModel>.internal(
  LeadStatsNotifier.new,
  name: r'leadStatsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$leadStatsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LeadStatsNotifier = AutoDisposeAsyncNotifier<LeadStatsModel>;
String _$catalogNotifierHash() => r'ba17554214f9ee257a4a349bbb1f1fc82facfeb4';

/// See also [CatalogNotifier].
@ProviderFor(CatalogNotifier)
final catalogNotifierProvider = AutoDisposeAsyncNotifierProvider<
    CatalogNotifier, List<ProductModel>>.internal(
  CatalogNotifier.new,
  name: r'catalogNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$catalogNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CatalogNotifier = AutoDisposeAsyncNotifier<List<ProductModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
