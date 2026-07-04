// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DiaryEntries)
const diaryEntriesProvider = DiaryEntriesProvider._();

final class DiaryEntriesProvider
    extends $NotifierProvider<DiaryEntries, List<DiaryEntry>> {
  const DiaryEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'diaryEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$diaryEntriesHash();

  @$internal
  @override
  DiaryEntries create() => DiaryEntries();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DiaryEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DiaryEntry>>(value),
    );
  }
}

String _$diaryEntriesHash() => r'82c326dca8c2ebe6665e19f256156b4f56742cf9';

abstract class _$DiaryEntries extends $Notifier<List<DiaryEntry>> {
  List<DiaryEntry> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<DiaryEntry>, List<DiaryEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<DiaryEntry>, List<DiaryEntry>>,
              List<DiaryEntry>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
