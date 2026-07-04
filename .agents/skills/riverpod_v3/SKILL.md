---
name: riverpod_v3
description: Best practices and migration guidelines for using Riverpod 3.0 and above.
---

# Riverpod 3.0 Skill

When writing or refactoring Riverpod providers, ALWAYS adhere to the following Riverpod 3.0 rules and best practices.

## Riverpod 3.0 Breaking Changes & Migration
- **Ref API Simplified:** `Ref` lost its type parameter, and methods like `ref.state`, `ref.listenSelf`, and `ref.future` have been removed. Instead, use `state`, `listenSelf()`, and `future` directly from within a `Notifier` / `AsyncNotifier` method. Convert `FutureProvider`/`Provider` usages relying on these to Notifiers.
- **Legacy Providers:** `StateProvider`, `StateNotifierProvider`, and `ChangeNotifierProvider` are deprecated and moved to `package:flutter_riverpod/legacy.dart`. Migrate to `Notifier` and `AsyncNotifier` (preferably with `riverpod_generator`).
- **ProviderObserver Context:** The `ProviderObserver` interface changed. Methods like `didAddProvider` now take a single `ProviderObserverContext context` instead of separate `ProviderBase` and `ProviderContainer` arguments.
- **Strict Equality (`==`) Filter:** All providers now use `==` to filter updates (this notably affects `StreamProvider` / `StreamNotifier`). Override `updateShouldNotify` in a `Notifier` if custom filtering is needed.
- **AutoDispose Removed from API:** The `AutoDispose` prefixes (like `AutoDisposeProvider`, `AutoDisposeNotifier`) are removed. Just use `Provider`, `Notifier`, etc.
- **Family Notifiers Removed:** `FamilyNotifier`, `FamilyAsyncNotifier`, etc., are removed. Use `Notifier` directly. Pass family arguments via the constructor (e.g., `MyNotifier(this.arg);`) and remove the argument from the `build()` method.
- **ProviderExceptions:** Exceptions thrown when awaiting `ref.read(provider.future)` are now wrapped in `ProviderException`. Use `try/catch (ProviderException e) { e.exception }` if catching errors explicitly. Note: this doesn't affect `AsyncValue.error`.
- **Automatic Retry:** Failing providers now automatically retry by default. To disable this per-provider, pass `retry: (retryCount, error) => null` to the `@Riverpod` annotation or provider constructor.
- **Out of View Providers Paused:** Providers that are only watched by widgets currently out of view (e.g. offscreen in a list) are paused to save resources. If you need them to stay active, wrap the consumer in `TickerMode(enabled: true)`.
## DO / DON'T Best Practices
- **DON'T** initialize providers inside a widget's `initState` or `build`. Providers should initialize themselves, or be initialized as a side-effect (e.g., inside an `onPressed` handler).
- **DON'T** use providers for Ephemeral State (e.g., text controller state, local form state, animations, currently selected item in a local view). Use `flutter_hooks` or `StatefulWidget` for local UI state.
- **DON'T** perform side effects (like POST requests) during the initialization (`build` method) of a provider. Use them for "read" operations. For "writes", expose methods on a `Notifier` or use Mutations.
- **PREFER** `ref.watch/read/listen` with statically known providers. Avoid constructing providers dynamically (e.g. returning a provider from a function) as it breaks linting and static analysis.
- **AVOID** dynamically creating providers. Providers should exclusively be top-level or static final variables. Creating them dynamically can cause memory leaks.
