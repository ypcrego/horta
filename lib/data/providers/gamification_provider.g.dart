// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gamification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(gamification)
const gamificationProvider = GamificationFamily._();

final class GamificationProvider
    extends
        $FunctionalProvider<
          GamificationState,
          GamificationState,
          GamificationState
        >
    with $Provider<GamificationState> {
  const GamificationProvider._({
    required GamificationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'gamificationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gamificationHash();

  @override
  String toString() {
    return r'gamificationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<GamificationState> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GamificationState create(Ref ref) {
    final argument = this.argument as String;
    return gamification(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GamificationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GamificationState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is GamificationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gamificationHash() => r'd428c56ed995c8d677b0b500bc4869d117cc0d2c';

final class GamificationFamily extends $Family
    with $FunctionalFamilyOverride<GamificationState, String> {
  const GamificationFamily._()
    : super(
        retry: null,
        name: r'gamificationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GamificationProvider call(String userName) =>
      GamificationProvider._(argument: userName, from: this);

  @override
  String toString() => r'gamificationProvider';
}
