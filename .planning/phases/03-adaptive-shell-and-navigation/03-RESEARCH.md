# Phase 03 Research: Adaptive Shell and Navigation

**Created:** 2026-05-09
**Phase:** 03 - Adaptive Shell and Navigation

## Research Question

What needs to be known to plan Phase 3 well: GoRouter auth routing, adaptive shell navigation, module drawer/sidebar, route-ready placeholders, localization, and verification against the current Phase 2 auth app.

## Current Code Baseline

- `lib/core/app.dart` currently uses `MaterialApp` with a private `_AuthRoot` widget. It switches directly between session loading, login, register, 2FA, and `AuthenticatedPlaceholderScreen`.
- `lib/features/auth/auth_controller.dart` exposes `AuthStatus.checkingSession`, `unauthenticated`, `authenticating`, `twoFactorRequired`, `authenticated`, and `failure`.
- Login and register are currently widget-callback driven: `LoginScreen(onCreateAccount:)` and `RegisterScreen(onSignIn:)`.
- `TwoFactorScreen` is already route-safe because it only reads `authControllerProvider`.
- `lib/core/theme/breakpoints.dart` already defines Hoomi breakpoints: compact `<600`, medium `<900`, expanded `>=900`.
- `go_router` is already present in `pubspec.yaml` as `^14.8.1`.
- Existing l10n already contains primary labels: `dashboard`, `items`, `scan`, `analytics`, `profile`, `settings`, `signOut`, `signOutOfHoomi`, and `sessionLoading`.

## Recommended Technical Approach

### Router

Use a Riverpod `Provider<GoRouter>` in `lib/core/routing/app_router.dart`.

Recommended route constants:

```dart
abstract class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const verifyTwoFactor = '/verify-2fa';
  static const dashboard = '/dashboard';
  static const items = '/items';
  static const scan = '/scan';
  static const analytics = '/analytics';
  static const profile = '/profile';
  static const settings = '/settings';
}
```

Use `StatefulShellRoute.indexedStack` for the five primary branches so each tab preserves its stack. Each branch root should map directly to one of:

- `/dashboard`
- `/items`
- `/scan`
- `/analytics`
- `/profile`

Auth-only routes stay outside the shell:

- `/login`
- `/register`
- `/verify-2fa`

Use `GoRoute` placeholders for drawer/module destinations. Module routes may live in the same router file initially, backed by a static destination registry so later phases can replace screens without reshaping routes.

### Router Refresh

GoRouter redirects need to react to `authControllerProvider`. Since the current auth controller is a `StateNotifier`, create a small `ChangeNotifier` or `ValueNotifier<int>` bridge inside the router provider and update it from `ref.listen(authControllerProvider, ...)`.

Expected shape:

```dart
final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authControllerProvider, (_, __) {
    refresh.value++;
  });
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.dashboard,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      // redirect logic here
    },
    routes: [...]
  );
});
```

This keeps Phase 2 auth code stable and avoids forcing `AuthController` to implement `ChangeNotifier`.

### Redirect Rules

The redirect logic must encode the Phase 3 decisions exactly:

- `checkingSession` -> `/loading` or a loading route/state. A direct `/loading` route is simplest and testable.
- `unauthenticated` or `failure` on protected routes -> `/login?from=<intendedLocation>`.
- Authenticated users on `/login`, `/register`, or `/verify-2fa` -> `/dashboard`.
- `twoFactorRequired` on any route other than `/verify-2fa` -> `/verify-2fa`.
- After login succeeds, GoRouter redirect should restore the valid `from` protected route when present, otherwise `/dashboard`.

Preserve only valid protected intended locations. Do not restore auth-only routes or arbitrary external URLs.

### Adaptive Shell

Implement under `lib/core/routing/adaptive_shell.dart`.

Use `StatefulNavigationShell` and select layout from `LayoutBuilder` or `BuildContext.breakpoint`:

- compact: `Scaffold` with `AppBar`, hamburger `IconButton`, body, and Material 3 `NavigationBar`.
- medium: `Scaffold` with `AppBar`, hamburger `IconButton`, `Row(NavigationRail, Expanded(body))`.
- expanded: `Scaffold` with `Row(HoomiSidebar, VerticalDivider, Expanded(body))`; no hamburger.

Navigation destinations are fixed and ordered:

1. Dashboard - `Icons.dashboard_outlined`
2. Items - `Icons.inventory_2_outlined`
3. Scan - `Icons.qr_code_scanner_outlined`
4. Analytics - `Icons.analytics_outlined`
5. Profile - `Icons.person_outline`

For branch switching, call:

```dart
navigationShell.goBranch(
  index,
  initialLocation: index == navigationShell.currentIndex,
);
```

This matches the UI-SPEC requirement that reselecting a destination returns the branch to root where GoRouter supports it.

### Module Drawer and Destination Registry

Create a static destination registry in `lib/core/routing/navigation_destinations.dart` so router, shell, drawer, sidebar, and tests share one source of truth.

Primary destinations:

- dashboard, items, scan, analytics, profile

Pinned modules:

- Inventory -> `/items`
- Pantry -> `/pantry`
- Shopping -> `/shopping`
- Recipes -> `/recipes`

All modules:

- 3D Printing -> `/3d-printing`
- Subscriptions -> `/subscriptions`
- Chores -> `/chores`
- Equipment -> `/equipment`
- Backups -> `/backups`
- Notifications -> `/notifications`
- Collections -> `/collections`

Footer:

- Settings -> `/settings`
- Sign out -> call `authControllerProvider.notifier.logout()`

No counts, badges, subscription tiers, upgrade prompts, or dynamic module data should appear in Phase 3.

### Placeholders

Use one reusable `FeaturePlaceholderView` in `lib/core/widgets/feature_placeholder_view.dart`, then add thin wrapper screens:

- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/scanner/ui/scanner_screen.dart`
- `lib/features/analytics/ui/analytics_screen.dart`
- `lib/features/profile/ui/profile_screen.dart`
- module placeholder can use a generic route builder and does not need a future feature folder for each module yet.

The placeholder should render:

- icon
- localized title
- localized body
- optional disabled action with `comingSoon`

It must not read feature data providers.

### Localization

Add ARB keys before running `flutter gen-l10n`.

Required keys include:

- `openModuleDrawer`
- `pinnedModules`
- `allModules`
- `comingSoon`
- `returnToDashboard`
- `routeOpenError`
- `featureComingNext`
- per-placeholder titles and bodies for dashboard, items, scanner, analytics, profile, settings, and module placeholders
- module labels for pantry, shopping, recipes, 3D printing, subscriptions, chores, equipment, backups, notifications, collections, inventory

## Risks and Mitigations

| Risk | Mitigation |
|------|------------|
| Redirect loops between loading/login/shell | Add widget tests around each auth status and route family before/with router wiring. |
| Login/register callbacks conflict with route navigation | Change auth screens to navigate through GoRouter while preserving their existing callback-style behavior as optional fallback only if needed. |
| `from` parameter restores unsafe routes | Only restore paths that start with `/` and are not auth-only paths. |
| Adaptive shell rebuilds lose branch state | Use `StatefulShellRoute.indexedStack`; do not use a plain `ShellRoute` for primary tabs. |
| Drawer modules imply completed features | Use placeholder copy and disabled actions only; no feature data providers, badges, counts, or fake behavior. |
| L10n generation drift | Include `flutter gen-l10n` and generated localization file checks in plan acceptance criteria. |

## Validation Architecture

Phase 3 should use Flutter widget tests as the primary validation mechanism.

Recommended test files:

- `test/core/routing/app_router_test.dart`
- `test/core/routing/adaptive_shell_test.dart`
- `test/core/routing/module_drawer_test.dart`
- `test/core/widgets/feature_placeholder_view_test.dart`
- update `test/app_smoke_test.dart`

Required test coverage:

- unauthenticated protected route redirects to `/login` and preserves a valid `from`.
- authenticated auth-only route redirects to `/dashboard`.
- session checking renders localized loading.
- 2FA required redirects to `/verify-2fa`.
- direct links to `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`, `/settings`, `/pantry`, `/shopping`, and `/recipes` render placeholders.
- compact width shows `NavigationBar`.
- medium width shows `NavigationRail`.
- expanded width shows permanent sidebar and no hamburger.
- module drawer shows pinned modules, all modules, settings, and sign out.
- sign out calls `AuthController.logout`.

Recommended commands:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter test test/core/routing test/core/widgets/feature_placeholder_view_test.dart test/app_smoke_test.dart
flutter analyze --no-fatal-infos
flutter test
flutter build linux --debug
```

## Research Complete

Phase 3 can be planned as five executable plans matching the roadmap:

1. Configure GoRouter and redirect tests.
2. Build the adaptive shell.
3. Build the module drawer/sidebar destination registry.
4. Add reusable placeholders and route-ready feature screens.
5. Wire `MaterialApp.router`, regenerate, and verify.
