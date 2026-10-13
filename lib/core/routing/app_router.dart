import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../analytics/analytics_service.dart';
import '../env.dart';

import '../../features/_shared/providers.dart';
import '../../features/auth/auth_controller.dart';
import '../../features/dashboard/ui/dashboard_screen.dart';
import '../../features/onboarding/data/onboarding_notifier.dart';
import '../../features/payments/data/subscription_status_notifier.dart';
import '../../features/payments/models/subscription_models.dart';
import 'auth_redirect.dart';
import 'generated/manifest.dart';
import 'shell_factory.dart';
import 'standalone_routes.dart';

export 'generated/manifest.dart';

final appRouterInitialLocationProvider = Provider<String?>((ref) => null);

final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.listen<AuthState>(authControllerProvider, (_, _) => refresh.notify());
  ref.listen<OnboardingState>(firstRunProvider, (_, _) => refresh.notify());
  // ponytail: enabledModulesProvider starts with just core modules and
  // fills asynchronously from SharedPreferences; without this listener,
  // valid gated deep links land before the local load resolves and the
  // module guard bounces them to /dashboard.
  ref.listen<Set<String>>(permittedModulesProvider, (_, _) => refresh.notify());
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation:
        ref.watch(appRouterInitialLocationProvider) ?? Routes.dashboard_,
    refreshListenable: refresh,
    redirect: (c, s) => authRedirect(ref, s),
    observers: [
      if (Env.enableAnalytics)
        AnalyticsNavigatorObserver(AnalyticsService.instance),
    ],
    errorBuilder: (context, state) {
      // ponytail: unknown deep links/typos land here instead of popping the
      // navigator off the screen. Bounce to dashboard so the user recovers.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(Routes.dashboard_);
      });
      return const DashboardScreen();
    },
    routes: [
      ...authRoutes,
      buildShell(() {
        final tier = ref
            .read(subscriptionStatusNotifierProvider)
            .valueOrNull
            ?.tier;
        return tier == null || !tier.hasAccess(SubscriptionTier.premium);
      }, routeManifest),
      ...standaloneTopLevelRoutes,
      scanRoute,
      foodBarcodeRoute,
      printingQRScanRoute,
      appearanceRoute,
      syncDiagnosticsRoute,
      adminShellRoute,
      wardrobePublicShareRoute,
      sharedViewRoute,
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _RouterRefreshNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}
