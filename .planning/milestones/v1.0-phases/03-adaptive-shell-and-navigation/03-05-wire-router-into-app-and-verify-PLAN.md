---
phase: 3
plan: 03-05-wire-router-into-app-and-verify
type: execute
wave: 4
depends_on:
  - 03-01-configure-gorouter
  - 03-02-build-adaptive-shell
  - 03-03-build-module-drawer
  - 03-04-add-placeholder-screens-for-all-tab-targets
files_modified:
  - lib/core/app.dart
  - test/app_smoke_test.dart
  - test/core/routing/app_router_test.dart
  - test/core/routing/adaptive_shell_test.dart
  - test/core/routing/module_drawer_test.dart
autonomous: true
requirements:
  - NAV-01
  - NAV-02
  - NAV-03
  - NAV-04
  - NAV-05
  - NAV-06
---

<objective>
Replace the temporary Phase 2 app-root auth switching with `MaterialApp.router`, update smoke coverage, and run full Phase 3 verification.
</objective>

<requirements_addressed>
NAV-01, NAV-02, NAV-03, NAV-04, NAV-05, NAV-06
</requirements_addressed>

<must_haves>
<truths>
- D-01 through D-04: Auth redirects are owned by the router, including intended-location restore, auth-only redirects, session loading, and 2FA enforcement.
- D-05 through D-08: Adaptive shell routing is active after authentication.
- D-09 through D-12: Drawer/sidebar module navigation and footer actions are visible in the authenticated shell.
- D-15: All visible tab and module placeholders have direct routes.
- ROADMAP: Phase 3 verification includes code generation, analysis, and a Linux smoke build/run where feasible.
</truths>
</must_haves>

<threat_model>
<assets>
- app root
- auth routing contract
- full navigation shell
- generated localization outputs
</assets>
<threats>
- HIGH: Old `_AuthRoot` remains and competes with router redirects.
- HIGH: App root omits localization/theme settings while switching to router.
- MEDIUM: App smoke test still asserts Phase 2 temporary login/home behavior only.
- MEDIUM: Generated localization files are stale after ARB additions.
</threats>
<mitigations>
- Remove `_AuthRoot` and route selection from `app.dart`.
- Preserve `onGenerateTitle`, themes, localization delegates, and supported locales in `MaterialApp.router`.
- Update smoke tests to validate router-driven login and authenticated dashboard.
- Run `flutter gen-l10n`, focused routing tests, full test suite, and analyzer.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Switch HoomiApp to MaterialApp.router</title>
<read_first>
- `lib/core/app.dart`
- `lib/core/routing/app_router.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/l10n/app_localizations.dart`
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md`
</read_first>
<action>
Update `lib/core/app.dart` so `HoomiApp`:
- remains a `ConsumerWidget`.
- watches `final router = ref.watch(goRouterProvider);`.
- returns `MaterialApp.router`.
- preserves:
  - `onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle`
  - `theme: AppTheme.lightTheme`
  - `darkTheme: AppTheme.darkTheme`
  - `localizationsDelegates: AppLocalizations.localizationsDelegates`
  - `supportedLocales: AppLocalizations.supportedLocales`
  - `routerConfig: router`
- removes `_AuthRoot` and `_AuthRootState` entirely.
- removes direct imports of `LoginScreen`, `RegisterScreen`, `TwoFactorScreen`, `AuthenticatedPlaceholderScreen`, and `LoadingView` from `app.dart`.
</action>
<acceptance_criteria>
- `grep -q "MaterialApp.router" lib/core/app.dart` exits 0.
- `grep -q "goRouterProvider" lib/core/app.dart` exits 0.
- `grep -q "routerConfig: router" lib/core/app.dart` exits 0.
- `grep -q "AppTheme.lightTheme" lib/core/app.dart` exits 0.
- `grep -q "AppLocalizations.localizationsDelegates" lib/core/app.dart` exits 0.
- `! grep -q "class _AuthRoot" lib/core/app.dart` exits 0.
- `! grep -q "LoginScreen" lib/core/app.dart` exits 0.
- `! grep -q "AuthenticatedPlaceholderScreen" lib/core/app.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Update app smoke test for router-driven app</title>
<read_first>
- `test/app_smoke_test.dart`
- `test/core/routing/app_router_test.dart`
- `lib/core/app.dart`
- `lib/features/auth/auth_controller.dart`
</read_first>
<action>
Update `test/app_smoke_test.dart` to verify:
- unauthenticated app boot renders `Welcome back` and `Sign In to Hoomi`.
- authenticated app boot renders `Dashboard Coming Next`.
- authenticated app can navigate to Items using the primary navigation and render `Items Coming Next` on a compact or expanded test width.

Keep the existing fake token store, fake repository, and server config override pattern. Do not use backend network calls.
</action>
<acceptance_criteria>
- `grep -q "Dashboard Coming Next" test/app_smoke_test.dart` exits 0.
- `grep -q "Items Coming Next" test/app_smoke_test.dart` exits 0.
- `grep -q "authControllerProvider.overrideWith" test/app_smoke_test.dart` exits 0.
- `flutter test test/app_smoke_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Regenerate generated files and run focused Phase 3 tests</title>
<read_first>
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `pubspec.yaml`
- `test/core/routing/app_router_test.dart`
- `test/core/routing/adaptive_shell_test.dart`
- `test/core/routing/module_drawer_test.dart`
- `test/core/widgets/feature_placeholder_view_test.dart`
- `test/app_smoke_test.dart`
</read_first>
<action>
Run:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter test test/core/widgets/feature_placeholder_view_test.dart test/core/routing/app_router_test.dart test/core/routing/adaptive_shell_test.dart test/core/routing/module_drawer_test.dart test/app_smoke_test.dart
```

Fix generated localization, import, router, and test issues without changing Phase 3 scope.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter test test/core/widgets/feature_placeholder_view_test.dart test/core/routing/app_router_test.dart test/core/routing/adaptive_shell_test.dart test/core/routing/module_drawer_test.dart test/app_smoke_test.dart` exits 0.
- `grep -q "openModuleDrawer" lib/l10n/app_localizations.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Run full Phase 3 verification</title>
<read_first>
- `.planning/phases/03-adaptive-shell-and-navigation/03-VALIDATION.md`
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

If `flutter build linux --debug` is blocked by host packages or display/tooling constraints, record the exact blocker in the Phase 3 execution summary. Do not skip earlier automated checks.
</action>
<acceptance_criteria>
- `flutter pub get` exits 0.
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test` exits 0.
- `flutter build linux --debug` exits 0 OR blocker is recorded in the Phase 3 execution summary.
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
- `HoomiApp` uses `MaterialApp.router`.
- Auth redirects and adaptive shell are router-driven.
- All five primary tabs and visible module routes render localized placeholders.
- Phase 3 focused tests, analyzer, and full tests pass before execution is summarized.
</success_criteria>
