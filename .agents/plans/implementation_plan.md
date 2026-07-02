# React → Flutter Migration Plan: Horta Comunitária

## App Summary

**Horta Comunitária** is a community garden management system with two user roles:

- **Volunteer (Voluntário)**: Sees their personal dashboard, tasks, garden map, inventory, agricultural diary, forum/chat, calendar, and profile with gamification (XP/badges).
- **Coordinator (Coordenador)**: Has a managerial panel with KPI dashboards (with Recharts bar/pie charts), team task management, event management, full inventory control, volunteer management, botanical flow, recurring activities, notifications, and user administration.

The React app uses **mock authentication** (no real backend), **in-memory state** via Context API, and is entirely a front-end prototype with seed data.

---

## 1. Codebase Analysis & Mapping

### 1.1 React Component → Flutter Screen Mapping

| React Component | File | Flutter Equivalent | Complexity |
|---|---|---|---|
| [App.tsx](file:///c:/Users/neope/horta/react/src/app/App.tsx) | Root shell w/ stage routing | `main.dart` + `GoRouter` | S |
| [LoginScreen.tsx](file:///c:/Users/neope/horta/react/src/app/components/LoginScreen.tsx) | Mock login with email/password | `LoginScreen` | S |
| [ProfileSelector.tsx](file:///c:/Users/neope/horta/react/src/app/components/ProfileSelector.tsx) | Role selection cards | `ProfileSelectorScreen` | S |
| [VolunteerShell.tsx](file:///c:/Users/neope/horta/react/src/app/components/VolunteerShell.tsx) | Bottom nav + "More" drawer | `VolunteerShell` (Scaffold + BottomNavigationBar) | M |
| [Dashboard.tsx](file:///c:/Users/neope/horta/react/src/app/components/Dashboard.tsx) | Stats, tasks, events, quick actions | `VolunteerDashboardScreen` | M |
| [TaskManagement.tsx](file:///c:/Users/neope/horta/react/src/app/components/TaskManagement.tsx) | Filtered task list w/ status select | `TaskManagementScreen` | M |
| [GardenMap.tsx](file:///c:/Users/neope/horta/react/src/app/components/GardenMap.tsx) | 12-plot grid w/ images + detail card | `GardenMapScreen` | M |
| [Inventory.tsx](file:///c:/Users/neope/horta/react/src/app/components/Inventory.tsx) | 3-tab inventory (tools/plants/requests) | `InventoryScreen` | L |
| [DiaryForm.tsx](file:///c:/Users/neope/horta/react/src/app/components/DiaryForm.tsx) | 2-tab diary + occurrences w/ modals | `DiaryScreen` | L |
| [Forum.tsx](file:///c:/Users/neope/horta/react/src/app/components/Forum.tsx) | Chat-style message board | `ForumScreen` | M |
| [VolunteerCalendar.tsx](file:///c:/Users/neope/horta/react/src/app/components/VolunteerCalendar.tsx) | Custom calendar grid + event detail | `CalendarScreen` | M |
| [VolunteerProfile.tsx](file:///c:/Users/neope/horta/react/src/app/components/VolunteerProfile.tsx) | Stats, badges, XP, collapsible history | `ProfileScreen` | M |
| [CoordinatorShell.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorShell.tsx) | Sidebar (desktop) + bottom nav (mobile) | `CoordinatorShell` | M |
| [CoordinatorOverview.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorOverview.tsx) | KPIs + charts (Recharts) | `CoordinatorOverviewScreen` | L |
| [CoordinatorTasks.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorTasks.tsx) | Team task management | `CoordinatorTasksScreen` | M |
| [CoordinatorEvents.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorEvents.tsx) | Event CRUD + attendee management | `CoordinatorEventsScreen` | L |
| [CoordinatorInventory.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorInventory.tsx) | Full inventory management w/ requests | `CoordinatorInventoryScreen` | L |
| [CoordinatorVolunteers.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorVolunteers.tsx) | Volunteer profiles + stats | `CoordinatorVolunteersScreen` | M |
| [CoordinatorBotanical.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorBotanical.tsx) | Botanical lifecycle flow | `CoordinatorBotanicalScreen` | M |
| [CoordinatorNotifications.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorNotifications.tsx) | Alert center | `CoordinatorNotificationsScreen` | S |
| [CoordinatorRecurring.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorRecurring.tsx) | Recurring activities management | `CoordinatorRecurringScreen` | M |
| [CoordinatorUsers.tsx](file:///c:/Users/neope/horta/react/src/app/components/coordinator/CoordinatorUsers.tsx) | User administration | `CoordinatorUsersScreen` | M |

### 1.2 State Management Mapping

| React Pattern | Flutter Recommendation | Rationale |
|---|---|---|
| `SharedDataContext` (Context API) with `useState` for occurrences, events, tasks, inventory requests | **Riverpod** (`StateNotifierProvider` / `NotifierProvider`) | Riverpod is the modern, type-safe successor to Provider. It handles dependency injection, reactive state, and is testable. Each entity domain (tasks, events, occurrences, inventory) becomes its own `Notifier`. |
| `ThemeProvider` (next-themes) | Flutter's `ThemeMode` + `ValueNotifier` or Riverpod | Flutter has built-in `ThemeMode.light/dark/system` with `MaterialApp` |
| Local component state (`useState`) | Standard `StatefulWidget` or Riverpod local providers | Flutter `setState()` is the direct equivalent of React `useState` |

> [!IMPORTANT]
> **State Architecture Decision**: I recommend **Riverpod 2.x** (with code generation) as the state management solution. It provides:
> - Compile-time safety
> - Automatic disposal
> - Easy testing with `ProviderContainer`
> - Clean separation of concerns
>
> Alternative: If you prefer less boilerplate and simpler learning curve, **Provider** is also viable but less powerful.

### 1.3 UI Library Mapping

| React (Tailwind/Radix/shadcn) | Flutter Equivalent |
|---|---|
| Tailwind utility classes (colors, spacing, border-radius) | Material 3 `ThemeData` + `ColorScheme` with custom seed colors |
| Radix UI primitives (dialog, accordion, tabs, etc.) | Material 3 widgets: `AlertDialog`, `ExpansionTile`, `TabBar` |
| shadcn/ui `Card`, `Button`, `Badge`, `Input`, `Select` | Material 3 `Card`, `ElevatedButton`/`FilledButton`, custom `Badge`, `TextField`, `DropdownMenu` |
| Framer Motion (page transitions, `AnimatePresence`) | Flutter's built-in `Hero`, `AnimatedSwitcher`, `PageRouteBuilder`, `CurvedAnimation` |
| Recharts (BarChart, PieChart) | **fl_chart** package (most popular Flutter charting lib) |
| Lucide React icons | **lucide_icons** package (direct port available), or `material_icons` |
| `react-day-picker` / custom calendar | **table_calendar** package or custom `GridView` |
| Dark/Light theme toggle | `ThemeMode` toggle built into `MaterialApp` |
| Bottom Sheet / Drawer overlays | Flutter `showModalBottomSheet` / `DraggableScrollableSheet` |
| CSS variables (`--primary`, `--background`, etc.) | `ColorScheme.fromSeed()` customized to match the earthy garden palette |

### 1.4 Theme Mapping

The React app uses a rich earthy palette defined in [theme.css](file:///c:/Users/neope/horta/react/src/styles/theme.css). The Flutter theme will replicate this:

| CSS Token | Light Mode | Dark Mode | Flutter Mapping |
|---|---|---|---|
| `--primary` | `#4a7c59` | `#7bb58e` | `ColorScheme.primary` |
| `--secondary` | `#8b7355` | `#d2bd9c` | `ColorScheme.secondary` |
| `--background` | `#faf8f5` | `#151812` | `ColorScheme.surface` |
| `--card` | `#ffffff` | `#1c2118` | `ColorScheme.surfaceContainerLowest` |
| `--muted-foreground` | `#6b7280` | `#9ba393` | Custom extension |
| `--border` | `#d4cfc7` | `#35402d` | `ColorScheme.outlineVariant` |
| `--destructive` | `#dc2626` | `#ef4444` | `ColorScheme.error` |

---

## 2. Effort Estimation

### 2.1 Module Breakdown (T-Shirt Sizes)

| Module | T-Shirt | Est. Days | Description |
|---|---|---|---|
| **Project Setup & Theming** | S | 1 | Flutter project config, dependencies, light/dark `ThemeData`, Google Fonts |
| **Data Models & State (Riverpod)** | M | 2 | All Dart model classes, Notifiers for each domain, seed data |
| **Auth & Navigation** | S | 1 | Login screen, profile selector, `GoRouter` setup, role-based routing |
| **Volunteer Screens** | L | 4–5 | Dashboard, Tasks, Garden Map, Inventory, Diary, Calendar, Profile, Forum |
| **Coordinator Screens** | L | 4–5 | Overview (w/ charts), Tasks, Events, Inventory, Volunteers, Botanical, Recurring, Notifications, Users |
| **Shell & Navigation UX** | M | 1–2 | Bottom nav bars (both roles), "More" drawer, page transitions, responsive layouts |
| **Shared UI Components** | M | 1–2 | Reusable widgets: StatusBadge, KpiCard, FilterChips, SearchInput, ConfirmDialog, FormModal |
| **Polish & Testing** | M | 1–2 | Animations, edge cases, scroll behaviors, visual QA on Android/iOS |

### 2.2 Total Estimate

| | Optimistic | Realistic | Pessimistic |
|---|---|---|---|
| **Total Days** | 12 | 15 | 18 |

> [!NOTE]
> This is a front-end-only migration (no backend integration). The app uses in-memory mock data, so there is no API layer to build. The complexity comes primarily from the **volume of screens** (23 components) and the **rich UI** (charts, calendar, modals, animated transitions).

---

## 3. Step-by-Step Conversion Plan

### Phase 1: Project Setup & Theming (Day 1)

**Goal**: A running Flutter app with the correct visual identity.

#### [MODIFY] [pubspec.yaml](file:///c:/Users/neope/horta/pubspec.yaml)
- Add dependencies: `flutter_riverpod`, `go_router`, `fl_chart`, `lucide_icons`, `google_fonts`, `cached_network_image`, `intl`
- Configure assets directory

#### [NEW] `lib/core/theme/app_theme.dart`
- Define `lightTheme` and `darkTheme` with the exact earthy color palette from [theme.css](file:///c:/Users/neope/horta/react/src/styles/theme.css)
- Custom `ThemeExtension` for tokens not covered by Material 3 (muted, accent, chart colors)
- Typography using Google Fonts (Inter or Nunito for readability)

#### [NEW] `lib/core/theme/app_colors.dart`
- Static color constants matching the CSS variables

#### [MODIFY] [main.dart](file:///c:/Users/neope/horta/lib/main.dart)
- Replace demo app with `ProviderScope` → `MaterialApp.router` with theme toggle support

---

### Phase 2: Data Models & State Management (Days 2–3)

**Goal**: All domain models and Riverpod state are in place, with seed data.

#### [NEW] `lib/data/models/`
- `occurrence.dart` — `SharedOccurrence` with enums `OccurrenceType`, `Severity`
- `event.dart` — `SharedEvent` with enum `EventType`
- `task.dart` — `SharedTask` with enums `TaskStatus`, `TaskPriority`
- `inventory_request.dart` — `SharedInventoryRequest` with enum `ReqStatus`
- `tool.dart`, `plant.dart` — inventory item models
- `user.dart` — mock user model with role

#### [NEW] `lib/data/seed/`
- `seed_data.dart` — all initial data from [SharedDataContext.tsx](file:///c:/Users/neope/horta/react/src/app/store/SharedDataContext.tsx) (occurrences, events, tasks, inventory requests, tools, plants, diary entries, forum messages)

#### [NEW] `lib/data/providers/`
- `occurrences_provider.dart` — `Notifier<List<SharedOccurrence>>` with add/update/delete
- `events_provider.dart` — `Notifier<List<SharedEvent>>` with add/update/delete/toggleAttendance
- `tasks_provider.dart` — `Notifier<List<SharedTask>>` with add/update/delete
- `inventory_requests_provider.dart` — `Notifier<List<SharedInventoryRequest>>` with add/update/delete
- `auth_provider.dart` — simple state holding current user, role, logged-in status
- `theme_provider.dart` — `StateProvider<ThemeMode>`

---

### Phase 3: Auth Flow & Routing (Day 3)

**Goal**: Login → Profile selection → App shell routing works end-to-end.

#### [NEW] `lib/core/router/app_router.dart`
- `GoRouter` with routes:
  - `/login` → `LoginScreen`
  - `/profile-select` → `ProfileSelectorScreen`
  - `/volunteer/*` → `VolunteerShell` (with nested routes for each tab)
  - `/coordinator/*` → `CoordinatorShell` (with nested routes)
- Redirect logic based on auth state

#### [NEW] `lib/features/auth/screens/login_screen.dart`
- Email/password form with mock validation
- Quick access buttons for demo users
- Animated logo + form with fade-in

#### [NEW] `lib/features/auth/screens/profile_selector_screen.dart`
- Two role cards (Volunteer / Coordinator) with feature lists
- Navigation to appropriate shell on selection

---

### Phase 4: Shared UI Components (Days 3–4)

**Goal**: Reusable widget library for consistent look across all screens.

#### [NEW] `lib/shared/widgets/`
- `status_badge.dart` — colored badge (replaces Tailwind `bg-*` + `text-*` pill pattern)
- `kpi_card.dart` — stat card with icon, value, label, trend
- `search_input.dart` — search field with icon
- `filter_chips.dart` — horizontal scrollable chip bar
- `confirm_dialog.dart` — reusable AlertDialog
- `form_modal.dart` — bottom sheet modal for create/edit flows
- `section_header.dart` — title + "Ver todas →" link pattern
- `empty_state.dart` — centered icon + text for empty lists
- `avatar_circle.dart` — initials avatar with deterministic color

---

### Phase 5: Volunteer Screens (Days 5–9)

**Goal**: All 8 volunteer views fully functional.

#### [NEW] `lib/features/volunteer/shell/volunteer_shell.dart`
- `Scaffold` with `BottomNavigationBar` (5 tabs + "Mais" overflow)
- "More" overlay as `showModalBottomSheet`
- Animated page transitions between views

#### [NEW] `lib/features/volunteer/screens/`
- `dashboard_screen.dart` — Summary strip (3 stat cards), active alerts, task list, upcoming events, quick action grid
- `task_management_screen.dart` — Filter chips, search, task cards with status dropdown
- `garden_map_screen.dart` — Grid of plot cards with `CachedNetworkImage`, status overlay, detail bottom sheet with occurrence alerts
- `inventory_screen.dart` — 3-tab layout (`TabBar`), tool/plant lists, request form bottom sheet, cancel confirmation dialog
- `diary_screen.dart` — 2-tab layout (diary entries + occurrences), search/filter, CRUD modals for both tabs
- `forum_screen.dart` — Message list with avatars, like/reply actions, input bar with send button
- `calendar_screen.dart` — Custom calendar grid (or `table_calendar`), event detail card, attendance toggle
- `profile_screen.dart` — Header with XP/title, stats grid, completion rate bar, badges, collapsible task/occurrence history

---

### Phase 6: Coordinator Screens (Days 9–14)

**Goal**: All 10 coordinator views fully functional.

#### [NEW] `lib/features/coordinator/shell/coordinator_shell.dart`
- `Scaffold` with `BottomNavigationBar` (4 primary tabs + "Mais")
- Section header with title/subtitle
- Animated content switching

#### [NEW] `lib/features/coordinator/screens/`
- `overview_screen.dart` — KPI cards (8), task status bar with stacked progress, occurrence alerts widget, **fl_chart** `BarChart` + `PieChart`, recent activity feed
- `tasks_screen.dart` — Full team task management (all volunteers), filters, assignment
- `events_screen.dart` — Event CRUD with date/time pickers, attendee management, capacity tracking
- `inventory_screen.dart` — Full inventory management with request approval/denial workflow
- `volunteers_screen.dart` — Volunteer list with participation stats and history
- `botanical_screen.dart` — Plot lifecycle stages visualization
- `recurring_screen.dart` — Recurring activity scheduling and tracking
- `notifications_screen.dart` — Alert center with categorized notifications
- `users_screen.dart` — User account management with role assignment
- `forum_screen.dart` — Reuses the shared `ForumScreen` widget in embedded mode

---

## Verification Plan

### Build Verification
```bash
flutter analyze
flutter build apk --debug
flutter build ios --no-codesign  # (on macOS)
```

### Manual Verification
- Run on Android emulator and iOS simulator
- Test complete flows:
  - Login with both mock users
  - Navigate all volunteer screens
  - Navigate all coordinator screens
  - Switch between profiles
  - Toggle dark/light theme
  - CRUD operations on tasks, events, occurrences, inventory requests
  - Calendar interaction and event attendance
  - Forum message sending
  - Search and filter functionality on all list screens

### Visual QA
- Compare Flutter screens against React app screenshots
- Verify color palette matches in both light and dark modes
- Check animations and transitions feel native

---

## Open Questions

> [!IMPORTANT]
> **1. State Management Choice**: I recommend **Riverpod** (modern, type-safe, testable). Would you prefer **Provider** (simpler, more widespread) or **Bloc** (more structured, event-driven) instead?

> [!IMPORTANT]
> **2. Icon Package**: The React app uses Lucide icons. Flutter has a `lucide_icons` package, but it adds bundle size. Should I use it for 1:1 parity, or map to Material Icons (smaller bundle, but some icons differ)?

> [!IMPORTANT]
> **3. Charting Library**: The Coordinator Overview uses bar and pie charts (Recharts). I recommend `fl_chart` for Flutter. Is this acceptable, or do you have a preference?

> [!IMPORTANT]
> **4. Execution Strategy**: This is a large migration (~23 screens). Should I:
> - **(A)** Build all phases sequentially in one continuous session
> - **(B)** Build phase-by-phase with review checkpoints after each phase
> - **(C)** Start with the Volunteer flow only, ship it, then do Coordinator as a follow-up

> [!NOTE]
> **5. Existing Flutter Code**: The current [main.dart](file:///c:/Users/neope/horta/lib/main.dart) is the default Flutter counter app. I will **replace it entirely** with the new app architecture. The existing `pubspec.yaml` and project structure will be preserved and extended.

---

## 4. Coordinator Tasks Screen Refactor (Completed)

*(Plan approved and implemented)*

---

## 5. Coordinator Events Screen Plan (Completed)

*(Plan approved and implemented)*

---

## 6. Coordinator Inventory Screen Plan (Completed)

*(Plan approved and implemented)*

---

## 7. Coordinator Volunteers Screen Plan (Completed)

*(Plan approved and implemented)*

---

## 8. Coordinator Botanical Screen Plan (Completed)

*(Plan approved and implemented)*

---

## 9. Coordinator Recurring Screen Plan (Completed)

*(Plan approved and implemented)*

---

## 10. Coordinator Notifications Screen Plan

**Goal**: Implement `notifications_screen.dart` to display alerts, occurrences, and system notifications for the coordinator.

### Proposed Changes

#### [NEW] `lib/features/coordinator/screens/notifications_screen.dart`
- **UI/UX Components**:
  - Summary cards at the top for Urgente, Atenção, Informativo.
  - A banner showing unresolved occurrences reported by volunteers.
  - Filter toggle (Pendentes vs Resolvidos).
  - A "Resolver todos" button.
  - A list of notifications with color-coded borders (Red for urgent, Amber for warning, Blue for info).
  - Each notification card will have: Title, description, category icon, time, status badge, and a "Resolver" button.
- **State Management**:
  - Combine static mock notifications (defined in a provider) with unresolved `occurrences` from `occurrences_provider.dart`.
  - Allow resolving occurrences via `updateOccurrence`.

#### [NEW] `lib/data/models/static_notification.dart`
- Data model representing a system notification: `id`, `level` (urgent, warning, info), `title`, `description`, `time`, `category`, `resolved`.

#### [NEW] `lib/data/providers/notifications_provider.dart`
- Riverpod Notifier holding the mock list of `StaticNotification` items and logic to resolve/remove them.

#### [MODIFY] `lib/core/router/app_router.dart`
- Create route for `/coordinator/notifications` pointing to `CoordinatorNotificationsScreen`.


### Proposed Changes

#### [NEW] `lib/features/coordinator/screens/botanical_screen.dart`
- **UI/UX Components**:
  - Filter by stage pills using `status_badge.dart` or custom themed buttons.
  - Grid layout with:
    1. **Mini Map (Mapa dos Canteiros)**: Visual grid representing plots. Clicking highlights a plot.
    2. **Detail Card (Detalhes do Canteiro)**: Detailed info of the selected plot, showing its current stage pipeline, progress bar, planted date, estimated harvest, volunteer responsible, and notes. Includes edit and delete buttons.
    3. **List View (Ciclos)**: A scrollable list of all plots currently filtered, showing a condensed view.
  - Floating Action Button (FAB) or prominent "Novo Canteiro" button for creating new plot cycles.
  - Modal/Bottom Sheet for Add/Edit cycle with form fields (Canteiro, Planta, Estágio, Responsável, Data Plantio, Colheita Prevista, Progresso, Observações).
  - Confirmation dialog for delete actions.
- **State Management**:
  - Use a new provider `botanical_provider.dart` to manage the list of `PlotCycle` models and their state.

#### [MODIFY] [app_router.dart](file:///c:/Users/neope/horta/lib/core/router/app_router.dart)
- Replace the placeholder route for `/coordinator/botanical` with the newly created `CoordinatorBotanicalScreen`.

#### [NEW] `lib/data/models/plot_cycle.dart`
- Data model representing a plot cycle with fields: `id`, `plot`, `plant`, `stage`, `plantedDate`, `estimatedHarvest`, `progress`, `volunteer`, `notes`.

#### [NEW] `lib/data/providers/botanical_provider.dart`
- Riverpod Notifier holding the `List<PlotCycle>` mock data based on the React initial cycles.

