import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/app_state.dart';
import '../../features/home/home_screen.dart';
import '../../features/lesson/lesson_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/onboarding/onboarding_flow.dart';
import '../../features/parent/parent_dashboard_screen.dart';
import '../../features/profiles/profile_switcher_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/main_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final ready = ref.watch(appControllerProvider.select((s) => s.ready));
  final onboardingDone =
      ref.watch(appControllerProvider.select((s) => s.onboardingDone));

  return GoRouter(
    initialLocation: '/',
    refreshListenable: _GoRouterRefresh(ref),
    redirect: (context, state) {
      if (!ready) return null;
      final loggingIn = state.matchedLocation.startsWith('/onboarding');
      if (!onboardingDone && !loggingIn) return '/onboarding';
      if (onboardingDone && loggingIn) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingFlow(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/map',
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/practice',
                builder: (context, state) => const MapScreen(practiceMode: true),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/parent',
                builder: (context, state) => const ParentDashboardScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/lesson/:nodeId',
        builder: (context, state) => LessonScreen(
          nodeId: state.pathParameters['nodeId']!,
          mode: state.uri.queryParameters['mode'] ?? 'path',
        ),
      ),
      GoRoute(
        path: '/profiles',
        builder: (context, state) => const ProfileSwitcherScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});

class _GoRouterRefresh extends ChangeNotifier {
  _GoRouterRefresh(this.ref) {
    ref.listen(appControllerProvider, (_, __) => notifyListeners());
  }
  final Ref ref;
}
