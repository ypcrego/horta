// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volunteers_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Volunteers)
const volunteersProvider = VolunteersProvider._();

final class VolunteersProvider
    extends $NotifierProvider<Volunteers, List<Volunteer>> {
  const VolunteersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'volunteersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$volunteersHash();

  @$internal
  @override
  Volunteers create() => Volunteers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Volunteer> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Volunteer>>(value),
    );
  }
}

String _$volunteersHash() => r'0b97eae5845bbebf4fb628251cb20a41a054c723';

abstract class _$Volunteers extends $Notifier<List<Volunteer>> {
  List<Volunteer> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Volunteer>, List<Volunteer>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Volunteer>, List<Volunteer>>,
              List<Volunteer>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
