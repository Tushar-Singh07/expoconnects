// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$isRegisteredForExpoHash() =>
    r'f6f2eec54471b3992cf617bcd943a9c7d85f167b';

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

/// See also [isRegisteredForExpo].
@ProviderFor(isRegisteredForExpo)
const isRegisteredForExpoProvider = IsRegisteredForExpoFamily();

/// See also [isRegisteredForExpo].
class IsRegisteredForExpoFamily extends Family<bool> {
  /// See also [isRegisteredForExpo].
  const IsRegisteredForExpoFamily();

  /// See also [isRegisteredForExpo].
  IsRegisteredForExpoProvider call(
    String expoId,
  ) {
    return IsRegisteredForExpoProvider(
      expoId,
    );
  }

  @override
  IsRegisteredForExpoProvider getProviderOverride(
    covariant IsRegisteredForExpoProvider provider,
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
  String? get name => r'isRegisteredForExpoProvider';
}

/// See also [isRegisteredForExpo].
class IsRegisteredForExpoProvider extends AutoDisposeProvider<bool> {
  /// See also [isRegisteredForExpo].
  IsRegisteredForExpoProvider(
    String expoId,
  ) : this._internal(
          (ref) => isRegisteredForExpo(
            ref as IsRegisteredForExpoRef,
            expoId,
          ),
          from: isRegisteredForExpoProvider,
          name: r'isRegisteredForExpoProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$isRegisteredForExpoHash,
          dependencies: IsRegisteredForExpoFamily._dependencies,
          allTransitiveDependencies:
              IsRegisteredForExpoFamily._allTransitiveDependencies,
          expoId: expoId,
        );

  IsRegisteredForExpoProvider._internal(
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
    bool Function(IsRegisteredForExpoRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: IsRegisteredForExpoProvider._internal(
        (ref) => create(ref as IsRegisteredForExpoRef),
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
  AutoDisposeProviderElement<bool> createElement() {
    return _IsRegisteredForExpoProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is IsRegisteredForExpoProvider && other.expoId == expoId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, expoId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin IsRegisteredForExpoRef on AutoDisposeProviderRef<bool> {
  /// The parameter `expoId` of this provider.
  String get expoId;
}

class _IsRegisteredForExpoProviderElement
    extends AutoDisposeProviderElement<bool> with IsRegisteredForExpoRef {
  _IsRegisteredForExpoProviderElement(super.provider);

  @override
  String get expoId => (origin as IsRegisteredForExpoProvider).expoId;
}

String _$registrationNotifierHash() =>
    r'fd7ec20fff191f2a6248468448fd4a4d376e8073';

/// See also [RegistrationNotifier].
@ProviderFor(RegistrationNotifier)
final registrationNotifierProvider = AutoDisposeAsyncNotifierProvider<
    RegistrationNotifier, List<RegistrationModel>>.internal(
  RegistrationNotifier.new,
  name: r'registrationNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$registrationNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RegistrationNotifier
    = AutoDisposeAsyncNotifier<List<RegistrationModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
