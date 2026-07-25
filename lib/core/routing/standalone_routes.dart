import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/_shared/currencies/currencies_bootstrap_screen.dart';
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
import '../offline/requires_connection_screen.dart';
import '../../features/auth/ui/blocked_screen.dart';
import '../../features/auth/ui/forgot_password_screen.dart';
import '../../features/auth/ui/login_screen.dart';
import '../../features/auth/ui/register_screen.dart';
import '../../features/auth/ui/two_factor_screen.dart';
import '../../features/food/ui/food_barcode_scan_screen.dart';
import '../../features/onboarding/ui/onboarding_screen.dart';
import '../../features/onboarding/ui/splash_screen.dart';
import '../../features/payments/data/subscription_status_notifier.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/scanner/ui/scanner_screen.dart';
import '../../features/shared/ui/shared_item_viewer_screen.dart';
import 'generated/manifest.dart';
import 'screen_factories.dart';

/// Auth flow screens — login, register, etc. — registered at the root
/// navigator so they can be presented without the adaptive shell.
final List<RouteBase> authRoutes = [
  GoRoute(
    path: Routes.loading_,
    builder: (context, state) => const SplashScreen(),
  ),
  GoRoute(
    path: Routes.currenciesBootstrap_,
    builder: (context, state) => const CurrenciesBootstrapScreen(),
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
];

/// Standalone top-level routes — siblings to [buildShell]. Each renders
/// without the adaptive shell so the screen owns its own chrome (AppBar,
/// bottom-nav, etc.).
final List<RouteBase> standaloneTopLevelRoutes = [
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
      final tier = ProviderScope.containerOf(
        context,
      ).read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
      if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
        return Routes.billingRoot_;
      }
      return null;
    },
    builder: (c, s) => screenFactories['expensesTransactionsList']!(c, s),
    routes: [
      GoRoute(
        path: 'create',
        builder: (c, s) => screenFactories['expensesTransactionCreate']!(c, s),
      ),
      GoRoute(
        path: ':txId',
        builder: (c, s) => screenFactories['expensesTransactionDetail']!(c, s),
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
            builder: (c, s) => screenFactories['expensesBudgetEdit']!(c, s),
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
            builder: (c, s) => screenFactories['expensesTagGroupDetail']!(c, s),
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
        builder: (c, s) => screenFactories['expensesExplorerCreate']!(c, s),
      ),
      GoRoute(
        path: ':explorerId/edit',
        builder: (c, s) => screenFactories['expensesExplorerEdit']!(c, s),
      ),
      GoRoute(
        path: ':explorerId/results',
        builder: (c, s) => screenFactories['expensesExplorerResults']!(c, s),
      ),
    ],
  ),
  GoRoute(
    path: Routes.billingRoot_,
    builder: (c, s) => screenFactories['billingRoot']!(c, s),
    routes: [
      GoRoute(
        path: 'self-host-purchase',
        builder: (c, s) => screenFactories['billingSelfHostPurchase']!(c, s),
      ),
    ],
  ),
  GoRoute(
    path: Routes.notifications_,
    builder: (c, s) => screenFactories['notifications']!(c, s),
    routes: [
      GoRoute(
        path: 'preferences',
        builder: (c, s) => screenFactories['notificationsPreferences']!(c, s),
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
  GoRoute(path: '/utilities/meters', redirect: (_, _) => Routes.utilitiesRoot_),
];

final GoRoute scanRoute = GoRoute(
  path: Routes.scan_,
  builder: (context, state) => const ScannerScreen(),
);

// Barcode scan for food — registered at root navigator so it covers
// the full screen without the bottom nav bar (mirrors scanRoute).
final GoRoute foodBarcodeRoute = GoRoute(
  path: Routes.foodBarcodeScan_,
  builder: (c, s) => const FoodBarcodeScanScreen(),
);

// Printing QR scan — fullscreen camera at root navigator so its path
// cannot collide with /3d-printing/:id dynamic (mirrors foodBarcodeRoute).
// Builder is added in screen_factories.dart's convergence step once
// PrintingQRScanScreen exists; until then the route is registered with a
// redirect to /dashboard so deep links do not crash (#2924 safe landing).
// ponytail: deferred wiring — see 152-01b Task 2 acceptance criteria.
final GoRoute printingQRScanRoute = GoRoute(
  path: Routes.printingScanPrinting_,
  builder: (c, s) => screenFactories['printingScanPrinting']!(c, s),
);

final GoRoute appearanceRoute = GoRoute(
  path: Routes.appearance_,
  builder: (c, s) => screenFactories['appearance']!(c, s),
);

// Phase 164 OFFUX-03 — reachable from the app-wide banner pending/error
// tap and from Settings. Renders an operational view of the sync state.
final GoRoute syncDiagnosticsRoute = GoRoute(
  path: Routes.syncDiagnostics_,
  builder: (c, s) => screenFactories['syncDiagnostics']!(c, s),
);

final ShellRoute adminShellRoute = ShellRoute(
  builder: (context, state, child) => OfflineGuard(
    icon: Icons.admin_panel_settings_outlined,
    child: AdminShell(child: child),
  ),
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
);

// Public shared-item viewer — outside auth shell, no login required
final GoRoute sharedViewRoute = GoRoute(
  path: '${Routes.sharedView_}/:token',
  builder: (context, state) =>
      SharedItemViewerScreen(token: state.pathParameters['token']!),
);
