import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/garden_selector_screen.dart';
import '../../features/volunteer/shell/volunteer_shell.dart';
import '../../features/volunteer/screens/dashboard_screen.dart';
import '../../features/volunteer/screens/task_management_screen.dart';
import '../../features/volunteer/screens/garden_map_screen.dart';
import '../../features/volunteer/screens/inventory_screen.dart';
import '../../features/volunteer/screens/diary_screen.dart';
import '../../features/volunteer/screens/forum_screen.dart';
import '../../features/volunteer/screens/calendar_screen.dart';
import '../../features/volunteer/screens/profile_screen.dart';
import '../../features/coordinator/shell/coordinator_shell.dart';
import '../../features/coordinator/screens/overview_screen.dart';
import '../../features/coordinator/screens/tasks_screen.dart';
import '../../features/coordinator/screens/events_screen.dart';
import '../../features/coordinator/screens/inventory_screen.dart';
import '../../features/coordinator/screens/volunteers_screen.dart';
import '../../features/coordinator/screens/botanical_screen.dart';
import '../../features/coordinator/screens/recurring_screen.dart';
import '../../features/coordinator/screens/notifications_screen.dart';
import '../../features/coordinator/screens/users_screen.dart';
import '../../data/providers/auth_provider.dart';
import '../../data/providers/active_garden_provider.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      final activeGardenId = ref.read(activeGardenProvider);

      final isLoggedIn = authState.value != null;
      final isLoggingIn = state.matchedLocation == '/login';
      final hasSelectedGarden = activeGardenId != null;
      final isSelectingGarden = state.matchedLocation == '/garden-select';

      if (!isLoggedIn) {
        return isLoggingIn ? null : '/login';
      }

      if (!hasSelectedGarden) {
        return isSelectingGarden ? null : '/garden-select';
      }

      if (isLoggingIn || isSelectingGarden) {
        // If logged in and has garden, but trying to access login/select, redirect to appropriate shell
        // We will default to volunteer here, but ideally we route based on their role in the selected garden.
        // For now, let them proceed. If they just logged in, they should go to /volunteer or /coordinator
        // The garden selector screen redirects them appropriately on selection.
        return '/volunteer'; 
      }

      if (state.matchedLocation == '/volunteer') {
        return '/volunteer/dashboard';
      }

      if (state.matchedLocation == '/coordinator') {
        return '/coordinator/overview';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) => '/login',
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/garden-select',
        builder: (context, state) => const GardenSelectorScreen(),
      ),
      GoRoute(
        path: '/volunteer',
        redirect: (context, state) => '/volunteer/dashboard',
      ),
      // Placeholders for shells (Phase 5 and 6)
      // Volunteer Shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return VolunteerShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/volunteer/dashboard',
                builder: (context, state) => const VolunteerDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/volunteer/tasks',
                builder: (context, state) => const TaskManagementScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/volunteer/garden',
                builder: (context, state) => const GardenMapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/volunteer/inventory',
                builder: (context, state) => const InventoryScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/volunteer/diary',
        builder: (context, state) => const DiaryScreen(),
      ),
      GoRoute(
        path: '/volunteer/forum',
        builder: (context, state) => const ForumScreen(),
      ),
      GoRoute(
        path: '/volunteer/calendar',
        builder: (context, state) => const CalendarScreen(),
      ),
      GoRoute(
        path: '/volunteer/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/coordinator',
        redirect: (context, state) => '/coordinator/overview',
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return CoordinatorShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/coordinator/overview',
                builder: (context, state) => const CoordinatorOverviewScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/coordinator/tasks',
                builder: (context, state) => const CoordinatorTasksScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/coordinator/events',
                builder: (context, state) => const CoordinatorEventsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/coordinator/forum',
                builder: (context, state) => const ForumScreen(),
              ),
            ],
          ),
        ],
      ),
      // Additional Coordinator routes outside the bottom nav tabs, accessible via "Mais"
      GoRoute(
        path: '/coordinator/inventory',
        builder: (context, state) => const CoordinatorInventoryScreen(),
      ),
      GoRoute(
        path: '/coordinator/recurring',
        builder: (context, state) => const CoordinatorRecurringScreen(),
      ),
      GoRoute(
        path: '/coordinator/volunteers',
        builder: (context, state) => const CoordinatorVolunteersScreen(),
      ),
      GoRoute(
        path: '/coordinator/botanical',
        builder: (context, state) => const CoordinatorBotanicalScreen(),
      ),
      GoRoute(
        path: '/coordinator/notifications',
        builder: (context, state) => const CoordinatorNotificationsScreen(),
      ),
      GoRoute(
        path: '/coordinator/users',
        builder: (context, state) => const CoordinatorUsersScreen(),
      ),
    ],
  );

  ref.listen(authProvider, (_, __) => router.refresh());
  ref.listen(activeGardenProvider, (_, __) => router.refresh());

  return router;
}
