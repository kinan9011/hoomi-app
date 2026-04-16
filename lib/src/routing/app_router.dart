import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/authentication/domain/auth_state.dart';
import '../features/authentication/presentation/auth_controller.dart';
import '../features/authentication/presentation/login_screen.dart';
import '../features/authentication/presentation/register_screen.dart';
import '../features/authentication/presentation/setup_2fa_screen.dart';
import '../features/authentication/presentation/verify_2fa_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/items/presentation/items_list_screen.dart';
import '../features/locations/presentation/locations_tree_screen.dart';
import '../features/settings/presentation/more_menu_screen.dart';
import '../features/settings/presentation/paywall_screen.dart';
import '../features/settings/presentation/custom_server_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);
  final authController = ref.watch(authControllerProvider.notifier);

  return GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: authController,
    redirect: (context, state) {
      // While we are initializing the auth state, stay put.
      if (authState.status == AuthStatus.initial) return null;

      final isLoggedIn = authState.status == AuthStatus.authenticated;
      final isGoingToLogin = state.matchedLocation == '/login';
      final isGoingToRegister = state.matchedLocation == '/register';
      final isGoingToVerify2fa = state.matchedLocation == '/verify-2fa';
      
      // Publicly accessible paths that don't require auth
      final isPublicPath = isGoingToLogin || isGoingToRegister || isGoingToVerify2fa;

      // Special case: Redirect root to dashboard
      if (state.matchedLocation == '/') {
        return '/dashboard';
      }

      // If not logged in and trying to access a protected route, go to login
      if (!isLoggedIn && !isPublicPath) {
        return '/login';
      }

      // If logged in and trying to access auth pages, go to dashboard
      if (isLoggedIn && isPublicPath) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          // Temporarily return just the navigationShell.
          // The actual shell with BottomNavigationBar/NavigationRail will be added in Plan 02.
          return navigationShell;
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/items',
                builder: (context, state) => const ItemsListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/locations',
                builder: (context, state) => const LocationsTreeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                builder: (context, state) => const MoreMenuScreen(),
                routes: [
                  GoRoute(
                    path: 'paywall',
                    builder: (context, state) => const PaywallScreen(),
                  ),
                  GoRoute(
                    path: 'server',
                    builder: (context, state) => const CustomServerScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegistrationScreen(),
      ),
      GoRoute(
        path: '/setup-2fa',
        builder: (context, state) => const Setup2faScreen(),
      ),
      GoRoute(
        path: '/verify-2fa',
        builder: (context, state) => const Verify2faScreen(),
      ),
    ],
  );
});
