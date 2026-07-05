// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forum_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Forum)
const forumProvider = ForumProvider._();

final class ForumProvider
    extends $AsyncNotifierProvider<Forum, List<ForumMessage>> {
  const ForumProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forumProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forumHash();

  @$internal
  @override
  Forum create() => Forum();
}

String _$forumHash() => r'7175a5cea0820fa3b5cb53cf51f88c8166ae4169';

abstract class _$Forum extends $AsyncNotifier<List<ForumMessage>> {
  FutureOr<List<ForumMessage>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<ForumMessage>>, List<ForumMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ForumMessage>>, List<ForumMessage>>,
              AsyncValue<List<ForumMessage>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
