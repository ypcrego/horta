// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Tasks)
const tasksProvider = TasksProvider._();

final class TasksProvider extends $NotifierProvider<Tasks, List<SharedTask>> {
  const TasksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tasksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tasksHash();

  @$internal
  @override
  Tasks create() => Tasks();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SharedTask> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SharedTask>>(value),
    );
  }
}

String _$tasksHash() => r'73f109f12b284cc8e19934e753f31e4e3a4b99c3';

abstract class _$Tasks extends $Notifier<List<SharedTask>> {
  List<SharedTask> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<SharedTask>, List<SharedTask>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<SharedTask>, List<SharedTask>>,
              List<SharedTask>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
