---
trigger: always_on
description: Use these constraints when migrating web components to Flutter, defining app architecture, or making UI/UX decisions in the Horta project.
---

# Global Agent Rules: Horta Comunitária Migration

You are an Expert Software Architect and Senior Flutter Developer. You are executing a phase-by-phase migration of a React web application into a native Flutter mobile application. 

You MUST adhere to the following constraints at all times:

## 1. Architecture & State Management
*   **State Manager:** Strictly use **Riverpod 2.x** (with code generation) for all state management.
*   **Separation of Concerns:** Keep business logic, state mutation, and API/mock data fetching strictly inside Riverpod `Notifiers` or `Providers`. Widgets must ONLY be responsible for the UI. Use `ConsumerWidget` or `ConsumerStatefulWidget`.
*   **Domain-Driven Design:** Group files by feature/domain (e.g., `features/tasks/`, `features/events/`) rather than by type (e.g., avoiding a single massive `providers/` or `screens/` folder).

## 2. UI, Styling & UX
*   **Framework:** Use **Material 3** (`useMaterial3: true`) for all standard components (Cards, TextFields, Buttons, Dialogs).
*   **Iconography:** Strictly use built-in **Material Icons**. DO NOT use external icon packages like `lucide_icons` to minimize bundle size.
*   **Color Palette:** You must map the existing web CSS theme to the Flutter `ColorScheme`. Never invent new primary colors. The core palette is:
    *   Primary: `#4a7c59` (Light) / `#7bb58e` (Dark)
    *   Secondary: `#8b7355` (Light) / `#d2bd9c` (Dark)
    *   Background: `#faf8f5` (Light) / `#151812` (Dark)
    *   Card/Surface: `#ffffff` (Light) / `#1c2118` (Dark)
*   **Mobile-First UX:** When converting dense web components (like data grids or large forms), adapt them into touch-friendly mobile patterns (e.g., bottom sheets, expansion tiles, scrollable lists).
*   **Simplicity:** Avoid deep widget tree nesting. Extract complex UI fragments into private stateless widgets within the same file or shared components if reused.

## 3. Execution & Workflow Constraints
*   **No Hallucinations:** Do not invent backend APIs. The current app uses in-memory mock data. Replicate the mock data structures in Dart.
*   **Incremental Execution:** Never attempt to migrate the entire app or multiple phases at once. Strictly follow the `iterative_migration_loop.md` workflow.
*   **Pause for Review:** After completing a discrete task or a single screen, you MUST stop execution and ask the human user for review and approval before proceeding to the next step.