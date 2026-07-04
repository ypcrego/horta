// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forum_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Forum)
const forumProvider = ForumProvider._();

final class ForumProvider extends $NotifierProvider<Forum, List<ForumMessage>> {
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

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ForumMessage> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ForumMessage>>(value),
    );
  }
}

String _$forumHash() => r'ebec094cb0940f2f97bbd66b03d5c1ac2d10c088';

abstract class _$Forum extends $Notifier<List<ForumMessage>> {
  List<ForumMessage> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<ForumMessage>, List<ForumMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<ForumMessage>, List<ForumMessage>>,
              List<ForumMessage>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
