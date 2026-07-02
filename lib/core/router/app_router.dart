import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/profile_selector_screen.dart';
import '../../features/volunteer/shell/volunteer_shell.dart';
import '../../features/volunteer/screens/dashboard_screen.dart';
import '../../features/volunteer/screens/task_management_screen.dart';
import '../../features/volunteer/screens/garden_map_screen.dart';
import '../../features/volunteer/screens/inventory_screen.dart';
import '../../features/volunteer/screens/diary_screen.dart';
import '../../features/volunteer/screens/forum_screen.dart';
import '../../features/volunteer/screens/calendar_screen.dart';
import '../../features/volunteer/screens/profile_screen.dart';
import '../../data/providers/auth_provider.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = authState != null;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn) {
        return isLoggingIn ? null : '/login';
      }

      if (isLoggingIn) {
        return '/profile-select';
      }

      if (state.matchedLocation == '/volunteer') {
        return '/volunteer/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/profile-select',
        builder: (context, state) => const ProfileSelectorScreen(),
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
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Coordinator Shell Placeholder')),
        ),
      ),
    ],
  );
}
