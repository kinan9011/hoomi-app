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
        ref.watch(appRouterInitialLocationProvider) ?? AppRoutes.dashboard,
    refreshListenable: refresh,
    observers: [
      if (Env.enableAnalytics)
        AnalyticsNavigatorObserver(AnalyticsService.instance),
    ],
    errorBuilder: (context, state) {
      // ponytail: unknown deep links/typos land here instead of popping the
      // navigator off the screen. Bounce to dashboard so the user recovers.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.dashboard);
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
          currentLocation != AppRoutes.loading) {
        final from = Uri.encodeComponent(state.uri.toString());
        return '${AppRoutes.loading}?from=$from';
      }

      if (auth.status == AuthStatus.twoFactorRequired &&
          currentLocation != AppRoutes.verifyTwoFactor) {
        return AppRoutes.verifyTwoFactor;
      }

      if (auth.status == AuthStatus.blocked &&
          currentLocation != AppRoutes.blocked) {
        return AppRoutes.blocked;
      }

      if (auth.status == AuthStatus.authenticated) {
        if (currentLocation.startsWith('/admin') &&
            auth.user?.isSuperuser != true) {
          return AppRoutes.dashboard;
        }
        if (_authOnlyPaths.contains(currentLocation) ||
            currentLocation == AppRoutes.loading) {
          return redirectTarget ?? AppRoutes.dashboard;
        }
      }

      if (auth.status == AuthStatus.unauthenticated ||
          auth.status == AuthStatus.failure) {
        // First-run check: redirect to /onboarding only after prefs have loaded.
        final onboardingState = ref.read(firstRunProvider);
        if (!onboardingState.isLoading && onboardingState.isFirstRun) {
          if (currentLocation == AppRoutes.onboarding) {
            return null; // already there
          }
          return AppRoutes.onboarding;
        }

        // Onboarding just completed — send to login.
        if (currentLocation == AppRoutes.onboarding) {
          return AppRoutes.login;
        }

        if (currentLocation == AppRoutes.loading && redirectTarget != null) {
          final from = Uri.encodeComponent(redirectTarget);
          return '${AppRoutes.login}?from=$from';
        }
        if (isProtected) {
          final from = Uri.encodeComponent(state.uri.toString());
          return '${AppRoutes.login}?from=$from';
        }
        if (currentLocation == AppRoutes.loading) {
          return AppRoutes.login;
        }
      }

      if (auth.status == AuthStatus.authenticating) {
        return null;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.loading,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => LoginScreen(
          onCreateAccount: () => context.go(AppRoutes.register),
          onResetPassword: () => context.push(AppRoutes.forgotPassword),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) =>
            RegisterScreen(onSignIn: () => context.go(AppRoutes.login)),
      ),
      GoRoute(
        path: AppRoutes.verifyTwoFactor,
        builder: (context, state) => const TwoFactorScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.blocked,
        builder: (context, state) => const BlockedScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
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
        path: AppRoutes.expensesWallets,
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
        path: AppRoutes.expensesCategories,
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
        path: AppRoutes.expensesTransactions,
        redirect: (context, state) {
          final tier = ref
              .read(subscriptionStatusNotifierProvider)
              .valueOrNull
              ?.tier;
          if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
            return AppRoutes.billing;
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
        path: AppRoutes.expensesBudgetList(),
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
        path: AppRoutes.expensesTags,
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
        path: AppRoutes.expensesExchangeRates,
        builder: (c, s) => screenFactories['expensesExchangeRates']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesImport,
        builder: (c, s) => screenFactories['expensesImport']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesStatistics,
        builder: (c, s) => screenFactories['expensesStatistics']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesFormat,
        builder: (c, s) => screenFactories['expensesFormat']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesMcp,
        builder: (c, s) => screenFactories['expensesMcp']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesMap,
        builder: (c, s) => screenFactories['expensesMap']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.expensesExplorers,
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
        path: AppRoutes.billing,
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
        path: AppRoutes.subscriptions,
        redirect: (context, state) => AppRoutes.subscriptionTracker,
      ),
      GoRoute(
        path: AppRoutes.subscriptionsAll,
        redirect: (context, state) => AppRoutes.subscriptionTrackerAll,
      ),
      GoRoute(
        path: AppRoutes.subscriptionsExpenses,
        redirect: (context, state) => AppRoutes.subscriptionTrackerExpenses,
      ),
      GoRoute(
        path: AppRoutes.notifications,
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
        path: AppRoutes.maintenance,
        builder: (c, s) => screenFactories['maintenance']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.templates,
        builder: (c, s) => screenFactories['templatesRoot']!(c, s),
        routes: [
          GoRoute(
            path: ':id',
            builder: (c, s) => screenFactories['templateDetail']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.calendar,
        builder: (c, s) => screenFactories['calendar']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.reports,
        builder: (c, s) => screenFactories['reports']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.apiKeys,
        builder: (c, s) => screenFactories['apiKeys']!(c, s),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (c, s) => screenFactories['profileRoot']!(c, s),
        routes: [
          GoRoute(
            path: 'security',
            builder: (c, s) => screenFactories['profileSecurity']!(c, s),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.scan,
        builder: (context, state) => const ScannerScreen(),
      ),
      // Barcode scan for food — registered at root navigator so it covers
      // the full screen without the bottom nav bar (mirrors AppRoutes.scan).
      GoRoute(
        path: AppRoutes.foodBarcodeScan,
        builder: (c, s) => const FoodBarcodeScanScreen(),
      ),
      GoRoute(
        path: AppRoutes.appearance,
        builder: (c, s) => screenFactories['appearance']!(c, s),
      ),
      ShellRoute(
        builder: (context, state, child) => AdminShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.admin,
            builder: (context, state) => const AdminUsersScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminUsers,
            builder: (context, state) => const AdminUsersScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminUnblockRequests,
            builder: (context, state) => const AdminUnblockScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminSubscriptions,
            builder: (context, state) => const AdminSubscriptionsScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminCollections,
            builder: (context, state) => const AdminCollectionsScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminBranding,
            builder: (context, state) => const AdminBrandingScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminLandingPage,
            builder: (context, state) => const AdminLandingPageScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminAuth,
            builder: (context, state) => const AdminAuthScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminAi,
            builder: (context, state) => const AdminAiScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminBackup,
            builder: (context, state) => const AdminBackupScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminModules,
            builder: (context, state) => const AdminModulesScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminSupportLinks,
            builder: (context, state) => const AdminSupportLinksScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminInstanceSettings,
            builder: (context, state) => const AdminInstanceSettingsScreen(),
          ),
          GoRoute(
            path: AppRoutes.adminMcpConfig,
            builder: (context, state) => const AdminMcpConfigScreen(),
          ),
        ],
      ),
      // Public shared-item viewer — outside auth shell, no login required
      GoRoute(
        path: '${AppRoutes.sharedView}/:token',
        builder: (context, state) =>
            SharedItemViewerScreen(token: state.pathParameters['token']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

abstract final class AppRoutes {
  static const loading = '/loading';
  static const login = '/login';
  static const register = '/register';
  static const verifyTwoFactor = '/verify-2fa';
  static const forgotPassword = '/forgot-password';
  static const blocked = '/blocked';
  static const dashboard = '/dashboard';
  static const items = '/items';
  static const itemsNew = '/items/new';
  static const locations = '/locations';
  static const scan = '/scan';
  static const profile = '/profile';
  static const profileSecurity = '/profile/security';
  static const more = '/more';
  static const appearance = '/appearance';
  static const settings = '/settings';
  static const settingsEditProfile = '/settings/edit-profile';
  static const settingsChangePassword = '/settings/change-password';
  static const settingsAbout = '/settings/about';
  static const settingsCollection = '/settings/collection';
  static const settingsMembers = '/settings/members';
  static const settingsInvites = '/settings/invites';
  static const settingsRoles = '/settings/roles';
  static const settingsNotifiers = '/settings/notifiers';
  static const settingsShares = '/settings/shares';
  static const settingsTools = '/settings/tools';
  static const settingsSubscription = '/settings/subscription';
  static const settingsTrash = '/settings/trash';
  static const settingsImports = '/settings/imports';
  static const settingsNotificationLog = '/settings/notification-log';
  static const settingsNotificationChannels =
      '/settings/notification-channels';
  static const pantry = '/pantry';
  static const shopping = '/shopping';
  static const recipes = '/recipes';

  // Pantry sub-routes
  static const String pantryFood = '/pantry/food';
  static const String pantryFoodNew = '/pantry/food/new';
  static const String pantryFoodCategories = '/pantry/food/categories';
  static const String foodBarcodeScan = '/pantry/food/barcode-scan';
  static const String pantryFoodAuditGlobal = '/pantry/food/audit';
  static const String foodByLocation = '/pantry/food/by-location';
  static const String pantrySupplies = '/pantry/supplies';
  static const String pantrySuppliesNew = '/pantry/supplies/new';
  static const String pantrySuppliesCategories = '/pantry/supplies/categories';
  static const String shoppingNew = '/shopping/new';
  static const String shoppingStores = '/shopping/stores';
  static const String shoppingStoreNew = '/shopping/stores/new';
  static const String shoppingTemplates = '/shopping/templates';
  static const String shoppingAnalytics = '/shopping/analytics';
  static const String recipesNew = '/recipes/new';
  static const String recipesCategories = '/recipes/categories';
  static const String recipesTags = '/recipes/tags';
  static const String mealPlan = '/recipes/meal-plan';

  // Pantry helper methods
  static String pantryFoodDetail(String id) => '/pantry/food/$id';
  static String pantryFoodBatches(String id) => '/pantry/food/$id/batches';
  static String pantryFoodEdit(String id) => '/pantry/food/$id/edit';
  static String pantryFoodItemAudit(String id) => '/pantry/food/$id/audit';
  static String pantrySuppliesDetail(String id) => '/pantry/supplies/$id';
  static String pantrySuppliesBatches(String id) =>
      '/pantry/supplies/$id/batches';
  static String shoppingListDetail(String id) => '/shopping/$id';
  static String shoppingListTrip(String id) => '/shopping/$id/trip';
  static String shoppingStoreDetail(String id) => '/shopping/stores/$id';
  static String recipeDetail(String id) => '/recipes/$id';
  static const threeDPrinting = '/3d-printing';
  static const threeDPrintingCreate = '/3d-printing/create';
  static const threeDPrintingMaterials = '/3d-printing/materials';
  static const threeDPrintingManufacturers = '/3d-printing/manufacturers';
  static String threeDPrintingDetail(String id) => '/3d-printing/$id';
  // Weight-history (Phase 91) — appends under the spool-detail route.
  static String threeDPrintingWeightHistory(String id) =>
      '/3d-printing/$id/weight-history';
  // Printers (Phase 89). Create + edit are modal sheets, but the URLs
  // exist for deep-link + shareability and resolve to the parent screens.
  static const printers = '/3d-printing/printers';
  static const printersCreate = '/3d-printing/printers/create';
  static String printersDetail(String id) => '/3d-printing/printers/$id';
  static String printersEdit(String id) => '/3d-printing/printers/$id/edit';

  // Settings + Dashboard-config (Phase 90). Both are full screens pushed
  // from the printing dashboard's settings sheet (see
  // printing_settings_sheet.dart).
  static const printingSettings = '/3d-printing/settings';
  static const printingDashboardConfig = '/3d-printing/dashboard-config';
  static const printingExtraFieldDefs = '/3d-printing/extra-field-defs';
  static const printingBackup = '/3d-printing/backup';
  static const subscriptionTracker = '/subscription-tracker';
  static const subscriptionTrackerAll = '/subscription-tracker/all';
  static const subscriptionTrackerCreate = '/subscription-tracker/create';
  static const subscriptionTrackerExpenses = '/subscription-tracker/expenses';
  static const subscriptionTrackerCalendar = '/subscription-tracker/calendar';
  static const subscriptionTrackerBudgets = '/subscription-tracker/budgets';
  static const subscriptionTrackerImport = '/subscription-tracker/import';
  static String subscriptionTrackerDetail(String id) =>
      '/subscription-tracker/$id';
  static String subscriptionTrackerEdit(String id) =>
      '/subscription-tracker/$id/edit';
  static const utilities = '/utilities';
  static const utilitiesMeterCreate = '/utilities/meters/create';
  static String utilitiesMeterDetail(String id) => '/utilities/meters/$id';
  static String utilitiesMeterEdit(String id) => '/utilities/meters/$id/edit';
  static String utilitiesContracts(String id) =>
      '/utilities/meters/$id/contracts';
  static String utilitiesContractCreate(String id) =>
      '/utilities/meters/$id/contracts/create';
  static String utilitiesContractEdit(String id, String cid) =>
      '/utilities/meters/$id/contracts/$cid/edit';
  static String utilitiesReadings(String id) =>
      '/utilities/meters/$id/readings';
  static String utilitiesDevices(String id) => '/utilities/meters/$id/devices';
  static String utilitiesCostEngine(String id) =>
      '/utilities/meters/$id/cost-engine';
  static String utilitiesStats(String id) => '/utilities/meters/$id/stats';
  static const subscriptions = '/subscriptions';
  static const subscriptionsAll = '/subscriptions/all';
  static const subscriptionsExpenses = '/subscriptions/expenses';
  static const billing = '/billing';
  static const selfHostPurchase = '/billing/self-host-purchase';
  // ponytail: /subscriptions is the Subscriptions module parent (Statistics).
  // Billing moved to /billing. Legacy /subscriptions/self-host-purchase kept as
  // redirect target inside /billing for backward compat with deep links.

  static const chores = '/chores';
  static const equipment = '/equipment';
  static const backups = '/backups';
  static const notifications = '/notifications';
  static const notificationPreferences = '/notifications/preferences';
  static const apiKeys = '/api-keys';
  static const collections = '/collections';
  static const maintenance = '/maintenance';
  static const templates = '/templates';
  static const calendar = '/calendar';
  static const reports = '/reports';
  static const sharedView = '/shared';

  static const admin = '/admin';
  static const adminUsers = '/admin/users';
  static const adminUnblockRequests = '/admin/unblock-requests';
  static const adminSubscriptions = '/admin/subscriptions';
  static const adminCollections = '/admin/collections';
  static const adminBranding = '/admin/branding';
  static const adminLandingPage = '/admin/landing-page';
  static const adminAuth = '/admin/auth';
  static const adminAi = '/admin/ai';
  static const adminBackup = '/admin/backup';
  static const adminModules = '/admin/modules';
  static const adminSupportLinks = '/admin/support-links';
  static const adminInstanceSettings = '/admin/settings';
  static const adminMcpConfig = '/admin/mcp-config';

  static const onboarding = '/onboarding';
  static const tags = '/tags';

  static String itemDetail(String id) => '/items/$id';

  static String itemEdit(String id) => '/items/$id/edit';

  static String itemActivity(String id) => '/items/$id/activity';

  static String itemLending(String id) => '/items/$id/lending';

  static String locationDetail(String id) => '/locations/$id';

  static String floorPlan(String locationId) =>
      '/locations/$locationId/floor-plan';

  static String tagDetail(String id) => '/tags/$id';

  static String templateDetail(String id) => '/templates/$id';

  // Expenses — Wallets
  static const String expensesWallets = '/expenses/wallets';
  static const String expensesWalletCreate = '/expenses/wallets/create';
  static String expensesWalletDetail(String id) => '/expenses/wallets/$id';
  static String expensesWalletEdit(String id) => '/expenses/wallets/$id/edit';

  // Expenses — Categories
  static const String expensesCategories = '/expenses/categories';
  static const String expensesCategoryCreate = '/expenses/categories/create';
  static String expensesCategoryEdit(String id) =>
      '/expenses/categories/$id/edit';

  // Expenses — Transactions
  static String expensesWalletTransactions(String walletId) =>
      '/expenses/wallets/$walletId/transactions';
  static const String expensesTransactionCreate =
      '/expenses/transactions/create';
  static String expensesTransactionDetail(String id) =>
      '/expenses/transactions/$id';
  static String expensesTransactionEdit(String id) =>
      '/expenses/transactions/$id/edit';
  static String expensesTransactionFxCreate({String? walletId}) =>
      walletId != null
      ? '/expenses/transactions/fx-transfer?walletId=$walletId'
      : '/expenses/transactions/fx-transfer';

  // Expenses — Budgets
  static String expensesBudgetList() => '/expenses/budgets';
  static String expensesBudgetCreate() => '/expenses/budgets/create';
  static String expensesBudgetDetail(String id) => '/expenses/budgets/$id';
  static String expensesBudgetEdit(String id) => '/expenses/budgets/$id/edit';

  // Expenses — Tags / Tag Groups (Phase 103)
  static const String expensesTags = '/expenses/tags';
  static const String expensesTagGroups = '/expenses/tags/groups';
  static String expensesTagsByGroup(String groupId) =>
      '/expenses/tags/groups/$groupId';

  // Expenses — Templates (Phase 104)
  static String expensesTemplatesList() => '/expenses/templates';
  static String expensesTemplatesCreate() => '/expenses/templates/create';
  static String expensesTemplateEdit(String id) =>
      '/expenses/templates/$id/edit';

  // Expenses — Exchange Rates (Phase 105)
  static const String expensesExchangeRates = '/expenses/exchange-rates';

  // Expenses — Import wizard (Phase 106)
  static const String expensesImport = '/expenses/import';

  // Expenses — Statistics dashboard (Phase 108)
  static const String expensesStatistics = '/expenses/statistics';

  // Expenses — Explorers (Phase 109)
  static const String expensesExplorers = '/expenses/explorers';
  static String expensesExplorersCreate() => '/expenses/explorers/create';
  static String expensesExplorerEdit(String id) =>
      '/expenses/explorers/$id/edit';
  static String expensesExplorerResults(String id) =>
      '/expenses/explorers/$id/results';

  // Expenses — Format / MCP / Map (Phase 111)
  static const String expensesFormat = '/expenses/format';
  static const String expensesMcp = '/expenses/mcp';
  static const String expensesMap = '/expenses/map';
  // Expenses — All transactions list (Phase N — drawer sub-page target)
  static const String expensesTransactions = '/expenses/transactions';
  // 3D Printing — Inventory + Locations sub-pages (drawer targets, placeholders)
  static const String printingInventory = '/3d-printing/inventory';
  static const String printingLocations = '/3d-printing/locations';

  // Expenses — Recurring Rules
  static String recurringRuleList() => '/expenses/recurring-rules';
  static String recurringRuleCreate() => '/expenses/recurring-rules/create';
  static String recurringRuleDetail(String id) =>
      '/expenses/recurring-rules/$id';
  static String recurringRuleEdit(String id) =>
      '/expenses/recurring-rules/$id/edit';

  // Expenses — Debts
  static String debtList() => '/expenses/debts';
  static String debtCreate() => '/expenses/debts/create';
  static String debtDetail(String id) => '/expenses/debts/$id';
  static String debtEdit(String id) => '/expenses/debts/$id/edit';

  // Expenses — Finance Events
  static String eventList() => '/expenses/events';
  static String eventCreate() => '/expenses/events/create';
  static String eventDetail(String id) => '/expenses/events/$id';
  static String eventEdit(String id) => '/expenses/events/$id/edit';
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void notify() {
    notifyListeners();
  }
}

const _authOnlyPaths = <String>{
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.verifyTwoFactor,
  AppRoutes.forgotPassword,
  AppRoutes.blocked,
};

const _protectedPaths = <String>{
  AppRoutes.dashboard,
  AppRoutes.items,
  AppRoutes.locations,
  AppRoutes.scan,
  AppRoutes.profile,
  AppRoutes.profileSecurity,
  AppRoutes.settings,
  AppRoutes.settingsEditProfile,
  AppRoutes.settingsChangePassword,
  AppRoutes.settingsAbout,
  AppRoutes.settingsCollection,
  AppRoutes.settingsMembers,
  AppRoutes.settingsInvites,
  AppRoutes.pantry,
  AppRoutes.pantryFood,
  AppRoutes.pantryFoodNew,
  AppRoutes.pantryFoodCategories,
  AppRoutes.pantrySupplies,
  AppRoutes.pantrySuppliesNew,
  AppRoutes.pantrySuppliesCategories,
  AppRoutes.shopping,
  AppRoutes.shoppingNew,
  AppRoutes.shoppingStores,
  AppRoutes.shoppingStoreNew,
  AppRoutes.shoppingTemplates,
  AppRoutes.shoppingAnalytics,
  AppRoutes.recipes,
  AppRoutes.recipesNew,
  AppRoutes.recipesCategories,
  AppRoutes.recipesTags,
  AppRoutes.mealPlan,
  AppRoutes.threeDPrinting,
  AppRoutes.printers,
  AppRoutes.expensesWallets,
  AppRoutes.expensesWalletCreate,
  AppRoutes.expensesCategories,
  AppRoutes.expensesCategoryCreate,
  AppRoutes.expensesTags,
  AppRoutes.expensesTagGroups,
  '/expenses/templates',
  AppRoutes.expensesExchangeRates,
  AppRoutes.expensesImport,
  AppRoutes.expensesStatistics,
  AppRoutes.expensesExplorers,
  AppRoutes.utilities,
  AppRoutes.utilitiesMeterCreate,
  '/utilities/meters',
  AppRoutes.subscriptionTracker,
  AppRoutes.subscriptionTrackerAll,
  AppRoutes.subscriptionTrackerCreate,
  AppRoutes.subscriptionTrackerExpenses,
  AppRoutes.subscriptionTrackerCalendar,
  AppRoutes.subscriptionTrackerBudgets,
  AppRoutes.subscriptionTrackerImport,
  AppRoutes.subscriptions,
  AppRoutes.subscriptionsAll,
  AppRoutes.subscriptionsExpenses,
  AppRoutes.billing,
  AppRoutes.selfHostPurchase,
  AppRoutes.expensesTransactions,
  AppRoutes.printingInventory,
  AppRoutes.printingLocations,
  AppRoutes.chores,
  AppRoutes.equipment,
  AppRoutes.backups,
  AppRoutes.notifications,
  AppRoutes.collections,
  AppRoutes.maintenance,
  AppRoutes.templates,
  AppRoutes.calendar,
  AppRoutes.reports,
  AppRoutes.admin,
  AppRoutes.adminUsers,
  AppRoutes.adminUnblockRequests,
  AppRoutes.adminSubscriptions,
  AppRoutes.adminCollections,
  AppRoutes.adminBranding,
  AppRoutes.adminLandingPage,
  AppRoutes.adminAuth,
  AppRoutes.adminAi,
  AppRoutes.adminBackup,
  AppRoutes.adminModules,
  AppRoutes.adminSupportLinks,
  AppRoutes.adminInstanceSettings,
  AppRoutes.adminMcpConfig,
  AppRoutes.apiKeys,
  AppRoutes.more,
  AppRoutes.appearance,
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
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.locations}/') ||
      path.startsWith('${AppRoutes.tags}/') ||
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.templates}/') ||
      path.startsWith('${AppRoutes.profile}/') ||
      path.startsWith('${AppRoutes.admin}/') ||
      path.startsWith('${AppRoutes.pantry}/') ||
      path.startsWith('${AppRoutes.shopping}/') ||
      path.startsWith('${AppRoutes.recipes}/') ||
      path.startsWith('${AppRoutes.threeDPrinting}/') ||
      path.startsWith('${AppRoutes.subscriptionTracker}/');
}
