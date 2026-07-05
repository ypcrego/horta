// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_items_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Tools)
const toolsProvider = ToolsProvider._();

final class ToolsProvider extends $AsyncNotifierProvider<Tools, List<Tool>> {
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
}

String _$toolsHash() => r'c91d27b2ecc90ef4f697f35e6a31a73c220ca7a3';

abstract class _$Tools extends $AsyncNotifier<List<Tool>> {
  FutureOr<List<Tool>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Tool>>, List<Tool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Tool>>, List<Tool>>,
              AsyncValue<List<Tool>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(Plants)
const plantsProvider = PlantsProvider._();

final class PlantsProvider extends $AsyncNotifierProvider<Plants, List<Plant>> {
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
}

String _$plantsHash() => r'0cccb4e1744aa2cd99d93f27f1411531036b38e7';

abstract class _$Plants extends $AsyncNotifier<List<Plant>> {
  FutureOr<List<Plant>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Plant>>, List<Plant>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Plant>>, List<Plant>>,
              AsyncValue<List<Plant>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
