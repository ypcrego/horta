# Proposed Technical Fixes

This document outlines the technical solutions to address the three bugs diagnosed, grounded in official best practices and documentation.

## [x] Issue 1: GoRouter Navigation Crashes
**Proposed Solution:**
I will add a base `GoRoute` for `/volunteer` directly to the `routes` array in `lib/core/router/app_router.dart`. This route will instantly redirect the user to `/volunteer/dashboard` (the first branch of the shell).

```dart
GoRoute(
  path: '/volunteer',
  redirect: (context, state) => '/volunteer/dashboard',
),
```

**Justification & Source:**
According to the [official GoRouter documentation](https://pub.dev/packages/go_router#redirection), every path being navigated to via `context.go()` must explicitly resolve to a defined `GoRoute` in the configuration. Omitting a base path while relying entirely on the global redirect handler to intercept a non-existent route is an anti-pattern and triggers a `GoException: no routes for location`. This mirrors the existing setup we already have for `/coordinator`.

---

## [x] Issue 2: Empty Feature Data (Tasks, Events, etc.)
**Proposed Solution:**
I will update the Freezed data models inside `lib/data/models/` (specifically `task.dart`, `event.dart`, and `inventory_request.dart`) to exactly match the latest Supabase schema. 
- I will replace missing string fields like `volunteer` and `plot` with `String? volunteerId` and `String? plotId`.
- I will consolidate `date` and `time` into a single `String startTime` for `SharedEvent`.
- I will remove the `@JsonEnum(fieldRename: FieldRename.snake)` annotations from individual files, as `build.yaml` is already configured for global snake_case parsing.

**Justification & Source:**
This approach adheres strictly to the internal `.agents/skills/freezed_v3/SKILL.md` rules, which state:
1. Never use local `@JsonSerializable(fieldRename: FieldRename.snake)` annotations; rely on the global `build.yaml` configuration.
2. Dart 3 `sealed class` models must be an exact one-to-one representation of the JSON payloads returned by the backend. Failure to mirror nullable and missing properties causes the generated `fromJson` factories to throw `TypeError`s, silently breaking data providers.

---

## Issue 3: Coordinator Redirection Failure
**Proposed Solution:**
I will refactor the Riverpod/GoRouter integration in `app_router.dart` to prevent the router from completely rebuilding when the garden state changes, without relying on `ChangeNotifier`.
1. Remove `ref.watch` from the provider body to prevent router recreation.
2. Inside the provider, create the `GoRouter` instance and use `ref.listen` on `authProvider` and `activeGardenProvider` to manually trigger `router.refresh()` when the state changes.
3. Replace any `ref.watch` inside the router provider's body or its `redirect` callback with `ref.read` to safely fetch current states without subscribing to rebuilds.

```dart
final router = GoRouter(
  // no refreshListenable
  redirect: (context, state) {
     final authState = ref.read(authProvider);
     final activeGardenId = ref.read(activeGardenProvider);
     // ... logic
  }
);

ref.listen(authProvider, (_, __) => router.refresh());
ref.listen(activeGardenProvider, (_, __) => router.refresh());
```

**Justification & Source:**
Based on the official Riverpod 3.0 guidelines and modern `go_router` integration practices authored by Remi Rousselet (creator of Riverpod):
- **Never use `ref.watch` inside the GoRouter provider body** to watch frequently changing states. Doing so forces the `GoRouter` instance to be destroyed and recreated from scratch (resetting to `initialLocation` and purging the navigation stack).
- **Avoid `ChangeNotifier`**: Creating classes extending `ChangeNotifier` just to pass to `refreshListenable` is an older pattern discouraged in modern Riverpod architectures, as it bypasses Riverpod's reactive engine. The modern, native approach is to omit `refreshListenable` and use `ref.listen` combined with `router.refresh()` to imperatively notify the router of state changes.
