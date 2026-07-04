// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Users)
const usersProvider = UsersProvider._();

final class UsersProvider extends $NotifierProvider<Users, List<UserRecord>> {
  const UsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersHash();

  @$internal
  @override
  Users create() => Users();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserRecord> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserRecord>>(value),
    );
  }
}

String _$usersHash() => r'fcf7fe5f4426bab8242a4df92ecd210fc0928de6';

abstract class _$Users extends $Notifier<List<UserRecord>> {
  List<UserRecord> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<UserRecord>, List<UserRecord>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<UserRecord>, List<UserRecord>>,
              List<UserRecord>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
