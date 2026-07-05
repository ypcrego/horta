# Flutter Refactoring Plan: Multi-Tenant Migration

This plan outlines the strict, incremental implementation steps required to migrate our current single-tenant Flutter application to a multi-tenant architecture scoped by `garden_id`, integrating directly with Supabase.

> [!IMPORTANT]
> This plan requires sequential execution. Each phase must be fully completed and reviewed before proceeding to the next.

## Phase 1: Data Models

**Objective:** Add `garden_id` scoping to all operational models, enforce immutability with `freezed`, and implement robust JSON serialization for Supabase integration.

**Files to Modify:**
- [x] `lib/data/models/diary_entry.dart`
- [x] `lib/data/models/event.dart`
- [x] `lib/data/models/forum_message.dart`
- [x] `lib/data/models/inventory_request.dart`
- [x] `lib/data/models/occurrence.dart`
- [x] `lib/data/models/plant.dart`
- [x] `lib/data/models/plot_cycle.dart`
- [x] `lib/data/models/recurring_activity.dart`
- [x] `lib/data/models/static_notification.dart`
- [x] `lib/data/models/task.dart`
- [x] `lib/data/models/tool.dart`
- [x] `lib/data/models/user.dart`
- [x] `lib/data/models/user_record.dart`

**Implementation Steps:**
1. Migrate all models to use the `freezed` package for immutability alongside `json_serializable`.
2. **Freezed V3 Pattern:** Define all models as `sealed class` (e.g., `sealed class Event with _$Event`).
3. **JSON Serialization:** Do not add `@JsonSerializable` to the classes; `fieldRename: FieldRename.snake` is configured globally in `build.yaml`.
4. Map Dart enums to Postgres using `@JsonEnum(fieldRename: FieldRename.snake)`.
5. Add `final String gardenId;` to the fields of each applicable model.
6. **CRITICAL:** Do NOT make `id` fields nullable. Keep them as `String` (non-nullable). Ensure the `uuid` package is used to generate UUIDs client-side (e.g., `Uuid().v4()`) when instantiating new records to maintain strict null-safety across the UI layer.
7. Run `dart run build_runner build -d` to generate the `.freezed.dart` and `.g.dart` files.

## Phase 2: Data Seeding & Migration

**Objective:** Programmatically extract the current in-memory mock data from Flutter providers and convert it into a repeatable Supabase `seed.sql` script before ripping the mock data out of the app.

**Implementation Steps:**
- [x] 1. Create a temporary Dart executable script (e.g., `bin/generate_seed.dart`).
- [x] 2. Import the existing hardcoded mock data lists from the `build()` methods of the current providers (e.g., `botanical_provider.dart`, `events_provider.dart`, etc.).
- [x] 3. Write script logic to iterate over these lists and automatically generate formatted `INSERT INTO public.<table_name> (...) VALUES (...);` SQL statements.
- [x] 4. Ensure the script injects a default global `garden_id` into these statements so the mock data is valid under the new multi-tenant schema.
- [x] 5. Run the script and direct its output to populate the `supabase/seed.sql` file.
- [x] 6. Run `npx supabase db reset` to verify the seed script correctly populates the local database (Verified against local Supabase instance).

## Phase 3: Auth & Routing

**Objective:** Integrate actual Supabase Authentication, insert a Garden Selection step, and store the selected `garden_id` securely.

**Files to Modify:**
- `lib/data/providers/auth_provider.dart`
- `lib/core/router/app_router.dart`
- `lib/features/auth/screens/profile_selector_screen.dart` (or create a new `garden_selector_screen.dart`)

**Implementation Steps:**
1. [x] Refactor `auth_provider.dart` to listen to `Supabase.instance.client.auth.onAuthStateChange` and yield the actual Supabase user.
2. [x] Update the authentication UI flow: after login, prompt the user to select the garden they want to access (querying gardens they are a member of).
3. [x] Store the selected `garden_id` in the app state.
4. [x] Refactor `app_router.dart`'s redirect logic:
   - If not logged in -> `/login`
   - If logged in but no active garden selected -> `/garden-select`
   - If logged in and garden selected -> Allow access to `/volunteer` or `/coordinator` shells.

## Phase 4: State Management & Supabase Integration

**Objective:** Remove mock data entirely and wire the application to fetch data directly from Supabase using strict Dependency Injection and scoped by the active garden.

**Implementation Steps:**
1. [x] **Dependency Injection:** Create a `supabaseClientProvider` (e.g., `@riverpod SupabaseClient supabaseClient(SupabaseClientRef ref) => Supabase.instance.client;`) rather than calling the singleton directly inside feature providers.
2. [x] **Garden State:** Create an `activeGardenProvider` using Riverpod's modern code generation (`@riverpod` / Notifier) to hold the selected `garden_id`.
3. **Migrate Providers to Supabase:** For each provider below, change it to an `AsyncNotifier` (or `FutureProvider`), use `ref.watch(activeGardenProvider)` and `ref.watch(supabaseClientProvider)`, remove mock data, and query Supabase directly.
   - [x] `lib/data/providers/botanical_provider.dart`
   - [x] `lib/data/providers/diary_provider.dart`
   - [x] `lib/data/providers/events_provider.dart`
   - [x] `lib/data/providers/forum_provider.dart`
   - [x] `lib/data/providers/gamification_provider.dart`
   - [ ] `lib/data/providers/inventory_items_provider.dart`
   - [ ] `lib/data/providers/inventory_requests_provider.dart`
   - [ ] `lib/data/providers/notifications_provider.dart`
   - [ ] `lib/data/providers/occurrences_provider.dart`
   - [ ] `lib/data/providers/recurring_provider.dart`
   - [ ] `lib/data/providers/tasks_provider.dart`
   - [ ] `lib/data/providers/users_provider.dart`
   - [ ] `lib/data/providers/volunteers_provider.dart`

> [!CAUTION]
> Do NOT execute any code changes yet. Await human approval on this plan before proceeding to Phase 1.
