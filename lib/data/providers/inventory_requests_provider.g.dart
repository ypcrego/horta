// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_requests_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InventoryRequests)
const inventoryRequestsProvider = InventoryRequestsProvider._();

final class InventoryRequestsProvider
    extends $NotifierProvider<InventoryRequests, List<SharedInventoryRequest>> {
  const InventoryRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRequestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRequestsHash();

  @$internal
  @override
  InventoryRequests create() => InventoryRequests();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SharedInventoryRequest> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SharedInventoryRequest>>(value),
    );
  }
}

String _$inventoryRequestsHash() => r'bb5ec60fb77616fb78ddfde8565e4269bfe9244a';

abstract class _$InventoryRequests
    extends $Notifier<List<SharedInventoryRequest>> {
  List<SharedInventoryRequest> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<List<SharedInventoryRequest>, List<SharedInventoryRequest>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                List<SharedInventoryRequest>,
                List<SharedInventoryRequest>
              >,
              List<SharedInventoryRequest>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
