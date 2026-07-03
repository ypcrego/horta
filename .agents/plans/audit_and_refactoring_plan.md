# Architectural Code Quality Audit & Refactoring Plan

Comprehensive audit of the `lib/` directory across three axes: Riverpod/DI consistency, DRY principle adherence, and Material 3 theming compliance.

---

## Part 1: Audit Report

### 1. Dependency Injection (Riverpod) Consistency

#### 1A — Over-scoped `ConsumerWidget` rebuilds

| File | Widget | Issue |
|------|--------|-------|
| [overview_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/overview_screen.dart) | `CoordinatorOverviewScreen` | Entire 796-line screen is a single `ConsumerWidget` that watches **3 providers** (`tasksProvider`, `occurrencesProvider`, `eventsProvider`). Any state change in *any* of those providers rebuilds all 8 KPI cards, 2 charts, the activity feed, and alert banners simultaneously. |
| [dashboard_screen.dart](file:///c:/Users/neope/horta/lib/features/volunteer/screens/dashboard_screen.dart) | `VolunteerDashboardScreen` | Single `ConsumerWidget` — watches multiple providers; all dashboard sections (KPIs, quick actions, activity) rebuild as a monolith. |
| [profile_screen.dart](file:///c:/Users/neope/horta/lib/features/volunteer/screens/profile_screen.dart) | `ProfileScreen` | `ConsumerWidget` watching gamification, tasks, events, and occurrences providers — all stats, badges, and history cards rebuild together. |

> [!IMPORTANT]
> **Impact:** These are the app's most complex screens. On any provider state change, the **entire widget subtree** including charts, grids, and lists is rebuilt, which is wasteful and can cause jank.

#### 1B — Prop drilling (state passed through constructors instead of `ref`)

| File | Widget | Issue |
|------|--------|-------|
| [tasks_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/tasks_screen.dart#L144-L173) | `_TaskListTab` | Receives `onStatusChange` and `onDelete` callbacks from the parent, which internally call `ref.read(tasksProvider.notifier)`. The callbacks are **unnecessary indirection** — the child could read the provider directly. |
| [tasks_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/tasks_screen.dart#L258-L269) | `_TaskCard` | Receives `onEdit`, `onDelete`, `onStatusChange` as four callbacks drilled down from the screen → tab → card chain. |
| [events_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/events_screen.dart#L638-L706) | `_EventFormModal` | Receives an `onSave` callback instead of reading `eventsProvider.notifier` directly. This is a `StatefulWidget` that *could* be a `ConsumerStatefulWidget`. |
| [botanical_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/botanical_screen.dart) | Form modals | Same pattern — callback-based save instead of direct provider access. |
| [inventory_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/inventory_screen.dart#L725) | `_ItemFormModal` | `StatefulWidget` with callback; should be `ConsumerStatefulWidget`. |

> [!NOTE]
> Not all prop drilling is bad — pure UI widgets like `_TaskCard` displaying data are fine. The issue is when **provider mutation callbacks** are drilled through 2-3 layers when the child could access `ref` directly.

---

### 2. DRY Principle Violations

#### 2A — Duplicated private widget classes across files

| Widget Name | Files | Lines |
|-------------|-------|-------|
| `_DetailRow` | [events_screen.dart:608](file:///c:/Users/neope/horta/lib/features/coordinator/screens/events_screen.dart#L608), [recurring_screen.dart:940](file:///c:/Users/neope/horta/lib/features/coordinator/screens/recurring_screen.dart#L940) | Icon + text row — identical structure, slightly different styling |
| `_SummaryCard` | [users_screen.dart:423](file:///c:/Users/neope/horta/lib/features/coordinator/screens/users_screen.dart#L423), [recurring_screen.dart:996](file:///c:/Users/neope/horta/lib/features/coordinator/screens/recurring_screen.dart#L996), [notifications_screen.dart:414](file:///c:/Users/neope/horta/lib/features/coordinator/screens/notifications_screen.dart#L414) | KPI-style summary card — 3 independent implementations |
| `EmptyState` | [core/widgets/empty_state.dart](file:///c:/Users/neope/horta/lib/core/widgets/empty_state.dart), [shared/widgets/empty_state.dart](file:///c:/Users/neope/horta/lib/shared/widgets/empty_state.dart) | **Two different `EmptyState` widgets** with different APIs (`action: Widget` vs `actionText: String`). Additionally, [task_management_screen.dart:237](file:///c:/Users/neope/horta/lib/features/volunteer/screens/task_management_screen.dart#L237) and [garden_map_screen.dart:865](file:///c:/Users/neope/horta/lib/features/volunteer/screens/garden_map_screen.dart#L865) define their own inline `_buildEmptyState()` helper methods. |

> [!CAUTION]
> Having **two conflicting `EmptyState` classes** in `core/widgets/` and `shared/widgets/` is the most severe DRY violation. Any new screen developer will randomly import one or the other.

#### 2B — Duplicated confirm/delete dialog patterns

| File | Pattern |
|------|---------|
| [tasks_screen.dart:180](file:///c:/Users/neope/horta/lib/features/coordinator/screens/tasks_screen.dart#L180) | Uses shared `ConfirmDialog` ✅ |
| [diary_screen.dart:156](file:///c:/Users/neope/horta/lib/features/volunteer/screens/diary_screen.dart#L156) | Uses shared `ConfirmDialog` ✅ |
| [events_screen.dart:72](file:///c:/Users/neope/horta/lib/features/coordinator/screens/events_screen.dart#L72) | **Inline `AlertDialog`** — duplicates `ConfirmDialog` behavior but with `LucideIcons.trash2` icon ❌ |
| [botanical_screen.dart:656](file:///c:/Users/neope/horta/lib/features/coordinator/screens/botanical_screen.dart#L656) | **Inline `AlertDialog`** — same pattern, different wording ❌ |
| [volunteers_screen.dart:656](file:///c:/Users/neope/horta/lib/features/coordinator/screens/volunteers_screen.dart#L656) | **Inline `AlertDialog`** — same pattern ❌ |
| [inventory_screen.dart:798](file:///c:/Users/neope/horta/lib/features/coordinator/screens/inventory_screen.dart#L798) | **Inline `AlertDialog`** — same pattern ❌ |

#### 2C — Duplicated `_volunteers` hardcoded lists

| File | Location |
|------|----------|
| [tasks_screen.dart:23](file:///c:/Users/neope/horta/lib/features/coordinator/screens/tasks_screen.dart#L23) | Filter dropdown list |
| [tasks_screen.dart:557](file:///c:/Users/neope/horta/lib/features/coordinator/screens/tasks_screen.dart#L557) | Form dropdown list (copy-pasted in same file!) |
| [botanical_screen.dart:21](file:///c:/Users/neope/horta/lib/features/coordinator/screens/botanical_screen.dart#L21) | Same list, again |

#### 2D — Duplicated `_buildSectionCard` helper method

The [overview_screen.dart:544](file:///c:/Users/neope/horta/lib/features/coordinator/screens/overview_screen.dart#L544) defines a `_buildSectionCard()` method (Card with title + border) that is used 6 times within the file but **duplicated conceptually** in every coordinator screen that builds its own card wrappers inline. This should be a shared `SectionCard` widget.

#### 2E — Inline `_buildEmptyState` methods

Both [task_management_screen.dart:237](file:///c:/Users/neope/horta/lib/features/volunteer/screens/task_management_screen.dart#L237) and [garden_map_screen.dart:865](file:///c:/Users/neope/horta/lib/features/volunteer/screens/garden_map_screen.dart#L865) define their own `_buildEmptyState()` helper instead of using either of the two existing `EmptyState` widgets.

---

### 3. Theming Consistency Violations

#### 3A — `lucide_icons` usage (violates architecture rule)

> [!WARNING]
> **19 files** import `package:lucide_icons/lucide_icons.dart`. The project rule states: *"Strictly use built-in Material Icons. DO NOT use external icon packages like `lucide_icons`."* This is a pervasive violation affecting **every single screen file** plus `core/widgets/empty_state.dart`.

**Files affected:**
All 8 volunteer screens, all 9 coordinator screens, both auth screens, and 1 core widget.

#### 3B — Hardcoded `Colors.*` constants (bypassing theme)

Over **380 instances** of `Colors.green`, `Colors.red`, `Colors.orange`, `Colors.amber`, `Colors.grey`, `Colors.blue`, `Colors.purple`, `Colors.white`, `Colors.teal`, `Colors.cyan`, `Colors.blueGrey`, etc. used directly in screen files instead of going through `ColorScheme` or `AppColorsExtension`.

**Worst offenders:**
| File | Approximate Count |
|------|------------------|
| [profile_screen.dart](file:///c:/Users/neope/horta/lib/features/volunteer/screens/profile_screen.dart) | ~45 |
| [overview_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/overview_screen.dart) | ~30 |
| [garden_map_screen.dart](file:///c:/Users/neope/horta/lib/features/volunteer/screens/garden_map_screen.dart) | ~25 |
| [inventory_screen.dart (volunteer)](file:///c:/Users/neope/horta/lib/features/volunteer/screens/inventory_screen.dart) | ~20 |
| [kpi_card.dart](file:///c:/Users/neope/horta/lib/shared/widgets/kpi_card.dart) | `Colors.green` for trend — ignores theme |
| [form_modal.dart](file:///c:/Users/neope/horta/lib/shared/widgets/form_modal.dart) | `Colors.white` for spinner — breaks dark mode |
| [avatar_circle.dart](file:///c:/Users/neope/horta/lib/shared/widgets/avatar_circle.dart) | `Colors.teal`, `Colors.blue`, `Colors.deepOrange`, `Colors.indigo`, `Colors.white` |

#### 3C — Hardcoded hex color literals in screen files

| File | Colors |
|------|--------|
| [profile_screen.dart](file:///c:/Users/neope/horta/lib/features/volunteer/screens/profile_screen.dart#L636-L653) | 12 hardcoded hex colors for badge chip backgrounds/foregrounds (e.g., `Color(0xFFFDE68A)`, `Color(0xFF052E16)`) |
| [overview_screen.dart](file:///c:/Users/neope/horta/lib/features/coordinator/screens/overview_screen.dart#L700-L702) | Pie chart colors duplicating `AppColors` values as inline hex |
| [login_screen.dart](file:///c:/Users/neope/horta/lib/features/auth/screens/login_screen.dart#L367) | `Color(0xFF8B7355)` — duplicating `AppColors.lightSecondary` |
| [profile_selector_screen.dart](file:///c:/Users/neope/horta/lib/features/auth/screens/profile_selector_screen.dart#L186) | Same `Color(0xFF8B7355)` duplication |

#### 3D — Hardcoded `fontSize` values and inline `TextStyle`

Over **130 instances** of inline `TextStyle(fontSize: N)` in screen files, bypassing `theme.textTheme`. This means font sizes are not consistent, not responsive, and won't respect accessibility settings.

#### 3E — Hardcoded paddings (minor but widespread)

While there's no centralized spacing scale defined, the inconsistency in padding values (mixing `16.0`, `16`, `12`, `20`, `24`, `32`, etc.) across files indicates the absence of a spacing token system.

#### 3F — `AppColors.light*` used in dark mode contexts

| File | Issue |
|------|-------|
| [task_management_screen.dart:245](file:///c:/Users/neope/horta/lib/features/volunteer/screens/task_management_screen.dart#L245) | `AppColors.lightSuccess` — hardcoded light color regardless of theme mode |
| [task_management_screen.dart:493-497](file:///c:/Users/neope/horta/lib/features/volunteer/screens/task_management_screen.dart#L493-L497) | `AppColors.lightDestructive`, `AppColors.lightWarning`, `AppColors.lightSuccess` — all ignoring dark mode |
| [garden_map_screen.dart:876](file:///c:/Users/neope/horta/lib/features/volunteer/screens/garden_map_screen.dart#L876) | `AppColors.lightInfo` — ignoring theme |

---

## Part 2: Refactoring Plan

### Priority 1 — Critical (Correctness & Architecture)

#### [x] P1.1 — Eliminate `lucide_icons` dependency

Replace **all** `LucideIcons.*` references with equivalent `Icons.*` from Material Design. This affects 19 files. After replacement, remove `lucide_icons` from `pubspec.yaml`.

**Estimated scope:** ~230 icon replacements across 19 files.

---

#### [x] P1.2 — Consolidate duplicated `EmptyState` widgets

1. **Delete** [core/widgets/empty_state.dart](file:///c:/Users/neope/horta/lib/core/widgets/empty_state.dart) (the one importing `lucide_icons`)
2. **Enhance** [shared/widgets/empty_state.dart](file:///c:/Users/neope/horta/lib/shared/widgets/empty_state.dart) to support both `action: Widget` and `actionText: String` APIs
3. **Replace** inline `_buildEmptyState()` in `task_management_screen.dart` and `garden_map_screen.dart` with the shared widget
4. **Update** all imports to point to `shared/widgets/empty_state.dart`

---

#### [x] P1.3 — Fix dark-mode-breaking hardcoded colors

Replace all `AppColors.light*` references used in theme-agnostic contexts with proper `Theme.of(context).colorScheme` or `AppColorsExtension` lookups. Critical for:
- `task_management_screen.dart` (3 instances)
- `garden_map_screen.dart` (1 instance)
- `form_modal.dart` (`Colors.white` → `colorScheme.onPrimary`)

---

### Priority 2 — High (DRY & Maintainability)

#### [x] P2.1 — Extract shared helper widgets to `lib/shared/widgets/`

| New Widget | Replaces | Used By |
|-----------|----------|---------|
| `DetailRow` | `_DetailRow` in events_screen + recurring_screen | Events, Recurring, potentially Botanical |
| `SummaryCard` | `_SummaryCard` in users_screen + recurring_screen + notifications_screen | Users, Recurring, Notifications, Overview |
| `SectionCard` | `_buildSectionCard()` in overview_screen | Overview, potentially all coordinator screens |

---

#### [x] P2.2 — Consolidate delete confirmation dialogs

Extend the existing [ConfirmDialog](file:///c:/Users/neope/horta/lib/shared/widgets/confirm_dialog.dart) to support an optional `icon` parameter, then replace all 4 inline `AlertDialog` delete confirmations in:
- `events_screen.dart`
- `botanical_screen.dart`
- `volunteers_screen.dart`
- `inventory_screen.dart` (coordinator)

---

#### [x] P2.3 — Extract hardcoded volunteer lists

Create a centralized `lib/data/seed/volunteer_names.dart` file (or add to existing seed data) containing the volunteer names list. Replace the 3 duplicated `_volunteers` constants in `tasks_screen.dart` (×2) and `botanical_screen.dart`.

---

### Priority 3 — Medium (Performance & Architecture)

#### [x] P3.1 — Break up monolithic `ConsumerWidget` screens

For `CoordinatorOverviewScreen`, `VolunteerDashboardScreen`, and `ProfileScreen`:
1. Convert the top-level screen to a plain `StatelessWidget` (or `ConsumerWidget` watching only essential providers)
2. Extract each major section (KPI grid, charts, activity feed) into its own `ConsumerWidget` that watches only the provider it needs
3. This scopes rebuilds to leaf widgets

**Example for `CoordinatorOverviewScreen`:**
```
overview_screen.dart (Scaffold + layout)
├── _KpiGrid (ConsumerWidget → watches tasksProvider + eventsProvider)
├── _TaskStatusBar (ConsumerWidget → watches tasksProvider)
├── _OccurrencesCard (ConsumerWidget → watches occurrencesProvider)
├── _ProductivityChart (StatelessWidget → static mock data)
├── _VolunteerChart (StatelessWidget → static mock data)
└── _RecentActivity (StatelessWidget → static mock data)
```

---

#### [x] P3.2 — Reduce prop drilling in task/event forms

Convert `_EventFormModal`, `_ItemFormModal`, and similar form widgets from `StatefulWidget` to `ConsumerStatefulWidget` so they can call `ref.read(provider.notifier)` directly, eliminating callback chains.

---

### Priority 4 — Low (Polish)

#### [x] P4.1 — Systematize hardcoded `Colors.*` usage

1. Expand `AppColorsExtension` with semantic tokens: `success`, `warning`, `info`, `danger` (partially done — needs dark-mode-specific values for `success`, `warning`, `info`)
2. Add status-specific color helpers (e.g., `StatusColors.forPriority(priority)`)
3. Incrementally replace `Colors.green`, `Colors.red`, `Colors.orange`, etc. with theme-aware alternatives

> [!NOTE]
> This is the largest change by line count (~380 instances) but lowest risk. It can be done screen-by-screen incrementally.

---

#### [x] P4.2 — Replace inline `TextStyle` with `theme.textTheme`

Replace the ~130 instances of `TextStyle(fontSize: N)` with appropriate `theme.textTheme.labelSmall`, `bodySmall`, `bodyMedium`, etc. This improves accessibility and consistency.

---

#### [x] P4.3 — Define spacing tokens

Create a `lib/core/theme/app_spacing.dart` with constants like:
```dart
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}
```

---

## Summary Statistics

| Category | Finding Count | Severity |
|----------|-------------|----------|
| `lucide_icons` violations | 19 files, ~230 usages | 🔴 Critical |
| Duplicate `EmptyState` classes | 2 classes + 2 inline helpers | 🔴 Critical |
| Dark-mode-breaking hardcoded colors | 5 instances | 🔴 Critical |
| Duplicate helper widgets (`_DetailRow`, `_SummaryCard`) | 6 duplicate classes | 🟡 High |
| Inline delete dialogs (should use `ConfirmDialog`) | 4 screens | 🟡 High |
| Duplicate volunteer lists | 3 locations | 🟡 High |
| Over-scoped ConsumerWidget rebuilds | 3 screens | 🟠 Medium |
| Prop drilling callbacks | 5 form/list widgets | 🟠 Medium |
| Hardcoded `Colors.*` | ~380 instances | 🟢 Low (bulk) |
| Inline `TextStyle(fontSize:)` | ~130 instances | 🟢 Low (bulk) |
| Hardcoded hex colors in screens | ~17 instances | 🟢 Low |

## Verification Plan

### Automated Tests
```bash
flutter analyze
flutter test
```

### Manual Verification
- After each priority batch: hot restart and verify all coordinator + volunteer screens render correctly
- Toggle dark mode to validate color fixes
- Verify no regressions in navigation or form submissions
