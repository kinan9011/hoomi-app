import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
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
import '../widgets/glass/glass_gallery_screen.dart';
import '../../features/auth/ui/blocked_screen.dart';
import '../../features/auth/ui/forgot_password_screen.dart';
import '../../features/auth/ui/login_screen.dart';
import '../../features/auth/ui/register_screen.dart';
import '../../features/auth/ui/two_factor_screen.dart';
import '../../features/food/ui/food_barcode_scan_screen.dart';
import '../../features/onboarding/ui/onboarding_screen.dart';
import '../../features/onboarding/ui/splash_screen.dart';
import '../../features/scanner/ui/scanner_screen.dart';
import '../../features/shared/ui/shared_item_viewer_screen.dart';
import '../../features/wardrobe/ui/sharing/wardrobe_public_share_screen.dart';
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
    path: Routes.importHub_,
    builder: (c, s) => screenFactories['importHub']!(c, s),
    routes: [
      GoRoute(
        path: 'homebox',
        builder: (c, s) => screenFactories['importHomebox']!(c, s),
      ),
      GoRoute(
        path: 'spoolman',
        builder: (c, s) => screenFactories['importSpoolman']!(c, s),
      ),
      GoRoute(
        path: 'wallos',
        builder: (c, s) => screenFactories['importWallos']!(c, s),
      ),
      GoRoute(
        path: 'firefly',
        builder: (c, s) => screenFactories['importFirefly']!(c, s),
      ),
      GoRoute(
        path: 'mealie',
        builder: (c, s) => screenFactories['importMealie']!(c, s),
      ),
      GoRoute(
        path: 'tandoor',
        builder: (c, s) => screenFactories['importTandoor']!(c, s),
      ),
      GoRoute(
        path: 'grocy',
        builder: (c, s) => screenFactories['importGrocy']!(c, s),
      ),
      // Bank / Money Lover files reuse the expenses import screen, but under
      // /import: pushing the shell-branch /expenses/import over this root
      // route duplicates page keys in go_router.
      GoRoute(
        path: 'bank',
        builder: (c, s) => screenFactories['expensesImport']!(c, s),
      ),
    ],
  ),
  GoRoute(path: '/utilities/meters', redirect: (_, _) => Routes.utilitiesRoot_),
  // Glass primitive gallery (redesign wave 2). Debug builds only and not in
  // the manifest, so it has no route id, module gate or drawer entry.
  if (kDebugMode)
    GoRoute(
      path: '/dev/glass',
      builder: (context, state) => const GlassGalleryScreen(),
    ),
  // Top-level legacy aliases declared in the manifest (e.g. /subscriptions).
  for (final r in routeManifest)
    if (r.redirectTo != null && r.parent == null)
      GoRoute(path: r.path, redirect: (_, _) => r.redirectTo),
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

// Public wardrobe share viewer — outside auth shell, no login required.
// Nested under /shared so `auth_redirect.dart`'s existing `/shared` bypass
// covers it with no redirect-logic changes.
final GoRoute wardrobePublicShareRoute = GoRoute(
  path: '${Routes.sharedView_}/wardrobe/:token',
  builder: (context, state) =>
      WardrobePublicShareScreen(token: state.pathParameters['token']!),
);

// Public shared-item viewer — outside auth shell, no login required
final GoRoute sharedViewRoute = GoRoute(
  path: '${Routes.sharedView_}/:token',
  builder: (context, state) =>
      SharedItemViewerScreen(token: state.pathParameters['token']!),
);
