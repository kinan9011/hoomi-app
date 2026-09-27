import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/_shared/currencies/currencies_controller.dart';
import '../../features/_shared/providers.dart';
import '../../features/auth/auth_controller.dart';
import '../../features/onboarding/data/onboarding_notifier.dart';
import 'generated/manifest.dart';

/// Auth-aware redirect used by go_router's top-level `redirect:` callback.
///
/// Returns a redirect target (path or path?query=…) when the navigation
/// request must be rerouted, or `null` to allow navigation to proceed.
String? authRedirect(Ref ref, GoRouterState state) {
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

  if (auth.status == AuthStatus.blocked && currentLocation != Routes.blocked_) {
    return Routes.blocked_;
  }

  if (auth.status == AuthStatus.authenticated) {
    if (currentLocation.startsWith('/admin') &&
        auth.user?.isSuperuser != true) {
      return Routes.dashboard_;
    }
    // Currencies gate: bounce to bootstrap until the list lands.
    final currencies = ref.read(currenciesControllerProvider);
    final onBootstrap = currentLocation == Routes.currenciesBootstrap_;
    if (currencies.isEmpty && !onBootstrap) {
      return Routes.currenciesBootstrap_;
    }
    if (onBootstrap) {
      // Bootstrap finished loading and routed us forward; the guard above
      // already short-circuits, but explicit handling avoids re-entering the
      // gate after refresh() succeeds.
      return null;
    }
    if (_authOnlyPaths.contains(currentLocation) ||
        currentLocation == Routes.loading_) {
      return redirectTarget ?? Routes.dashboard_;
    }

    // Module gate: bounce to /dashboard if the user navigated to a route whose
    // module isn't in their enabledModules set.
    final moduleRedirect = _moduleRedirect(ref, currentLocation);
    if (moduleRedirect != null) return moduleRedirect;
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
}

const _authOnlyPaths = <String>{
  Routes.login_,
  Routes.register_,
  Routes.verifyTwoFactor_,
  Routes.forgotPassword_,
  Routes.blocked_,
  Routes.currenciesBootstrap_,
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
  Routes.pantryLocations_,
  Routes.pantryFoodCategories_,
  Routes.pantrySupplies_,
  Routes.pantrySuppliesNew_,
  Routes.pantrySuppliesCategories_,
  Routes.shoppingRoot_,
  Routes.shoppingNew_,
  Routes.shoppingStores_,
  Routes.shoppingStoreNew_,
  Routes.shoppingAnalytics_,
  Routes.recipesRoot_,
  Routes.recipesNew_,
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
  Routes.notifications_,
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
  Routes.wardrobeRoot_,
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
      path.startsWith('${Routes.subscriptionTrackerRoot_}/') ||
      path.startsWith('${Routes.wardrobeRoot_}/');
}

String? _moduleRedirect(Ref ref, String path) {
  // ponytail: enabledModulesProvider is now device-local. Wait for its async
  // load() before deciding; until then the controller holds only core modules,
  // which would bounce every optional-module route to /dashboard.
  final notifier = ref.read(enabledModulesControllerProvider.notifier);
  if (!notifier.loaded) return null;
  final enabled = ref.read(enabledModulesProvider);
  return moduleRedirectForPath(path, enabled);
}

/// Pure helper: returns a redirect path when [path]'s manifest module isn't in
/// [enabled]; null when navigation is allowed.
@visibleForTesting
String? moduleRedirectForPath(String path, Set<String> enabled) {
  final resolved = resolvePathModule(path);
  if (resolved == null) return null;
  if (isManifestModuleAllowed(resolved, enabled)) return null;
  // Dashboard reads `moduleOff` to tell the user why they landed there.
  final moduleId = resolved == 'threeDPrinting' ? 'printing' : resolved;
  return '${Routes.dashboard_}?moduleOff=$moduleId';
}

/// Resolves a request path to the specific module that gates it (or null when
/// the path is not module-gated).
///
/// Pantry subroutes need finer-grained resolution than the manifest's parent
/// `'pantry'` module string: `/pantry/food*` is gated by `food`, supplies by
/// `supplies`, etc. Anything else falls back to the manifest's module string.
String? resolvePathModule(String path) {
  // ponytail: ordered longest-prefix match covers all pantry children; the
  // manifest has no deeper prefix overlap so a table beats a regex fan-out.
  if (path == '/pantry' ||
      path.startsWith('/pantry/food') ||
      path.startsWith('/pantry/supplies')) {
    if (path.startsWith('/pantry/food')) return 'food';
    if (path.startsWith('/pantry/supplies')) return 'supplies';
    return 'pantry';
  }

  RouteSpec? spec;
  for (final r in routeManifest) {
    if (r.path == path) {
      spec = r;
      break;
    }
  }
  if (spec == null) {
    final parents = <RouteSpec>[];
    for (final r in routeManifest) {
      if (r.path != '/' && path.startsWith('${r.path}/')) {
        parents.add(r);
      }
    }
    if (parents.isEmpty) return null;
    parents.sort((a, b) => b.path.length.compareTo(a.path.length));
    spec = parents.first;
  }

  final module = spec.module;
  if (module == 'standalone' || module == 'footer') return null;
  return module;
}

/// True if a manifest module string is allowed through for the given enabled
/// set. Modules that aren't tracked per-user (core app sections, admin,
/// standalone subroutes, footer) are always allowed.
@visibleForTesting
bool isManifestModuleAllowed(String manifestModule, Set<String> enabled) {
  switch (manifestModule) {
    case 'dashboard':
    case 'items':
    case 'locations':
    case 'tags':
    case 'settings':
    case 'more':
    case 'profile':
    case 'appearance':
    case 'billing':
    case 'notifications':
    case 'apiKeys':
    case 'admin':
    case 'standalone':
    case 'footer':
      return true;
    case 'threeDPrinting':
      return enabled.contains('printing');
    case 'pantry':
      return enabled.contains('food') ||
          enabled.contains('supplies') ||
          enabled.contains('shopping') ||
          enabled.contains('recipes');
    case 'food':
      return enabled.contains('food');
    case 'supplies':
      return enabled.contains('supplies');
    case 'shopping':
      return enabled.contains('shopping');
    case 'recipes':
      return enabled.contains('recipes');
    default:
      return enabled.contains(manifestModule);
  }
}
