import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../analytics/analytics_service.dart';
import '../env.dart';

import '../../features/notifications/ui/notification_preferences_screen.dart';
import '../../features/notifications/ui/notification_channel_settings_screen.dart';
import '../../features/notifications/ui/notifications_screen.dart';
import '../../features/settings/ui/api_keys_screen.dart';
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
import '../../features/items/data/item_form_controller.dart';
import '../../features/items/ui/item_activity_screen.dart';
import '../../features/items/ui/item_detail_screen.dart';
import '../../features/items/ui/item_form_screen.dart';
import '../../features/items/ui/item_lending_screen.dart';
import '../../features/items/ui/items_list_screen.dart';
import '../../features/items/ui/trash_bin_screen.dart';
import '../../features/locations/ui/floor_plan_screen.dart';
import '../../features/locations/ui/location_detail_screen.dart';
import '../../features/locations/ui/locations_screen.dart';
import '../../features/maintenance/ui/maintenance_screen.dart';
import '../../features/calendar/ui/calendar_screen.dart';
import '../../features/reports/ui/reports_screen.dart';
import '../../features/shared/ui/shared_item_viewer_screen.dart';
import '../../features/templates/ui/template_detail_screen.dart';
import '../../features/templates/ui/templates_screen.dart';
import '../../features/payments/ui/screens/paywall_screen.dart';
import '../../features/payments/ui/screens/self_host_purchase_screen.dart';
import '../../features/profile/ui/profile_screen.dart';
import '../../features/profile/ui/security_screen.dart';
import '../../features/scanner/ui/scanner_screen.dart';
import '../../features/food/ui/food_dashboard_screen.dart';
import '../../features/food/ui/food_item_create_screen.dart';
import '../../features/food/ui/food_item_detail_screen.dart';
import '../../features/food/ui/food_items_list_screen.dart';
import '../../features/food/ui/food_categories_screen.dart';
import '../../features/food/ui/food_batches_screen.dart';
import '../../features/food/ui/food_audit_screen.dart';
import '../../features/food/ui/food_by_location_screen.dart';
import '../../features/food/ui/food_barcode_scan_screen.dart';
import '../../features/supplies/ui/supplies_list_screen.dart';
import '../../features/supplies/ui/supply_item_create_screen.dart';
import '../../features/supplies/ui/supply_item_detail_screen.dart';
import '../../features/supplies/ui/supplies_categories_screen.dart';
import '../../features/supplies/ui/supplies_batches_screen.dart';
import '../../features/shopping/ui/shopping_analytics_screen.dart';
import '../../features/shopping/ui/shopping_list_detail_screen.dart';
import '../../features/shopping/ui/shopping_lists_screen.dart';
import '../../features/shopping/ui/shopping_store_detail_screen.dart';
import '../../features/shopping/ui/shopping_stores_screen.dart';
import '../../features/shopping/ui/shopping_templates_screen.dart';
import '../../features/shopping/ui/shopping_trip_screen.dart';
import '../../features/recipes/ui/recipes_screen.dart';
import '../../features/recipes/ui/recipe_detail_screen.dart';
import '../../features/recipes/ui/recipe_create_screen.dart';
import '../../features/recipes/ui/recipe_tags_screen.dart';
import '../../features/recipes/ui/meal_plan_calendar_screen.dart';
import '../../features/shell/ui/more_menu_screen.dart';
import '../../features/settings/ui/appearance_screen.dart';
import '../../features/profile/ui/edit_profile_screen.dart';
import '../../features/settings/ui/about_screen.dart';
import '../../features/settings/ui/change_password_screen.dart';
import '../../features/settings/ui/collection_screen.dart';
import '../../features/settings/ui/imports_screen.dart';
import '../../features/settings/ui/invites_screen.dart';
import '../../features/settings/ui/members_screen.dart';
import '../../features/settings/ui/notifiers_screen.dart';
import '../../features/settings/ui/roles_screen.dart';
import '../../features/settings/ui/settings_screen.dart';
import '../../features/settings/ui/notification_log_screen.dart';
import '../../features/settings/ui/shares_screen.dart';
import '../../features/settings/ui/subscription_screen.dart';
import '../../features/settings/ui/tools_screen.dart';
import '../../features/payments/data/subscription_status_notifier.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/settings/ui/trash_screen.dart';
import '../../features/printing/ui/printing_backup_screen.dart';
import '../../features/printing/ui/printing_dashboard_config_screen.dart';
import '../../features/printing/ui/printing_dashboard_screen.dart';
import '../../features/printing/ui/printing_extra_field_defs_screen.dart';
import '../../features/printing/ui/printing_manufacturers_screen.dart';
import '../../features/printing/ui/printing_materials_screen.dart';
import '../../features/printing/ui/printing_printer_detail_screen.dart';
import '../../features/printing/ui/printing_printers_list_screen.dart';
import '../../features/printing/ui/printing_settings_screen.dart';
import '../../features/printing/ui/printing_spool_create_screen.dart';
import '../../features/printing/ui/printing_spool_detail_screen.dart';
import '../../features/printing/ui/printing_weight_history_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_create_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_calendar_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_budgets_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_import_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_detail_screen.dart';
import '../../features/expenses/ui/expenses_category_form_screen.dart';
import '../../features/expenses/ui/expenses_category_list_screen.dart';
import '../../features/expenses/ui/expenses_account_list_screen.dart';
import '../../features/expenses/ui/expenses_account_detail_screen.dart';
import '../../features/expenses/ui/expenses_account_form_screen.dart';
import '../../features/expenses/ui/expenses_transaction_list_screen.dart';
import '../../features/expenses/ui/expenses_transaction_detail_screen.dart';
import '../../features/expenses/ui/expenses_transaction_form_screen.dart';
import '../../features/expenses/ui/expenses_budget_list_screen.dart';
import '../../features/expenses/ui/expenses_budget_form_screen.dart';
import '../../features/expenses/ui/expenses_budget_detail_screen.dart';
import '../../features/expenses/ui/expenses_category_reorder_screen.dart';
import '../../features/expenses/ui/expenses_tag_groups_screen.dart';
import '../../features/expenses/ui/expenses_tags_screen.dart';
import '../../features/expenses/ui/expenses_templates_screen.dart';
import '../../features/expenses/ui/expenses_template_form_screen.dart';
import '../../features/expenses/ui/expenses_exchange_rates_screen.dart';
import '../../features/expenses/ui/expenses_import_screen.dart';
import '../../features/expenses/ui/expenses_statistics_screen.dart';
import '../../features/expenses/ui/expenses_explorers_screen.dart';
import '../../features/expenses/ui/expenses_explorer_form_screen.dart';
import '../../features/expenses/ui/expenses_explorer_results_screen.dart';
import '../../features/expenses/ui/expenses_format_preferences_screen.dart';
import '../../features/expenses/ui/expenses_mcp_info_screen.dart';
import '../../features/expenses/ui/expenses_transactions_map_view.dart';
import '../../features/utilities/ui/utilities_dashboard_screen.dart';
import '../../features/utilities/ui/utilities_contract_form_screen.dart';
import '../../features/utilities/ui/utilities_contract_list_screen.dart';
import '../../features/utilities/ui/utilities_meter_form_screen.dart';
import '../../features/utilities/ui/utilities_meter_detail_screen.dart';
import '../../features/utilities/ui/utilities_device_list_screen.dart';
import '../../features/utilities/ui/utilities_reading_history_screen.dart';
import '../../features/utilities/ui/utilities_stats_screen.dart';
import '../../features/subscription_tracker/ui/subscription_tracker_list_screen.dart';
import '../../features/tags/ui/tag_detail_screen.dart';
import '../../features/tags/ui/tags_list_screen.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/feature_placeholder_view.dart';
import 'adaptive_shell.dart';
import 'navigation_destinations.dart';

/// UUID v4 pattern used to validate deep-link subscription ID path parameters (SEC-20).
const _uuidPattern =
    r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$';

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
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'change-password',
                    builder: (context, state) => const ChangePasswordScreen(),
                  ),
                  GoRoute(
                    path: 'edit-profile',
                    builder: (context, state) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: 'about',
                    builder: (context, state) => const AboutScreen(),
                  ),
                  GoRoute(
                    path: 'collection',
                    builder: (context, state) => const CollectionScreen(),
                  ),
                  GoRoute(
                    path: 'members',
                    builder: (context, state) => const MembersScreen(),
                  ),
                  GoRoute(
                    path: 'invites',
                    builder: (context, state) => const InvitesScreen(),
                  ),
                  GoRoute(
                    path: 'roles',
                    builder: (context, state) => const RolesScreen(),
                  ),
                  GoRoute(
                    path: 'notifiers',
                    builder: (context, state) => const NotifiersScreen(),
                  ),
                  GoRoute(
                    path: 'shares',
                    builder: (context, state) => const SharesScreen(),
                  ),
                  GoRoute(
                    path: 'tools',
                    builder: (context, state) => const ToolsScreen(),
                  ),
                  GoRoute(
                    path: 'subscription',
                    builder: (context, state) => const SubscriptionScreen(),
                  ),
                  GoRoute(
                    path: 'trash',
                    builder: (context, state) => const TrashScreen(),
                  ),
                  GoRoute(
                    path: 'imports',
                    builder: (context, state) => const ImportsScreen(),
                  ),
                  GoRoute(
                    path: 'notification-log',
                    builder: (context, state) => const NotificationLogScreen(),
                  ),
                  GoRoute(
                    path: 'notification-channels',
                    builder: (context, state) =>
                        const NotificationChannelSettingsScreen(),
                  ),
                ],
              ),
              // Deep-link routes: /pantry, /pantry/food, /pantry/food/:id,
              // /pantry/supplies, /pantry/supplies/:id, /shopping, /shopping/:id,
              // /shopping/stores, /shopping/stores/:id, /shopping/templates,
              // /shopping/analytics, /recipes, /recipes/:id, /recipes/meal-plan
              // All registered and verified Phase 61. No manifest changes needed
              // (deep-link URI scheme configured in Phase 49).
              GoRoute(
                path: AppRoutes.pantry,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) => const FoodDashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'food',
                    builder: (c, s) => const FoodItemsListScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        builder: (c, s) => const FoodItemCreateScreen(),
                      ),
                      GoRoute(
                        path: 'categories',
                        builder: (c, s) => const FoodCategoriesScreen(),
                      ),
                      GoRoute(
                        path: 'audit',
                        builder: (c, s) => const FoodAuditScreen(),
                      ),
                      GoRoute(
                        path: 'by-location',
                        builder: (c, s) => const FoodByLocationScreen(),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (c, s) => FoodItemDetailScreen(
                          itemId: s.pathParameters['id']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'batches',
                            builder: (c, s) => FoodBatchesScreen(
                              itemId: s.pathParameters['id']!,
                            ),
                          ),
                          GoRoute(
                            path: 'edit',
                            builder: (c, s) => FoodItemCreateScreen(
                              itemId: s.pathParameters['id']!,
                            ),
                          ),
                          GoRoute(
                            path: 'audit',
                            builder: (c, s) => FoodAuditScreen(
                              itemId: s.pathParameters['id'],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'supplies',
                    builder: (c, s) => const SuppliesListScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        builder: (c, s) => const SupplyItemCreateScreen(),
                      ),
                      GoRoute(
                        path: 'categories',
                        builder: (c, s) => const SuppliesCategoriesScreen(),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (c, s) => SupplyItemDetailScreen(
                          itemId: s.pathParameters['id']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'batches',
                            builder: (c, s) => SuppliesBatchesScreen(
                              itemId: s.pathParameters['id']!,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.shopping,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) {
                  final showCreate =
                      state.uri.queryParameters['showCreate'] == 'true';
                  return ShoppingListsScreen(showCreateSheet: showCreate);
                },
                routes: [
                  GoRoute(
                    path: 'new',
                    redirect: (context, state) =>
                        '${AppRoutes.shopping}?showCreate=true',
                  ),
                  GoRoute(
                    path: 'stores',
                    builder: (c, s) => const ShoppingStoresScreen(),
                    routes: [
                      GoRoute(
                        path: 'new',
                        redirect: (context, state) => AppRoutes.shoppingStores,
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (c, s) => ShoppingStoreDetailScreen(
                          storeId: s.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'templates',
                    builder: (c, s) => const ShoppingTemplatesScreen(),
                  ),
                  GoRoute(
                    path: 'analytics',
                    builder: (c, s) => const ShoppingAnalyticsScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) => ShoppingListDetailScreen(
                      listId: s.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'trip',
                        builder: (c, s) => ShoppingTripScreen(
                          listId: s.pathParameters['id']!,
                          storeId: s.uri.queryParameters['storeId'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.recipes,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) => const RecipesScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (c, s) => const RecipeCreateScreen(),
                  ),
                  GoRoute(
                    path: 'categories',
                    builder: (c, s) =>
                        _buildPlaceholderScreen(c, AppRoutes.recipesCategories),
                  ),
                  GoRoute(
                    path: 'tags',
                    builder: (c, s) => const RecipeTagsScreen(),
                  ),
                  GoRoute(
                    path: 'meal-plan',
                    builder: (c, s) => const MealPlanCalendarScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) =>
                        RecipeDetailScreen(recipeId: s.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (c, s) => RecipeCreateScreen(
                          recipeId: s.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.threeDPrinting,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) => const PrintingDashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const PrintingSpoolCreateScreen(),
                  ),
                  GoRoute(
                    path: 'materials',
                    builder: (c, s) => const PrintingMaterialsScreen(),
                  ),
                  GoRoute(
                    path: 'manufacturers',
                    builder: (c, s) => const PrintingManufacturersScreen(),
                  ),
                  GoRoute(
                    path: 'printers',
                    builder: (c, s) => const PrintingPrintersListScreen(),
                    routes: [
                      // Create + edit are modal sheets triggered from the
                      // list / detail screens; the sub-routes resolve to the
                      // nearest shell screen so deep links land somewhere.
                      GoRoute(
                        path: 'create',
                        builder: (c, s) => const PrintingPrintersListScreen(),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (c, s) => PrintingPrinterDetailScreen(
                          printerId: s.pathParameters['id']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'edit',
                            builder: (c, s) => PrintingPrinterDetailScreen(
                              printerId: s.pathParameters['id']!,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (c, s) => const PrintingSettingsScreen(),
                  ),
                  GoRoute(
                    path: 'extra-field-defs',
                    builder: (c, s) => const PrintingExtraFieldDefsScreen(),
                  ),
                  GoRoute(
                    path: 'backup',
                    builder: (c, s) => const PrintingBackupScreen(),
                  ),
                  GoRoute(
                    path: 'dashboard-config',
                    builder: (c, s) => const PrintingDashboardConfigScreen(),
                  ),
                  // Phase N: drawer sub-page targets. Placeholder screens —
                  // full list views TBD. Existing dashboard already surfaces
                  // spool widgets; this entry gives the drawer a routable
                  // destination without faking a navigation.
                  GoRoute(
                    path: 'inventory',
                    builder: (c, s) => _buildPlaceholderScreen(
                      c,
                      AppRoutes.printingInventory,
                    ),
                  ),
                  GoRoute(
                    path: 'locations',
                    builder: (c, s) => _buildPlaceholderScreen(
                      c,
                      AppRoutes.printingLocations,
                    ),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) => PrintingSpoolDetailScreen(
                      spoolId: s.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'weight-history',
                        builder: (c, s) => PrintingWeightHistoryScreen(
                          spoolId: s.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.utilities,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) => const UtilitiesDashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'meters/create',
                    builder: (c, s) => const UtilitiesMeterFormScreen(),
                  ),
                  GoRoute(
                    path: 'meters/:id',
                    builder: (c, s) => UtilitiesMeterDetailScreen(
                      meterId: s.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (c, s) => UtilitiesMeterFormScreen(
                          meterId: s.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'contracts',
                        builder: (c, s) => UtilitiesContractListScreen(
                          meterId: s.pathParameters['id']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'create',
                            builder: (c, s) => UtilitiesContractFormScreen(
                              meterId: s.pathParameters['id']!,
                            ),
                          ),
                          GoRoute(
                            path: ':cid/edit',
                            builder: (c, s) => UtilitiesContractFormScreen(
                              meterId: s.pathParameters['id']!,
                              contractId: s.pathParameters['cid']!,
                            ),
                          ),
                        ],
                      ),
                      GoRoute(
                        path: 'readings',
                        builder: (c, s) => UtilitiesReadingHistoryScreen(
                          meterId: s.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'devices',
                        builder: (c, s) => UtilitiesDeviceListScreen(
                          meterId: s.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'stats',
                        builder: (c, s) => UtilitiesStatsScreen(
                          meterId: s.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.subscriptionTracker,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (context, state) =>
                    const SubscriptionTrackerDashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'all',
                    builder: (c, s) => const SubscriptionTrackerListScreen(),
                  ),
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const SubscriptionTrackerCreateScreen(),
                  ),
                  GoRoute(
                    path: 'expenses',
                    builder: (c, s) =>
                        const SubscriptionTrackerExpensesScreen(),
                  ),
                  GoRoute(
                    path: 'calendar',
                    builder: (c, s) =>
                        const SubscriptionTrackerCalendarScreen(),
                  ),
                  GoRoute(
                    path: 'budgets',
                    builder: (c, s) =>
                        const SubscriptionTrackerBudgetsScreen(),
                  ),
                  GoRoute(
                    path: 'import',
                    builder: (c, s) =>
                        const SubscriptionTrackerImportScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) {
                      final rawId = s.pathParameters['id'] ?? '';
                      final isValid = RegExp(
                        _uuidPattern,
                        caseSensitive: false,
                      ).hasMatch(rawId);
                      return SubscriptionTrackerDetailScreen(
                        subscriptionId: isValid ? rawId : '',
                      );
                    },
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (c, s) {
                          final rawId = s.pathParameters['id'] ?? '';
                          final isValid = RegExp(
                            _uuidPattern,
                            caseSensitive: false,
                          ).hasMatch(rawId);
                          if (!isValid) {
                            return SubscriptionTrackerDetailScreen(
                              subscriptionId: '',
                            );
                          }
                          return SubscriptionTrackerCreateScreen(
                            subscriptionId: rawId,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.expensesWallets,
                builder: (c, s) => const ExpensesAccountListScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const ExpensesAccountFormScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) => ExpensesAccountDetailScreen(
                      accountId: s.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (c, s) => ExpensesAccountFormScreen(
                          accountId: s.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'transactions',
                        builder: (c, s) => ExpensesTransactionListScreen(
                          accountId: s.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.expensesCategories,
                builder: (c, s) => const ExpensesCategoryListScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const ExpensesCategoryFormScreen(),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    builder: (c, s) => ExpensesCategoryFormScreen(
                      categoryId: s.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'expenses/transactions/create',
                builder: (c, s) => ExpensesTransactionFormScreen(
                  accountId: s.uri.queryParameters['accountId'],
                ),
              ),
              GoRoute(
                path: 'expenses/transactions/:txId',
                builder: (c, s) => ExpensesTransactionDetailScreen(
                  transactionId: s.pathParameters['txId']!,
                ),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (c, s) => ExpensesTransactionFormScreen(
                      transactionId: s.pathParameters['txId']!,
                      accountId: s.uri.queryParameters['accountId'],
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.expensesBudgetList(),
                builder: (c, s) => const ExpensesBudgetListScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const ExpensesBudgetFormScreen(),
                  ),
                  GoRoute(
                    path: 'categories/reorder',
                    builder: (c, s) =>
                        const ExpensesCategoryReorderScreen(),
                  ),
                  GoRoute(
                    path: ':budgetId',
                    builder: (c, s) => ExpensesBudgetDetailScreen(
                      budgetId: s.pathParameters['budgetId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (c, s) => ExpensesBudgetFormScreen(
                          budgetId: s.pathParameters['budgetId'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: 'expenses/tags',
                builder: (c, s) => const ExpensesTagsScreen(),
                routes: [
                  GoRoute(
                    path: 'groups',
                    builder: (c, s) => const ExpensesTagGroupsScreen(),
                    routes: [
                      GoRoute(
                        path: ':groupId',
                        builder: (c, s) => ExpensesTagsScreen(
                          groupId: s.pathParameters['groupId'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: 'expenses/templates',
                builder: (c, s) => const ExpensesTemplatesScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const ExpensesTemplateFormScreen(),
                  ),
                  GoRoute(
                    path: ':templateId/edit',
                    builder: (c, s) => ExpensesTemplateFormScreen(
                      templateId: s.pathParameters['templateId']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'expenses/exchange-rates',
                builder: (c, s) =>
                    const ExpensesExchangeRatesScreen(),
              ),
              GoRoute(
                path: 'expenses/import',
                builder: (c, s) => const ExpensesImportScreen(),
              ),
              GoRoute(
                path: 'expenses/statistics',
                builder: (c, s) => const ExpensesStatisticsScreen(),
              ),
              GoRoute(
                path: 'expenses/format',
                builder: (c, s) => const ExpensesFormatPreferencesScreen(),
              ),
              GoRoute(
                path: 'expenses/mcp',
                builder: (c, s) => const ExpensesMcpInfoScreen(),
              ),
              // Phase N: drawer sub-page target — cross-wallet transactions
              // list. Placeholder for now; full list requires a new
              // multi-wallet repository. Follow-up work.
              GoRoute(
                path: AppRoutes.expensesTransactions,
                redirect: (context, state) {
                  final tier = ref
                      .read(subscriptionStatusNotifierProvider)
                      .valueOrNull
                      ?.tier;
                  if (tier != null &&
                      !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.billing;
                  }
                  return null;
                },
                builder: (c, s) =>
                    _buildPlaceholderScreen(c, AppRoutes.expensesTransactions),
              ),
              GoRoute(
                path: 'expenses/map',
                builder: (c, s) {
                  final l10n = AppLocalizations.of(c);
                  return Scaffold(
                    appBar: AppBar(
                      title: Text(l10n?.expensesMapTitle ?? 'Map'),
                    ),
                    body: ExpensesTransactionsMapView(
                      accountId: s.uri.queryParameters['accountId'],
                    ),
                  );
                },
              ),
              GoRoute(
                path: 'expenses/explorers',
                builder: (c, s) => const ExpensesExplorersScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const ExpensesExplorerFormScreen(),
                  ),
                  GoRoute(
                    path: ':explorerId/edit',
                    builder: (c, s) => ExpensesExplorerFormScreen(
                      explorerId: s.pathParameters['explorerId']!,
                    ),
                  ),
                  GoRoute(
                    path: ':explorerId/results',
                    builder: (c, s) => ExpensesExplorerResultsScreen(
                      explorerId: s.pathParameters['explorerId']!,
                    ),
                  ),
                ],
              ),
              // Recurring rules / debts / events / fx-transfer removed in Phase 101 (no backend support).
              GoRoute(
                path: AppRoutes.billing,
                builder: (context, state) => const PaywallScreen(),
                routes: [
                  GoRoute(
                    path: 'self-host-purchase',
                    builder: (context, state) => const SelfHostPurchaseScreen(),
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
                redirect: (context, state) =>
                    AppRoutes.subscriptionTrackerExpenses,
              ),
              GoRoute(
                path: AppRoutes.chores,
                builder: (context, state) =>
                    _buildPlaceholderScreen(context, AppRoutes.chores),
              ),
              GoRoute(
                path: AppRoutes.equipment,
                builder: (context, state) =>
                    _buildPlaceholderScreen(context, AppRoutes.equipment),
              ),
              GoRoute(
                path: AppRoutes.backups,
                builder: (context, state) =>
                    _buildPlaceholderScreen(context, AppRoutes.backups),
              ),
              GoRoute(
                path: AppRoutes.notifications,
                builder: (context, state) => const NotificationsScreen(),
                routes: [
                  GoRoute(
                    path: 'preferences',
                    builder: (context, state) =>
                        const NotificationPreferencesScreen(),
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.collections,
                builder: (context, state) =>
                    _buildPlaceholderScreen(context, AppRoutes.collections),
              ),
              GoRoute(
                path: AppRoutes.maintenance,
                builder: (context, state) => const MaintenanceScreen(),
              ),
              GoRoute(
                path: AppRoutes.templates,
                builder: (context, state) => const TemplatesScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => TemplateDetailScreen(
                      templateId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.calendar,
                builder: (context, state) => const CalendarScreen(),
              ),
              GoRoute(
                path: AppRoutes.reports,
                builder: (context, state) => const ReportsScreen(),
              ),
              GoRoute(
                path: AppRoutes.apiKeys,
                builder: (context, state) => const ApiKeysScreen(),
              ),
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'security',
                    builder: (context, state) => const SecurityScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.items,
                builder: (context, state) => const ItemsListScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) => ItemFormScreen(
                      args: ItemFormArgs.create(
                        initialBarcode: state.uri.queryParameters['barcode'],
                      ),
                    ),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) =>
                        ItemDetailScreen(itemId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) => ItemFormScreen(
                          args: ItemFormArgs.edit(state.pathParameters['id']!),
                        ),
                      ),
                      GoRoute(
                        path: 'activity',
                        builder: (context, state) => ItemActivityScreen(
                          itemId: state.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'lending',
                        builder: (context, state) => ItemLendingScreen(
                          itemId: state.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: AppRoutes.tags,
                builder: (context, state) => const TagsListScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (context, state) =>
                        TagDetailScreen(tagId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.locations,
                builder: (context, state) => const LocationsScreen(),
                routes: [
                  GoRoute(
                    path: 'tags',
                    builder: (context, state) => const TagsListScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => LocationDetailScreen(
                      locationId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'floor-plan',
                        builder: (context, state) => FloorPlanScreen(
                          locationId: state.pathParameters['id']!,
                          locationName: state.extra as String?,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                builder: (context, state) => const MoreMenuScreen(),
              ),
            ],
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
        builder: (context, state) => const AppearanceScreen(),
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

Widget _buildPlaceholderScreen(BuildContext context, String route) {
  final l10n = AppLocalizations.of(context)!;
  final destination = destinationByRoute(route);

  return FeaturePlaceholderView(
    icon: destination?.icon ?? Icons.apps_outlined,
    title:
        destination?.placeholderTitleBuilder?.call(l10n) ??
        destination?.labelBuilder(l10n) ??
        l10n.featureComingNext,
    body:
        destination?.placeholderBodyBuilder?.call(l10n) ??
        l10n.modulePlaceholderBody,
    actionLabel: l10n.comingSoon,
  );
}
