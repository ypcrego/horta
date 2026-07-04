// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Events)
const eventsProvider = EventsProvider._();

final class EventsProvider
    extends $NotifierProvider<Events, List<SharedEvent>> {
  const EventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsHash();

  @$internal
  @override
  Events create() => Events();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SharedEvent> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SharedEvent>>(value),
    );
  }
}

String _$eventsHash() => r'ffc62022a542c14991f49a46b69d568764d5e833';

abstract class _$Events extends $Notifier<List<SharedEvent>> {
  List<SharedEvent> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<SharedEvent>, List<SharedEvent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<SharedEvent>, List<SharedEvent>>,
              List<SharedEvent>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
