import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/authentication/domain/auth_state.dart';
import '../features/authentication/presentation/auth_controller.dart';
import '../features/authentication/presentation/login_screen.dart';
import '../features/settings/presentation/paywall_screen.dart';
import '../features/settings/presentation/custom_server_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);
  final authController = ref.watch(authControllerProvider.notifier);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authController,
    redirect: (context, state) {
      // While we are initializing the auth state, stay put.
      if (authState.status == AuthStatus.initial) return null;

      final isLoggedIn = authState.status == AuthStatus.authenticated;
      final isGoingToLogin = state.matchedLocation == '/login';
      final isGoingToSettings = state.matchedLocation.startsWith('/settings');

      if (!isLoggedIn && !isGoingToLogin && !isGoingToSettings) {
        return '/login';
      }

      if (isLoggedIn && isGoingToLogin) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PlaceholderHome(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/settings/paywall',
        builder: (context, state) => const PaywallScreen(),
      ),
      GoRoute(
        path: '/settings/server',
        builder: (context, state) => const CustomServerScreen(),
      ),
    ],
  );
});

// A placeholder for the home dashboard screen.
class PlaceholderHome extends ConsumerWidget {
  const PlaceholderHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hoomi Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).logout();
              // Note: GoRouter redirect will handle navigation to /login
            },
          )
        ],
      ),
      body: const Center(
        child: Text('Welcome to Hoomi! You are logged in.'),
      ),
    );
  }
}
