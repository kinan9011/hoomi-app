import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../analytics/analytics_service.dart';
import '../env.dart';

import '../../features/admin/ui/admin_ai_screen.dart';
import '../../features/admin/ui/admin_auth_screen.dart';
import '../../features/admin/ui/admin_instance_settings_screen.dart';
import '../../features/admin/ui/admin_mcp_config_screen.dart';
import '../../features/admin/ui/admin_support_links_screen.dart';
import '../../features/admin/ui/admin_backup_screen.dart';
import '../../features/admin/ui/admin_branding_screen.dart';
import '../../features/admin/ui/admin_collections_screen.dart';
import '../../features/admin/ui/admin_landing_page_screen.dart';
import '../../features/admin/ui/admin_modules_screen.dart';
import '../../features/admin/ui/admin_shell.dart';
import '../../features/admin/ui/admin_subscriptions_screen.dart';
import '../../features/admin/ui/admin_unblock_screen.dart';
import '../../features/admin/ui/admin_users_screen.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/onboarding/data/onboarding_notifier.dart';
import '../../features/onboarding/ui/onboarding_screen.dart';
import '../../features/onboarding/ui/splash_screen.dart';
import '../../features/auth/ui/blocked_screen.dart';
import '../../features/auth/ui/forgot_password_screen.dart';
import '../../features/auth/ui/login_screen.dart';
import '../../features/auth/ui/register_screen.dart';
import '../../features/auth/ui/two_factor_screen.dart';
import '../../features/dashboard/ui/dashboard_screen.dart';
import '../../features/shared/ui/shared_item_viewer_screen.dart';
import '../../features/scanner/ui/scanner_screen.dart';
import '../../features/food/ui/food_barcode_scan_screen.dart';
import '../../features/payments/data/subscription_status_notifier.dart';
import '../../features/payments/models/subscription_models.dart';
import 'generated/manifest.dart';
import 'screen_factories.dart';
import 'shell_factory.dart';

export 'generated/manifest.dart';

final appRouterInitialLocationProvider = Provider<String?>((ref) => null);

final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.listen<AuthState>(authControllerProvider, (previous, next) {
    refresh.notify();
  });
  ref.listen<OnboardingState>(firstRunProvider, (prev, next) {
    refresh.notify();
  });
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation:
        ref.watch(appRouterInitialLocationProvider) ?? Routes.dashboard_,
    refreshListenable: refresh,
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
    redirect: (context, state) {
      final currentLocation = state.uri.path;
      // Public routes — no auth required; bypass all redirect logic
      if (currentLocation.startsWith('/shared')) return null;

      final auth = ref.read(authControllerProvider);
      final isProtected = _isProtectedPath(currentLocation);
      final redirectTarget = _sanitizeRestoreTarget(
        state.uri.queryParameters['from'],
      );

      if (auth.status == AuthStatus.checkingSession &&
          currentLocation != Routes.loading_) {
        final from = Uri.encodeComponent(state.uri.toString());
        return '${Routes.loading_}?from=$from';
      }

      if (auth.status == AuthStatus.twoFactorRequired &&
          currentLocation != Routes.verifyTwoFactor_) {
        return Routes.verifyTwoFactor_;
      }

      if (auth.status == AuthStatus.blocked &&
          currentLocation != Routes.blocked_) {
        return Routes.blocked_;
      }

      if (auth.status == AuthStatus.authenticated) {
        if (currentLocation.startsWith('/admin') &&
            auth.user?.isSuperuser != true) {
          return Routes.dashboard_;
        }
        if (_authOnlyPaths.contains(currentLocation) ||
            currentLocation == Routes.loading_) {
          return redirectTarget ?? Routes.dashboard_;
        }
      }

      if (auth.status == AuthStatus.unauthenticated ||
          auth.status == AuthStatus.failure) {
        // First-run check: redirect to /onboarding only after prefs have loaded.
        final onboardingState = ref.read(firstRunProvider);
        if (!onboardingState.isLoading && onboardingState.isFirstRun) {
          if (currentLocation == Routes.onboarding_) {
            return null; // already there
          }
          return Routes.onboarding_;
        }

        // Onboarding just completed — send to login.
        if (currentLocation == Routes.onboarding_) {
          return Routes.login_;
        }

        if (currentLocation == Routes.loading_ && redirectTarget != null) {
          final from = Uri.encodeComponent(redirectTarget);
          return '${Routes.login_}?from=$from';
        }
        if (isProtected) {
          final from = Uri.encodeComponent(state.uri.toString());
          return '${Routes.login_}?from=$from';
        }
        if (currentLocation == Routes.loading_) {
          return Routes.login_;
        }
      }

      if (auth.status == AuthStatus.authenticating) {
        return null;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: Routes.loading_,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.login_,
        builder: (context, state) => LoginScreen(
          onCreateAccount: () => context.go(Routes.register_),
          onResetPassword: () => context.push(Routes.forgotPassword_),
        ),
      ),
      GoRoute(
        path: Routes.register_,
        builder: (context, state) =>
            RegisterScreen(onSignIn: () => context.go(Routes.login_)),
      ),
      GoRoute(
        path: Routes.verifyTwoFactor_,
        builder: (context, state) => const TwoFactorScreen(),
      ),
      GoRoute(
        path: Routes.forgotPassword_,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: Routes.blocked_,
        builder: (context, state) => const BlockedScreen(),
      ),
      GoRoute(
        path: Routes.onboarding_,
        builder: (context, state) => const OnboardingScreen(),
      ),
      buildShell(
        () {
          final tier = ref
              .read(subscriptionStatusNotifierProvider)
              .valueOrNull
              ?.tier;
          return tier == null ||
              !tier.hasAccess(SubscriptionTier.premium);
        },
        routeManifest,
      ),
      // Standalone siblings — previously wired inside the dashboard branch
      // before Task 10 extracted each primary root into its own shell branch.
      GoRoute(
        path: Routes.expensesWallets_,
        builder: (c, s) => screenFactories['expensesWallets']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) => screenFactories['expensesWalletCreate']!(c, s),
          ),
          GoRoute(
            path: ':id',
            builder: (c, s) => screenFactories['expensesWalletDetail']!(c, s),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (c, s) => screenFactories['expensesWalletEdit']!(c, s),
              ),
              GoRoute(
                path: 'transactions',
                builder: (c, s) =>
                    screenFactories['expensesWalletTransactions']!(c, s),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.expensesCategories_,
        builder: (c, s) => screenFactories['expensesCategories']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) => screenFactories['expensesCategoryCreate']!(c, s),
          ),
          GoRoute(
            path: ':id/edit',
            builder: (c, s) => screenFactories['expensesCategoryEdit']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: Routes.expensesTransactionsList_,
        redirect: (context, state) {
          final tier = ref
              .read(subscriptionStatusNotifierProvider)
              .valueOrNull
              ?.tier;
          if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
            return Routes.billingRoot_;
          }
          return null;
        },
        builder: (c, s) => screenFactories['expensesTransactionsList']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) =>
                screenFactories['expensesTransactionCreate']!(c, s),
          ),
          GoRoute(
            path: ':txId',
            builder: (c, s) =>
                screenFactories['expensesTransactionDetail']!(c, s),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (c, s) =>
                    screenFactories['expensesTransactionEdit']!(c, s),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.expensesBudgets_,
        builder: (c, s) => screenFactories['expensesBudgets']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) => screenFactories['expensesBudgetCreate']!(c, s),
          ),
          GoRoute(
            path: 'categories/reorder',
            builder: (c, s) =>
                screenFactories['expensesBudgetCategoriesReorder']!(c, s),
          ),
          GoRoute(
            path: ':budgetId',
            builder: (c, s) => screenFactories['expensesBudgetDetail']!(c, s),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (c, s) =>
                    screenFactories['expensesBudgetEdit']!(c, s),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.expensesTags_,
        builder: (c, s) => screenFactories['expensesTags']!(c, s),
        routes: [
          GoRoute(
            path: 'groups',
            builder: (c, s) => screenFactories['expensesTagGroups']!(c, s),
            routes: [
              GoRoute(
                path: ':groupId',
                builder: (c, s) =>
                    screenFactories['expensesTagGroupDetail']!(c, s),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/expenses/templates',
        builder: (c, s) => screenFactories['expensesTemplates']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) => screenFactories['expensesTemplateCreate']!(c, s),
          ),
          GoRoute(
            path: ':templateId/edit',
            builder: (c, s) => screenFactories['expensesTemplateEdit']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: Routes.expensesExchangeRates_,
        builder: (c, s) => screenFactories['expensesExchangeRates']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesImport_,
        builder: (c, s) => screenFactories['expensesImport']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesStatistics_,
        builder: (c, s) => screenFactories['expensesStatistics']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesFormat_,
        builder: (c, s) => screenFactories['expensesFormat']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesMcp_,
        builder: (c, s) => screenFactories['expensesMcp']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesMap_,
        builder: (c, s) => screenFactories['expensesMap']!(c, s),
      ),
      GoRoute(
        path: Routes.expensesExplorers_,
        builder: (c, s) => screenFactories['expensesExplorers']!(c, s),
        routes: [
          GoRoute(
            path: 'create',
            builder: (c, s) =>
                screenFactories['expensesExplorerCreate']!(c, s),
          ),
          GoRoute(
            path: ':explorerId/edit',
            builder: (c, s) =>
                screenFactories['expensesExplorerEdit']!(c, s),
          ),
          GoRoute(
            path: ':explorerId/results',
            builder: (c, s) =>
                screenFactories['expensesExplorerResults']!(c, s),
          ),
        ],
      ),
      // Recurring rules / debts / events / fx-transfer removed in Phase 101 (no backend support).
      GoRoute(
        path: Routes.billingRoot_,
        builder: (c, s) => screenFactories['billingRoot']!(c, s),
        routes: [
          GoRoute(
            path: 'self-host-purchase',
            builder: (c, s) =>
                screenFactories['billingSelfHostPurchase']!(c, s),
          ),
        ],
      ),
      // Subscriptions module aliases (legacy paths → real /subscription-tracker routes)
      GoRoute(
        path: Routes.subscriptionsLegacy_,
        redirect: (context, state) => Routes.subscriptionTrackerRoot_,
      ),
      GoRoute(
        path: Routes.subscriptionsAllLegacy_,
        redirect: (context, state) => Routes.subscriptionTrackerAll_,
      ),
      GoRoute(
        path: Routes.subscriptionsExpensesLegacy_,
        redirect: (context, state) => Routes.subscriptionTrackerExpenses_,
      ),
      GoRoute(
        path: Routes.notifications_,
        builder: (c, s) => screenFactories['notifications']!(c, s),
        routes: [
          GoRoute(
            path: 'preferences',
            builder: (c, s) =>
                screenFactories['notificationsPreferences']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: Routes.maintenance_,
        builder: (c, s) => screenFactories['maintenance']!(c, s),
      ),
      GoRoute(
        path: Routes.templatesRoot_,
        builder: (c, s) => screenFactories['templatesRoot']!(c, s),
        routes: [
          GoRoute(
            path: ':id',
            builder: (c, s) => screenFactories['templateDetail']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: Routes.calendar_,
        builder: (c, s) => screenFactories['calendar']!(c, s),
      ),
      GoRoute(
        path: Routes.reports_,
        builder: (c, s) => screenFactories['reports']!(c, s),
      ),
      GoRoute(
        path: Routes.apiKeys_,
        builder: (c, s) => screenFactories['apiKeys']!(c, s),
      ),
      GoRoute(
        path: Routes.profileRoot_,
        builder: (c, s) => screenFactories['profileRoot']!(c, s),
        routes: [
          GoRoute(
            path: 'security',
            builder: (c, s) => screenFactories['profileSecurity']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: Routes.scan_,
        builder: (context, state) => const ScannerScreen(),
      ),
      // Barcode scan for food — registered at root navigator so it covers
      // the full screen without the bottom nav bar (mirrors Routes.scan_).
      GoRoute(
        path: Routes.foodBarcodeScan_,
        builder: (c, s) => const FoodBarcodeScanScreen(),
      ),
      GoRoute(
        path: Routes.appearance_,
        builder: (c, s) => screenFactories['appearance']!(c, s),
      ),
      ShellRoute(
        builder: (context, state, child) => AdminShell(child: child),
        routes: [
          GoRoute(
            path: Routes.admin_,
            builder: (context, state) => const AdminUsersScreen(),
          ),
          GoRoute(
            path: Routes.adminUsers_,
            builder: (context, state) => const AdminUsersScreen(),
          ),
          GoRoute(
            path: Routes.adminUnblockRequests_,
            builder: (context, state) => const AdminUnblockScreen(),
          ),
          GoRoute(
            path: Routes.adminSubscriptions_,
            builder: (context, state) => const AdminSubscriptionsScreen(),
          ),
          GoRoute(
            path: Routes.adminCollections_,
            builder: (context, state) => const AdminCollectionsScreen(),
          ),
          GoRoute(
            path: Routes.adminBranding_,
            builder: (context, state) => const AdminBrandingScreen(),
          ),
          GoRoute(
            path: Routes.adminLandingPage_,
            builder: (context, state) => const AdminLandingPageScreen(),
          ),
          GoRoute(
            path: Routes.adminAuth_,
            builder: (context, state) => const AdminAuthScreen(),
          ),
          GoRoute(
            path: Routes.adminAi_,
            builder: (context, state) => const AdminAiScreen(),
          ),
          GoRoute(
            path: Routes.adminBackup_,
            builder: (context, state) => const AdminBackupScreen(),
          ),
          GoRoute(
            path: Routes.adminModules_,
            builder: (context, state) => const AdminModulesScreen(),
          ),
          GoRoute(
            path: Routes.adminSupportLinks_,
            builder: (context, state) => const AdminSupportLinksScreen(),
          ),
          GoRoute(
            path: Routes.adminInstanceSettings_,
            builder: (context, state) => const AdminInstanceSettingsScreen(),
          ),
          GoRoute(
            path: Routes.adminMcpConfig_,
            builder: (context, state) => const AdminMcpConfigScreen(),
          ),
        ],
      ),
      // Public shared-item viewer — outside auth shell, no login required
      GoRoute(
        path: '${Routes.sharedView_}/:token',
        builder: (context, state) =>
            SharedItemViewerScreen(token: state.pathParameters['token']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});


class _RouterRefreshNotifier extends ChangeNotifier {
  void notify() {
    notifyListeners();
  }
}

const _authOnlyPaths = <String>{
  Routes.login_,
  Routes.register_,
  Routes.verifyTwoFactor_,
  Routes.forgotPassword_,
  Routes.blocked_,
};

const _protectedPaths = <String>{
  Routes.dashboard_,
  Routes.items_,
  Routes.locations_,
  Routes.scan_,
  Routes.profileRoot_,
  Routes.profileSecurity_,
  Routes.settings_,
  Routes.settingsEditProfile_,
  Routes.settingsChangePassword_,
  Routes.settingsAbout_,
  Routes.settingsCollection_,
  Routes.settingsMembers_,
  Routes.settingsInvites_,
  Routes.pantryRoot_,
  Routes.pantryFood_,
  Routes.pantryFoodNew_,
  Routes.pantryFoodCategories_,
  Routes.pantrySupplies_,
  Routes.pantrySuppliesNew_,
  Routes.pantrySuppliesCategories_,
  Routes.shoppingRoot_,
  Routes.shoppingNew_,
  Routes.shoppingStores_,
  Routes.shoppingStoreNew_,
  Routes.shoppingTemplates_,
  Routes.shoppingAnalytics_,
  Routes.recipesRoot_,
  Routes.recipesNew_,
  Routes.recipesCategories_,
  Routes.recipesTags_,
  Routes.recipesMealPlan_,
  Routes.printingRoot_,
  Routes.printingPrinters_,
  Routes.expensesWallets_,
  Routes.expensesWalletCreate_,
  Routes.expensesCategories_,
  Routes.expensesCategoryCreate_,
  Routes.expensesTags_,
  Routes.expensesTagGroups_,
  '/expenses/templates',
  Routes.expensesExchangeRates_,
  Routes.expensesImport_,
  Routes.expensesStatistics_,
  Routes.expensesExplorers_,
  Routes.utilitiesRoot_,
  Routes.metersCreate_,
  '/utilities/meters',
  Routes.subscriptionTrackerRoot_,
  Routes.subscriptionTrackerAll_,
  Routes.subscriptionTrackerCreate_,
  Routes.subscriptionTrackerExpenses_,
  Routes.subscriptionTrackerCalendar_,
  Routes.subscriptionTrackerBudgets_,
  Routes.subscriptionTrackerImport_,
  Routes.subscriptionsLegacy_,
  Routes.subscriptionsAllLegacy_,
  Routes.subscriptionsExpensesLegacy_,
  Routes.billingRoot_,
  Routes.billingSelfHostPurchase_,
  Routes.expensesTransactionsList_,
  Routes.printingInventory_,
  Routes.printingLocations_,
  Routes.chores_,
  Routes.equipment_,
  Routes.backups_,
  Routes.notifications_,
  Routes.collections_,
  Routes.maintenance_,
  Routes.templatesRoot_,
  Routes.calendar_,
  Routes.reports_,
  Routes.admin_,
  Routes.adminUsers_,
  Routes.adminUnblockRequests_,
  Routes.adminSubscriptions_,
  Routes.adminCollections_,
  Routes.adminBranding_,
  Routes.adminLandingPage_,
  Routes.adminAuth_,
  Routes.adminAi_,
  Routes.adminBackup_,
  Routes.adminModules_,
  Routes.adminSupportLinks_,
  Routes.adminInstanceSettings_,
  Routes.adminMcpConfig_,
  Routes.apiKeys_,
  Routes.more_,
  Routes.appearance_,
};

String? _sanitizeRestoreTarget(String? value) {
  if (value == null || value.isEmpty) return null;
  // Decode percent-encoded paths (e.g. %2Fsettings) before validation so
  // encoded protected paths are not bypassed.
  final decoded = Uri.decodeComponent(value);
  if (!decoded.startsWith('/')) return null;
  final uri = Uri.tryParse(decoded);
  final path = uri?.path ?? decoded;
  // Return only the path — never the full URI — to drop external query params
  // that could leak unexpected state into the redirect target.
  if (_isProtectedPath(path)) return path;
  return null;
}

bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${Routes.items_}/') ||
      path.startsWith('${Routes.locations_}/') ||
      path.startsWith('${Routes.tags_}/') ||
      path.startsWith('${Routes.settings_}/') ||
      path.startsWith('${Routes.templatesRoot_}/') ||
      path.startsWith('${Routes.profileRoot_}/') ||
      path.startsWith('${Routes.admin_}/') ||
      path.startsWith('${Routes.pantryRoot_}/') ||
      path.startsWith('${Routes.shoppingRoot_}/') ||
      path.startsWith('${Routes.recipesRoot_}/') ||
      path.startsWith('${Routes.printingRoot_}/') ||
      path.startsWith('${Routes.subscriptionTrackerRoot_}/');
}
