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
    extends $AsyncNotifierProvider<DiaryEntries, List<DiaryEntry>> {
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
}

String _$diaryEntriesHash() => r'13121f23c75da4773a31132c0cd245614273c90e';

abstract class _$DiaryEntries extends $AsyncNotifier<List<DiaryEntry>> {
  FutureOr<List<DiaryEntry>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<DiaryEntry>>, List<DiaryEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<DiaryEntry>>, List<DiaryEntry>>,
              AsyncValue<List<DiaryEntry>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
