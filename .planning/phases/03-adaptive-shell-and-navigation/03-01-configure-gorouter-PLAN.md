---
phase: 3
plan: 03-01-configure-gorouter
type: execute
wave: 2
depends_on:
  - 03-03-build-module-drawer
  - 03-04-add-placeholder-screens-for-all-tab-targets
files_modified:
  - lib/core/routing/app_router.dart
  - test/core/routing/app_router_test.dart
autonomous: true
requirements:
  - NAV-01
  - NAV-02
  - NAV-04
  - NAV-06
---

<objective>
Create the auth-aware GoRouter route tree with auth routes, 2FA route, loading route, authenticated StatefulShellRoute branches, module placeholder routes, and redirect tests.
</objective>

<requirements_addressed>
NAV-01, NAV-02, NAV-04, NAV-06
</requirements_addressed>

<must_haves>
<truths>
- D-01: Preserve a valid intended protected location through login and restore it after successful authentication; fall back to `/dashboard` if invalid or missing.
- D-02: Authenticated users opening `/login`, `/register`, or `/verify-2fa` redirect to `/dashboard`.
- D-03: While stored session auth is checking, route to localized loading and do not show login or shell content.
- D-04: While 2FA is required, force users to `/verify-2fa`.
- D-08: Each primary tab preserves its own navigation stack via `StatefulShellRoute` branches.
- D-15: Every visible tab and module placeholder has a direct route now.
</truths>
</must_haves>

<threat_model>
<assets>
- auth-gated route tree
- intended redirect location
- protected shell content
</assets>
<threats>
- HIGH: Protected routes render while session check is still running.
- HIGH: Unauthenticated users can open shell or module routes directly.
- HIGH: 2FA-required users can bypass `/verify-2fa`.
- MEDIUM: `from` query accepts auth-only or malformed paths and causes unsafe redirects.
- MEDIUM: Router refresh does not fire when auth state changes.
</threats>
<mitigations>
- Redirect `checkingSession` to a loading route that uses `LoadingView`.
- Treat all shell and module routes as protected.
- Validate intended locations with a helper that only accepts known protected paths.
- Bridge Riverpod auth state into GoRouter `refreshListenable`.
- Add widget tests for every auth state redirect.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create route constants and GoRouter provider</title>
<read_first>
- `lib/core/app.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/auth/ui/register_screen.dart`
- `lib/features/auth/ui/two_factor_screen.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/core/routing/navigation_destinations.dart`
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/scanner/ui/scanner_screen.dart`
- `lib/features/analytics/ui/analytics_screen.dart`
- `lib/features/profile/ui/profile_screen.dart`
</read_first>
<action>
Create `lib/core/routing/app_router.dart` with:
- `final goRouterProvider = Provider<GoRouter>((ref) { ... })`.
- `abstract class AppRoutes` constants: `/loading`, `/login`, `/register`, `/verify-2fa`, `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`, `/settings`.
- a `ValueNotifier<int>` or `ChangeNotifier` refresh bridge wired with `ref.listen(authControllerProvider, (_, __) { refresh.value++; })`.
- `ref.onDispose(refresh.dispose)` and disposal of `GoRouter` if the chosen API needs it.
- `GoRoute` for `/loading` returning `Scaffold(body: LoadingView(message: l10n.sessionLoading, semanticsLabel: l10n.sessionLoading))`.
- `GoRoute` for `/login` returning `LoginScreen(onCreateAccount: () => context.go(AppRoutes.register))`.
- `GoRoute` for `/register` returning `RegisterScreen(onSignIn: () => context.go(AppRoutes.login))`.
- `GoRoute` for `/verify-2fa` returning `TwoFactorScreen`.
- `StatefulShellRoute.indexedStack` for the five branch roots.
- primary branches in exact order: dashboard, items, scan, analytics, profile.
- module and settings routes that return placeholder screens using `FeaturePlaceholderView` and localized module/settings copy.
</action>
<acceptance_criteria>
- `test -f lib/core/routing/app_router.dart` exits 0.
- `grep -q "goRouterProvider" lib/core/routing/app_router.dart` exits 0.
- `grep -q "StatefulShellRoute.indexedStack" lib/core/routing/app_router.dart` exits 0.
- `grep -q "refreshListenable" lib/core/routing/app_router.dart` exits 0.
- `grep -q "LoginScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "RegisterScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "TwoFactorScreen" lib/core/routing/app_router.dart` exits 0.
- `grep -q "/pantry" lib/core/routing/app_router.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Implement redirect rules and intended-location validation</title>
<read_first>
- `lib/core/routing/app_router.dart`
- `lib/features/auth/auth_controller.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md`
</read_first>
<action>
In `app_router.dart`, implement redirect helper logic with these exact outcomes:
- If `auth.status == AuthStatus.checkingSession` and current path is not `/loading`, return `/loading`.
- If `auth.status == AuthStatus.twoFactorRequired` and current path is not `/verify-2fa`, return `/verify-2fa`.
- If `auth.status == AuthStatus.authenticated` and current path is `/login`, `/register`, `/verify-2fa`, or `/loading`, return a sanitized `from` target when valid, otherwise `/dashboard`.
- If `auth.status` is `unauthenticated` or `failure` and current path is protected, return `/login?from=<encoded current location>`.
- If `auth.status == AuthStatus.authenticating`, return `null` so the current auth screen can show loading.

Add a private helper that only treats these paths as valid restore targets:
`/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`, `/settings`, `/pantry`, `/shopping`, `/recipes`, `/3d-printing`, `/subscriptions`, `/chores`, `/equipment`, `/backups`, `/notifications`, `/collections`.

Do not allow `/login`, `/register`, `/verify-2fa`, `/loading`, empty strings, or values that do not start with `/` as restore targets.
</action>
<acceptance_criteria>
- `grep -q "AuthStatus.checkingSession" lib/core/routing/app_router.dart` exits 0.
- `grep -q "AuthStatus.twoFactorRequired" lib/core/routing/app_router.dart` exits 0.
- `grep -q "AuthStatus.authenticated" lib/core/routing/app_router.dart` exits 0.
- `grep -q "from" lib/core/routing/app_router.dart` exits 0.
- `grep -q "/loading" lib/core/routing/app_router.dart` exits 0.
- `grep -q "/collections" lib/core/routing/app_router.dart` exits 0.
- `grep -q "startsWith('/')" lib/core/routing/app_router.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add router redirect and deep-link tests</title>
<read_first>
- `test/features/auth/auth_app_flow_test.dart`
- `test/app_smoke_test.dart`
- `lib/core/routing/app_router.dart`
- `lib/features/auth/auth_controller.dart`
</read_first>
<action>
Create `test/core/routing/app_router_test.dart` using the existing provider override pattern. Cover:
- unauthenticated direct `/dashboard` shows login and the router location includes `/login`.
- unauthenticated direct `/pantry` shows login and preserves `from=/pantry`.
- authenticated direct `/login` redirects to dashboard placeholder.
- checking session direct `/dashboard` renders `Checking your Hoomi session...`.
- 2FA required direct `/dashboard` renders `Two-Factor Verification`.
- authenticated direct routes render placeholders for `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`, `/settings`, `/pantry`, `/shopping`, and `/recipes`.

Run:

```bash
flutter test test/core/routing/app_router_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/core/routing/app_router_test.dart` exits 0.
- `grep -q "/dashboard" test/core/routing/app_router_test.dart` exits 0.
- `grep -q "/pantry" test/core/routing/app_router_test.dart` exits 0.
- `grep -q "Checking your Hoomi session" test/core/routing/app_router_test.dart` exits 0.
- `grep -q "Two-Factor Verification" test/core/routing/app_router_test.dart` exits 0.
- `flutter test test/core/routing/app_router_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/core/routing/app_router_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- GoRouter owns auth and protected-shell routing.
- All Phase 3 primary and module routes are direct-link ready.
- Redirect behavior matches decisions D-01 through D-04.
</success_criteria>
