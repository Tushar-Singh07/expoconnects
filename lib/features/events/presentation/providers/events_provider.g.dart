// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$expoExhibitorsHash() => r'b8be3586350ebd36a44de031f76a4640ebca8ef0';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [expoExhibitors].
@ProviderFor(expoExhibitors)
const expoExhibitorsProvider = ExpoExhibitorsFamily();

/// See also [expoExhibitors].
class ExpoExhibitorsFamily extends Family<AsyncValue<List<CompanyModel>>> {
  /// See also [expoExhibitors].
  const ExpoExhibitorsFamily();

  /// See also [expoExhibitors].
  ExpoExhibitorsProvider call(
    String expoId,
  ) {
    return ExpoExhibitorsProvider(
      expoId,
    );
  }

  @override
  ExpoExhibitorsProvider getProviderOverride(
    covariant ExpoExhibitorsProvider provider,
  ) {
    return call(
      provider.expoId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'expoExhibitorsProvider';
}

/// See also [expoExhibitors].
class ExpoExhibitorsProvider
    extends AutoDisposeFutureProvider<List<CompanyModel>> {
  /// See also [expoExhibitors].
  ExpoExhibitorsProvider(
    String expoId,
  ) : this._internal(
          (ref) => expoExhibitors(
            ref as ExpoExhibitorsRef,
            expoId,
          ),
          from: expoExhibitorsProvider,
          name: r'expoExhibitorsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$expoExhibitorsHash,
          dependencies: ExpoExhibitorsFamily._dependencies,
          allTransitiveDependencies:
              ExpoExhibitorsFamily._allTransitiveDependencies,
          expoId: expoId,
        );

  ExpoExhibitorsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.expoId,
  }) : super.internal();

  final String expoId;

  @override
  Override overrideWith(
    FutureOr<List<CompanyModel>> Function(ExpoExhibitorsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExpoExhibitorsProvider._internal(
        (ref) => create(ref as ExpoExhibitorsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        expoId: expoId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<CompanyModel>> createElement() {
    return _ExpoExhibitorsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExpoExhibitorsProvider && other.expoId == expoId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, expoId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ExpoExhibitorsRef on AutoDisposeFutureProviderRef<List<CompanyModel>> {
  /// The parameter `expoId` of this provider.
  String get expoId;
}

class _ExpoExhibitorsProviderElement
    extends AutoDisposeFutureProviderElement<List<CompanyModel>>
    with ExpoExhibitorsRef {
  _ExpoExhibitorsProviderElement(super.provider);

  @override
  String get expoId => (origin as ExpoExhibitorsProvider).expoId;
}

String _$eventsNotifierHash() => r'63b98d39bcf6ad0ca2d816ff7c58ffa47177c2cc';

/// See also [EventsNotifier].
@ProviderFor(EventsNotifier)
final eventsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<EventsNotifier, List<ExpoModel>>.internal(
  EventsNotifier.new,
  name: r'eventsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$eventsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$EventsNotifier = AutoDisposeAsyncNotifier<List<ExpoModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
