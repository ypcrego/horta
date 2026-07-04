// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Notifications)
const notificationsProvider = NotificationsProvider._();

final class NotificationsProvider
    extends $NotifierProvider<Notifications, List<StaticNotification>> {
  const NotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsHash();

  @$internal
  @override
  Notifications create() => Notifications();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StaticNotification> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StaticNotification>>(value),
    );
  }
}

String _$notificationsHash() => r'dded574c5dffbadd6fd720207820463c45854267';

abstract class _$Notifications extends $Notifier<List<StaticNotification>> {
  List<StaticNotification> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<List<StaticNotification>, List<StaticNotification>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<StaticNotification>, List<StaticNotification>>,
              List<StaticNotification>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
