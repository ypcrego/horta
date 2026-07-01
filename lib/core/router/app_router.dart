import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/profile_selector_screen.dart';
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

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/profile-select',
        builder: (context, state) => const ProfileSelectorScreen(),
      ),
      // Placeholders for shells (Phase 5 and 6)
      GoRoute(
        path: '/volunteer',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Volunteer Shell Placeholder')),
        ),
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
