---
phase: 2
plan: 02-06-build-login-screen
type: execute
wave: 5
depends_on:
  - 02-05-add-auth-state-provider
files_modified:
  - lib/features/auth/ui/auth_form_shell.dart
  - lib/features/auth/ui/login_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/auth/login_screen_test.dart
autonomous: true
requirements:
  - AUTH-06
---

<objective>
Build the localized Phase 2 login screen with editable server URL, real connection status, email/password form, password visibility, keep-signed-in, reset-password disabled state, error banner, and register navigation callback.
</objective>

<requirements_addressed>
AUTH-06
</requirements_addressed>

<must_haves>
<truths>
- AUTH-06: Login UI supports server field, connected state, email, password visibility toggle, keep-signed-in, forgot link, error handling, and register navigation.
- D-05: Server URL field is editable in Phase 2.
- D-06: HTTP is allowed for local/dev with a clear insecure warning.
- D-07: Connected means a real unauthenticated `/api/v1/status` reachability check.
- D-13: Match `screens-auth.jsx` visual language without social login controls.
- D-14: Omit social login buttons; backend provider/OIDC routes are outside Phase 2 email/password scope.
- D-16: Preserve user-entered input after errors.
- UI-SPEC: max form width 420, localized copy, no social/OIDC buttons, no nested cards.
</truths>
</must_haves>

<threat_model>
<assets>
- credentials entered into the form
- custom server URL
- backend error details
</assets>
<threats>
- HIGH: Submitting credentials to an invalid or unintended server URL.
- MEDIUM: Static connected chip misleads users before credential submission.
- MEDIUM: Hardcoded English copy breaks Arabic/RTL support.
- MEDIUM: Error handling that clears form state causes repeated credential entry.
</threats>
<mitigations>
- Validate URL before connection check and submit.
- Connection chip must be driven by repository status check.
- Add all login strings to English and Arabic ARB files.
- Widget tests verify field preservation after auth error.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add shared auth form shell and localized login copy</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_colors.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Create `lib/features/auth/ui/auth_form_shell.dart` with:
- `Scaffold`/`SafeArea`-compatible content wrapper.
- `SingleChildScrollView`.
- centered `ConstrainedBox(maxWidth: 420)`.
- mobile direct form surface and desktop/tablet optional single `HoomiCard`.
- compact Hoomi mark using official asset if present, otherwise `Icons.home_rounded` in a primary-container tile.

Add missing English and Arabic ARB keys from the UI-SPEC login copy table, including:
`loginHeading`, `loginBody`, `serverUrlHelper`, `checkServerConnection`, `connectionChecking`, `serverNotReachable`, `invalidServerUrlError`, `insecureHttpWarning`, `showPassword`, `hidePassword`, `resetPassword`, `signInToHoomi`, `newToHoomi`, `createAccount`, `signingIn`, `loginBackendError`.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/ui/auth_form_shell.dart` exits 0.
- `grep -q "SingleChildScrollView" lib/features/auth/ui/auth_form_shell.dart` exits 0.
- `grep -q "maxWidth: 420" lib/features/auth/ui/auth_form_shell.dart` exits 0.
- `grep -q "Icons.home_rounded" lib/features/auth/ui/auth_form_shell.dart` exits 0.
- `grep -q "loginHeading" lib/l10n/app_en.arb` exits 0.
- `grep -q "loginHeading" lib/l10n/app_ar.arb` exits 0.
- `grep -q "signInToHoomi" lib/l10n/app_en.arb` exits 0.
- `grep -q "insecureHttpWarning" lib/l10n/app_ar.arb` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build login screen interactions</title>
<read_first>
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/data/auth_repository.dart`
- `lib/core/api/server_url.dart`
- `lib/core/api/server_config_provider.dart`
- `lib/features/auth/ui/auth_form_shell.dart`
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
</read_first>
<action>
Create `lib/features/auth/ui/login_screen.dart`.

Required constructor/callback shape:
- `VoidCallback onCreateAccount`
- optional `VoidCallback? onResetPassword` or disabled reset link behavior

Screen behavior:
- server URL field defaults to saved/current server URL.
- `Check Server Connection` validates the URL, saves or stages the normalized server URL, calls `AuthRepository.checkServerStatus`, and displays visible checking/connected/unreachable/invalid/insecure states.
- email and password fields validate non-empty, email-like input for email, and non-empty password.
- password visibility toggle uses semantic labels `showPassword` and `hidePassword`.
- keep-signed-in checkbox passes its value to `authController.login`.
- failed auth displays localized top-level backend error banner and preserves server/email/password/checkbox values.
- reset password link is disabled or visibly not-yet-available; it must not navigate to a missing screen.
- no social/OIDC login controls.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "class LoginScreen" lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "checkServerStatus" lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "validateServerUrl" lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "obscureText" lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "keepMeSignedIn" lib/features/auth/ui/login_screen.dart` exits 0.
- `grep -q "loginBackendError" lib/features/auth/ui/login_screen.dart` exits 0.
- `! grep -qi "google" lib/features/auth/ui/login_screen.dart` exits 0.
- `! grep -qi "github" lib/features/auth/ui/login_screen.dart` exits 0.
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
Run `flutter gen-l10n` after ARB changes. Fix missing placeholder metadata or ARB syntax errors.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `grep -q "String get loginHeading" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "loginHeading" lib/l10n/app_localizations_en.dart` exits 0.
- `grep -q "loginHeading" lib/l10n/app_localizations_ar.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="tdd">
<title>Cover login screen states</title>
<read_first>
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/core/api/server_url.dart`
- `test/app_smoke_test.dart`
</read_first>
<action>
Add `test/features/auth/login_screen_test.dart` with widget tests verifying:
- login heading and server URL field render.
- invalid server URL shows `invalidServerUrlError`.
- HTTP URL shows `insecureHttpWarning`.
- password visibility toggle changes obscure state and exposes semantic label.
- tapping submit with empty fields shows field-level validation.
- auth failure shows `loginBackendError` and preserves email/server input.
- no Google/GitHub/social login text is present.
</action>
<acceptance_criteria>
- `test -f test/features/auth/login_screen_test.dart` exits 0.
- `grep -q "invalidServerUrlError" test/features/auth/login_screen_test.dart` exits 0.
- `grep -q "insecureHttpWarning" test/features/auth/login_screen_test.dart` exits 0.
- `! grep -qi "google" test/features/auth/login_screen_test.dart` exits 0.
- `flutter test test/features/auth/login_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/features/auth/login_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Login screen satisfies AUTH-06 and the UI-SPEC.
- Server connection status is real and stateful.
- Login copy is localized in English and Arabic.
- Failed login does not wipe user-entered form data.
</success_criteria>
