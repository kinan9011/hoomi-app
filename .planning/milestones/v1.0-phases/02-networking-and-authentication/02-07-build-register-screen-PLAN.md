---
phase: 2
plan: 02-07-build-register-screen
type: execute
wave: 5
depends_on:
  - 02-05-add-auth-state-provider
files_modified:
  - lib/features/auth/ui/register_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/auth/register_screen_test.dart
autonomous: true
requirements:
  - AUTH-07
---

<objective>
Build the localized registration screen with name, email, password, optional group token, validation, loading/error states, success handling, and navigation back to login.
</objective>

<requirements_addressed>
AUTH-07
</requirements_addressed>

<must_haves>
<truths>
- AUTH-07: Register UI supports name, email, password, optional group token, loading, and error handling.
- Research: registration payload uses JSON key `token` for optional group token.
- Research: registration returns 204; UI should show a localized success message if returning to login.
- UI-SPEC: registration uses max-width auth shell, localized copy, no social/OIDC controls.
</truths>
</must_haves>

<threat_model>
<assets>
- registration credentials
- invitation/group token
- backend validation errors
</assets>
<threats>
- MEDIUM: Treating optional group token as required blocks open registration.
- MEDIUM: Wrong payload key for group token prevents invite-based registration.
- MEDIUM: Hardcoded registration copy breaks Arabic support.
</threats>
<mitigations>
- Field validation requires only name/email/password.
- Repository model already maps group token to `token`; UI passes nullable/empty token correctly.
- Widget tests cover optional token behavior and localized copy.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add localized registration copy</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Add missing English and Arabic ARB keys from the UI-SPEC register copy table:
`registerHeading`, `registerBody`, `nameLabel`, `groupTokenLabel`, `groupTokenHelper`, `createAccountCta`, `registerLoading`, `registerSuccess`, `registerBackendError`, `alreadyHaveAccount`, `signInInstead`.
</action>
<acceptance_criteria>
- `grep -q "registerHeading" lib/l10n/app_en.arb` exits 0.
- `grep -q "registerHeading" lib/l10n/app_ar.arb` exits 0.
- `grep -q "groupTokenHelper" lib/l10n/app_en.arb` exits 0.
- `grep -q "registerSuccess" lib/l10n/app_ar.arb` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build register screen</title>
<read_first>
- `lib/features/auth/ui/auth_form_shell.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/models/auth_models.dart`
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
</read_first>
<action>
Create `lib/features/auth/ui/register_screen.dart`.

Required constructor/callback shape:
- `VoidCallback onSignIn`
- optional callback for successful registration if app wiring needs to show login success.

Screen behavior:
- render name, email, password, and optional group token fields.
- require name, email, and password.
- do not require group token when empty.
- call `authController.register(RegisterRequest(...))`.
- show localized loading label `registerLoading`.
- show localized top-level error banner `registerBackendError` on backend failure.
- preserve name/email/group token after errors.
- navigate/callback to login after success and expose `registerSuccess`.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/ui/register_screen.dart` exits 0.
- `grep -q "class RegisterScreen" lib/features/auth/ui/register_screen.dart` exits 0.
- `grep -q "RegisterRequest" lib/features/auth/ui/register_screen.dart` exits 0.
- `grep -q "groupToken" lib/features/auth/ui/register_screen.dart` exits 0.
- `grep -q "registerBackendError" lib/features/auth/ui/register_screen.dart` exits 0.
- `grep -q "registerSuccess" lib/features/auth/ui/register_screen.dart` exits 0.
- `! grep -qi "google" lib/features/auth/ui/register_screen.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Regenerate localization outputs</title>
<read_first>
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Run `flutter gen-l10n` and fix ARB/generation issues.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `grep -q "String get registerHeading" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "registerHeading" lib/l10n/app_localizations_en.dart` exits 0.
- `grep -q "registerHeading" lib/l10n/app_localizations_ar.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="tdd">
<title>Cover register screen behavior</title>
<read_first>
- `lib/features/auth/ui/register_screen.dart`
- `lib/features/auth/auth_controller.dart`
- `test/features/auth/login_screen_test.dart`
</read_first>
<action>
Add `test/features/auth/register_screen_test.dart` verifying:
- registration heading renders.
- name/email/password are required.
- group token can be empty without field error.
- submit constructs a `RegisterRequest` with nullable/empty token.
- backend failure shows `registerBackendError`.
- success exposes `registerSuccess` or triggers expected login navigation callback.
</action>
<acceptance_criteria>
- `test -f test/features/auth/register_screen_test.dart` exits 0.
- `grep -q "registerBackendError" test/features/auth/register_screen_test.dart` exits 0.
- `grep -q "groupToken" test/features/auth/register_screen_test.dart` exits 0.
- `grep -q "registerSuccess" test/features/auth/register_screen_test.dart` exits 0.
- `flutter test test/features/auth/register_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/features/auth/register_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Register screen satisfies AUTH-07.
- Optional group token stays optional.
- Registration copy is localized.
- Success/error states are visible and test-covered.
</success_criteria>
