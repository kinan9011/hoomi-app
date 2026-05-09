---
phase: 2
plan: 02-09-wire-auth-into-app-and-verify
type: execute
wave: 6
depends_on:
  - 02-06-build-login-screen
  - 02-07-build-register-screen
  - 02-08-build-2fa-verification-screen
files_modified:
  - lib/core/app.dart
  - lib/features/auth/ui/authenticated_placeholder_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/app_smoke_test.dart
  - test/features/auth/auth_app_flow_test.dart
autonomous: true
requirements:
  - AUTH-01
  - AUTH-02
  - AUTH-03
  - AUTH-04
  - AUTH-05
  - AUTH-06
  - AUTH-07
  - AUTH-08
---

<objective>
Wire the Phase 2 auth state into the app root, add the temporary authenticated placeholder/profile-summary screen with logout, regenerate code/localization, and run full Phase 2 verification.
</objective>

<requirements_addressed>
AUTH-01, AUTH-02, AUTH-03, AUTH-04, AUTH-05, AUTH-06, AUTH-07, AUTH-08
</requirements_addressed>

<must_haves>
<truths>
- D-15: After successful authentication, show a localized authenticated placeholder/profile-summary screen with logout.
- D-15: Do not build Phase 3 navigation shell or dashboard preview.
- UI-SPEC: session-check loading state uses localized `Checking your Hoomi session...`.
- UI-SPEC: authenticated placeholder shows user identity first and logout second.
- ROADMAP: full phase verification includes code generation, analysis, and Linux smoke run/build where feasible.
</truths>
</must_haves>

<threat_model>
<assets>
- authenticated app entry point
- logout action
- user profile summary
- Phase 3 navigation boundary
</assets>
<threats>
- HIGH: Showing authenticated content before session check finishes.
- HIGH: Failing to clear token on logout leaves app authenticated after local sign-out.
- MEDIUM: Building GoRouter shell early creates Phase 3 coupling and scope creep.
- MEDIUM: L10n/build generation drift can leave generated files stale.
</threats>
<mitigations>
- App root renders loading while auth state is checking.
- Logout button calls `authController.logout`.
- Keep `MaterialApp` home switching; no `MaterialApp.router` or GoRouter routes.
- Run gen-l10n, build_runner, analyze, test, and Linux build/smoke.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add authenticated placeholder copy and screen</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/features/auth/models/auth_models.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Add missing English and Arabic ARB keys:
`sessionLoading`, `authenticatedHeading`, `authenticatedBody`, `signOutOfHoomi`.

Create `lib/features/auth/ui/authenticated_placeholder_screen.dart` that:
- accepts or reads authenticated `AuthUser`;
- shows user name first and email second when available;
- shows localized `authenticatedHeading` and `authenticatedBody`;
- has a primary or outlined `signOutOfHoomi` action wired to `authController.logout`;
- uses one max-width 420 surface/card as allowed by UI-SPEC;
- does not show dashboard cards, tabs, module drawer, or shell navigation.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `grep -q "class AuthenticatedPlaceholderScreen" lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `grep -q "authenticatedHeading" lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `grep -q "signOutOfHoomi" lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `grep -q "logout" lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `! grep -q "GoRouter" lib/features/auth/ui/authenticated_placeholder_screen.dart` exits 0.
- `grep -q "sessionLoading" lib/l10n/app_en.arb` exits 0.
- `grep -q "authenticatedHeading" lib/l10n/app_ar.arb` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Switch app home by auth state</title>
<read_first>
- `lib/core/app.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/auth/ui/register_screen.dart`
- `lib/features/auth/ui/two_factor_screen.dart`
- `lib/features/auth/ui/authenticated_placeholder_screen.dart`
- `lib/core/widgets/loading_view.dart`
</read_first>
<action>
Update `lib/core/app.dart` to keep `MaterialApp` and select `home` from `authControllerProvider`.

Required routes/states without GoRouter:
- checking session => `LoadingView(message: l10n.sessionLoading, semanticsLabel: l10n.sessionLoading)`
- unauthenticated/login mode => `LoginScreen`
- register mode => `RegisterScreen`
- two-factor required => `TwoFactorScreen`
- authenticated => `AuthenticatedPlaceholderScreen`

Implement minimal local app-level view selection for login/register switching if needed. Do not use `MaterialApp.router`, `GoRouter`, shell routes, bottom navigation, navigation rail, sidebar, or dashboard preview.
</action>
<acceptance_criteria>
- `grep -q "authControllerProvider" lib/core/app.dart` exits 0.
- `grep -q "LoginScreen" lib/core/app.dart` exits 0.
- `grep -q "RegisterScreen" lib/core/app.dart` exits 0.
- `grep -q "TwoFactorScreen" lib/core/app.dart` exits 0.
- `grep -q "AuthenticatedPlaceholderScreen" lib/core/app.dart` exits 0.
- `grep -q "sessionLoading" lib/core/app.dart` exits 0.
- `! grep -q "MaterialApp.router" lib/core/app.dart` exits 0.
- `! grep -q "GoRouter" lib/core/app.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Regenerate localization and codegen outputs</title>
<read_first>
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/features/auth/models/auth_models.dart`
- `lib/features/auth/auth_controller.dart`
</read_first>
<action>
Run:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```

Fix generated-file, Riverpod, Freezed, json_serializable, and analyzer issues without changing locked backend payload keys.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `grep -q "String get sessionLoading" lib/l10n/app_localizations.dart` exits 0.
- `test -f lib/features/auth/models/auth_models.freezed.dart` exits 0.
- `test -f lib/features/auth/models/auth_models.g.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="tdd">
<title>Update smoke tests and cover app auth switching</title>
<read_first>
- `test/app_smoke_test.dart`
- `lib/core/app.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/ui/authenticated_placeholder_screen.dart`
</read_first>
<action>
Update `test/app_smoke_test.dart` so the new default app renders the localized login screen or session-loading-to-login state instead of the Phase 1 setup placeholder.

Add `test/features/auth/auth_app_flow_test.dart` verifying:
- checking state renders `sessionLoading`.
- unauthenticated state renders login screen.
- register view can be reached from login create-account action.
- 2FA state renders `TwoFactorScreen`.
- authenticated state renders user name/email and `signOutOfHoomi`.
- logout action calls controller logout and returns to login/unauthenticated state.
</action>
<acceptance_criteria>
- `grep -q "Welcome back" test/app_smoke_test.dart` exits 0 OR `grep -q "loginHeading" test/app_smoke_test.dart` exits 0.
- `test -f test/features/auth/auth_app_flow_test.dart` exits 0.
- `grep -q "sessionLoading" test/features/auth/auth_app_flow_test.dart` exits 0.
- `grep -q "signOutOfHoomi" test/features/auth/auth_app_flow_test.dart` exits 0.
- `flutter test test/app_smoke_test.dart test/features/auth/auth_app_flow_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="05" type="execute">
<title>Run full Phase 2 verification</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-VALIDATION.md`
- `.planning/ROADMAP.md`
- `pubspec.yaml`
- `analysis_options.yaml`
</read_first>
<action>
Run the full verification sequence:

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test
flutter build linux --debug
```

If `flutter build linux --debug` is blocked by missing host packages, record the exact blocker in Phase 2 summary during execution. Do not skip earlier automated checks.
</action>
<acceptance_criteria>
- `flutter pub get` exits 0.
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test` exits 0.
- `flutter build linux --debug` exits 0 OR blocker is recorded in the Phase 2 execution summary.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter pub get`
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test`
- `flutter build linux --debug`
</verification>

<success_criteria>
- App boots into the auth flow instead of the Phase 1 placeholder.
- Authenticated state shows only the temporary profile-summary placeholder.
- Logout returns to unauthenticated login.
- All Phase 2 requirements have implementation plans and verification coverage.
</success_criteria>
