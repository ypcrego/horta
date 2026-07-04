# Discovery Tracker: Multi-Tenant Architecture Migration

This document tracks the audit of the Flutter codebase to identify areas that need to be updated to support the new `garden_id` multi-tenant architecture.

## 1. Data Models

All models have been audited and currently lack the `garden_id` field. They also appear to be simple Dart classes without `json_serializable` integration yet.

- [x] `diary_entry.dart`
- [x] `event.dart`
- [x] `forum_message.dart`
- [x] `inventory_request.dart`
- [x] `occurrence.dart`
- [x] `plant.dart`
- [x] `plot_cycle.dart`
- [x] `recurring_activity.dart`
- [x] `static_notification.dart`
- [x] `task.dart`
- [x] `tool.dart`
- [x] `user.dart`
- [x] `user_record.dart`

## 2. Riverpod Providers (Data Access)

All providers have been audited. They currently use in-memory hardcoded mock data (e.g., `botanicalProvider` returns static `PlotCycle` lists). None of them filter or scope data by `garden_id` or are wired up to Supabase yet.

- [x] `auth_provider.dart`
- [x] `events_provider.dart`
- [x] `forum_provider.dart`
- [x] `inventory_items_provider.dart`
- [x] `inventory_requests_provider.dart`
- [x] `occurrences_provider.dart`
- [x] `tasks_provider.dart`
- [x] `users_provider.dart`
- [x] `volunteers_provider.dart`
- [x] `botanical_provider.dart`
- [x] `diary_provider.dart`
- [x] `gamification_provider.dart`
- [x] `notifications_provider.dart`
- [x] `recurring_provider.dart`

## 3. Auth & Routing Logic

The routing and authentication logic have been audited.

- [x] `app_router.dart`: Relies only on checking if `authState != null`. It redirects logged-in users to `/profile-select` instead of prompting for a garden context.
- [x] `profile_selector_screen.dart`: The user only selects a role (Volunteer vs Coordinator) and is immediately pushed to the respective `/volunteer` or `/coordinator` shell without selecting or passing a `garden_id`.

## Findings Summary

1. **Models:** Need to be updated to include `garden_id` (and possibly migrated to use `json_serializable` for proper JSON mapping if they eventually talk to Supabase).
2. **Providers:** Data logic is currently hardcoded and single-tenant. They need to be updated to require a `garden_id` (e.g., via a new `currentGardenProvider`) to fetch/manage scoped data, either by filtering mock data for now or preparing the signature for Supabase.
3. **Routing/Auth:** The authentication flow must be updated. After logging in (or alongside role selection in `profile_selector_screen.dart`), the user must select a specific garden to interact with. The selected `garden_id` should then be stored in the app state.
