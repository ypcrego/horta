// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gamification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gamificationHash() => r'd428c56ed995c8d677b0b500bc4869d117cc0d2c';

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

/// See also [gamification].
@ProviderFor(gamification)
const gamificationProvider = GamificationFamily();

/// See also [gamification].
class GamificationFamily extends Family<GamificationState> {
  /// See also [gamification].
  const GamificationFamily();

  /// See also [gamification].
  GamificationProvider call(String userName) {
    return GamificationProvider(userName);
  }

  @override
  GamificationProvider getProviderOverride(
    covariant GamificationProvider provider,
  ) {
    return call(provider.userName);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'gamificationProvider';
}

/// See also [gamification].
class GamificationProvider extends AutoDisposeProvider<GamificationState> {
  /// See also [gamification].
  GamificationProvider(String userName)
    : this._internal(
        (ref) => gamification(ref as GamificationRef, userName),
        from: gamificationProvider,
        name: r'gamificationProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$gamificationHash,
        dependencies: GamificationFamily._dependencies,
        allTransitiveDependencies:
            GamificationFamily._allTransitiveDependencies,
        userName: userName,
      );

  GamificationProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userName,
  }) : super.internal();

  final String userName;

  @override
  Override overrideWith(
    GamificationState Function(GamificationRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GamificationProvider._internal(
        (ref) => create(ref as GamificationRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userName: userName,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<GamificationState> createElement() {
    return _GamificationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GamificationProvider && other.userName == userName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GamificationRef on AutoDisposeProviderRef<GamificationState> {
  /// The parameter `userName` of this provider.
  String get userName;
}

class _GamificationProviderElement
    extends AutoDisposeProviderElement<GamificationState>
    with GamificationRef {
  _GamificationProviderElement(super.provider);

  @override
  String get userName => (origin as GamificationProvider).userName;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
