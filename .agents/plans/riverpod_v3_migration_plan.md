# Riverpod v3 Migration Plan

## Phase 1: Codebase Discovery & Analysis
- [x] Run targeted codebase searches to identify every file requiring migration. (Result: 0 files require Phase 3 manual migration as the project exclusively uses `@riverpod` codegen and no deprecated APIs are found.)
- [x] Track found occurrences of:
  - [x] Legacy Providers (`StateProvider`, `StateNotifierProvider`, `ChangeNotifierProvider`) -> 0 found
  - [x] Deprecated Ref APIs (`ref.state`, `ref.listenSelf`, `ref.future`) -> 0 found
  - [x] `AutoDispose` and `Family` modifiers -> 0 found
  - [x] `ProviderObserver` subclasses -> 0 found
  - [x] `ref.read(provider.future)` inside `try/catch` -> 0 found
  - [x] UI components needing `TickerMode(enabled: true)` due to out-of-view pause behavior -> 0 found

## Phase 2: Dependency Upgrades
- [x] Modify `pubspec.yaml`: Upgrade Riverpod dependencies (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`) to v3 (or 3.x compatible).
- [x] Modify `pubspec.yaml`: Upgrade Freezed dependencies (`freezed`, `freezed_annotation`) to v3. (Not applicable, Freezed not used)
- [x] Modify `pubspec.yaml`: Upgrade JSON serialization dependencies (`json_annotation`, `json_serializable`) to v6.
- [x] Run `flutter pub get`.

## Phase 3: Code Refactoring
- [x] Refactor Legacy Providers to Riverpod 3 `Notifier`/`AsyncNotifier` (using `@riverpod`). *(N/A)*
- [x] Refactor Ref APIs by replacing `ref.state`, `ref.listenSelf`, and `ref.future` with `Notifier` implementations. *(N/A)*
- [x] Refactor `AutoDispose`/`Family` by removing `AutoDispose` prefixes and converting family notifiers to standard `Notifier`s with constructors. *(N/A)*
- [x] Update `ProviderObserver`s to accept the new `ProviderObserverContext`. *(N/A)*
- [x] Update `try/catch` blocks around `ref.read(.*.future)` to catch `ProviderException`. *(N/A)*

## Phase 4: Code Generation & Verification
- [x] Run `dart run build_runner build -d` to regenerate all providers and freezed classes.
- [x] Run `flutter analyze` to resolve any deprecations or linter warnings thrown by `riverpod_lint` v3.
- [x] Run automated tests (`flutter test`).
- [x] Perform manual verification on simulator/device to ensure new pausing behaviors don't disrupt UX.
