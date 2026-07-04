// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occurrences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Occurrences)
const occurrencesProvider = OccurrencesProvider._();

final class OccurrencesProvider
    extends $NotifierProvider<Occurrences, List<SharedOccurrence>> {
  const OccurrencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'occurrencesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$occurrencesHash();

  @$internal
  @override
  Occurrences create() => Occurrences();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SharedOccurrence> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SharedOccurrence>>(value),
    );
  }
}

String _$occurrencesHash() => r'8c11970f2eda6053057abe384f3a133334c11d66';

abstract class _$Occurrences extends $Notifier<List<SharedOccurrence>> {
  List<SharedOccurrence> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<List<SharedOccurrence>, List<SharedOccurrence>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<SharedOccurrence>, List<SharedOccurrence>>,
              List<SharedOccurrence>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
