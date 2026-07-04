// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_items_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Tools)
const toolsProvider = ToolsProvider._();

final class ToolsProvider extends $NotifierProvider<Tools, List<Tool>> {
  const ToolsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toolsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toolsHash();

  @$internal
  @override
  Tools create() => Tools();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Tool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Tool>>(value),
    );
  }
}

String _$toolsHash() => r'91004b19977575c709a68b5f01d9a3eab9f31b0b';

abstract class _$Tools extends $Notifier<List<Tool>> {
  List<Tool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Tool>, List<Tool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Tool>, List<Tool>>,
              List<Tool>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(Plants)
const plantsProvider = PlantsProvider._();

final class PlantsProvider extends $NotifierProvider<Plants, List<Plant>> {
  const PlantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plantsHash();

  @$internal
  @override
  Plants create() => Plants();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Plant> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Plant>>(value),
    );
  }
}

String _$plantsHash() => r'fa326903b693b442df81936817c9791decdefa29';

abstract class _$Plants extends $Notifier<List<Plant>> {
  List<Plant> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Plant>, List<Plant>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Plant>, List<Plant>>,
              List<Plant>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
