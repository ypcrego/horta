// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plots_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(plots)
const plotsProvider = PlotsProvider._();

final class PlotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Plot>>,
          List<Plot>,
          FutureOr<List<Plot>>
        >
    with $FutureModifier<List<Plot>>, $FutureProvider<List<Plot>> {
  const PlotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plotsHash();

  @$internal
  @override
  $FutureProviderElement<List<Plot>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Plot>> create(Ref ref) {
    return plots(ref);
  }
}

String _$plotsHash() => r'7ef4b51c54b563acb1ef8ee3a44b0c8fba81be53';
