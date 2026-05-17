---
phase: 2
plan: 02-08-build-2fa-verification-screen
type: execute
wave: 5
depends_on:
  - 02-05-add-auth-state-provider
files_modified:
  - lib/features/auth/ui/two_factor_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/auth/two_factor_screen_test.dart
autonomous: true
requirements:
  - AUTH-08
---

<objective>
Build the localized login-time 2FA screen with six-digit authenticator code entry, recovery-code mode, loading/error states, and pending-token-safe verification behavior.
</objective>

<requirements_addressed>
AUTH-08
</requirements_addressed>

<must_haves>
<truths>
- AUTH-08: 2FA verification UI supports 6-digit code entry with `pinput`.
- D-09: Pending 2FA token remains memory-only and restart requires login again.
- D-10: 2FA verify screen exposes both TOTP and recovery-code methods.
- D-11: Successful 2FA replaces pending token with final token, persists only if keep-signed-in was checked, then loads `/users/self`.
- D-12: Failed 2FA attempts keep user on verify screen and retain pending token.
- Research: backend accepts `method: "totp"` or `method: "recovery"` plus `code`.
</truths>
</must_haves>

<threat_model>
<assets>
- pending login-time 2FA token
- final auth token after successful 2FA
- recovery code input
</assets>
<threats>
- HIGH: Persisting pending token bypasses the intended restart behavior.
- HIGH: Verifying 2FA with wrong method key prevents recovery-code login.
- MEDIUM: Failed 2FA clearing the screen/token creates poor recovery and repeat-login loops.
</threats>
<mitigations>
- Controller owns pending token memory; UI only calls `verifyTwoFactor`.
- Widget tests cover `totp` and `recovery` mode submissions.
- Error state keeps screen and entered mode available.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add localized 2FA copy</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Add missing English and Arabic ARB keys from the UI-SPEC 2FA copy table:
`twoFactorCodeLabel`, `useRecoveryCode`, `useAuthenticatorCode`, `recoveryCodeLabel`, `verifyLoginCode`, `twoFactorLoading`, `twoFactorBackendError`.

If existing `twoFactorTitle` and `twoFactorSubtitle` keys already match the UI-SPEC, keep them and reuse them.
</action>
<acceptance_criteria>
- `grep -q "twoFactorCodeLabel" lib/l10n/app_en.arb` exits 0.
- `grep -q "twoFactorCodeLabel" lib/l10n/app_ar.arb` exits 0.
- `grep -q "useRecoveryCode" lib/l10n/app_en.arb` exits 0.
- `grep -q "useAuthenticatorCode" lib/l10n/app_ar.arb` exits 0.
- `grep -q "twoFactorBackendError" lib/l10n/app_en.arb` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build 2FA screen</title>
<read_first>
- `lib/features/auth/ui/auth_form_shell.dart`
- `lib/features/auth/auth_controller.dart`
- `.planning/phases/02-networking-and-authentication/02-UI-SPEC.md`
- `pubspec.yaml`
</read_first>
<action>
Create `lib/features/auth/ui/two_factor_screen.dart`.

Screen behavior:
- use `AuthFormShell`.
- authenticator mode uses `Pinput` with exactly 6 digits.
- recovery mode uses a normal text field with paste support.
- provide a segmented/toggle control between authenticator and recovery modes.
- submit calls `authController.verifyTwoFactor(method: 'totp', code: code)` in authenticator mode and `method: 'recovery'` in recovery mode.
- show `twoFactorLoading` while verifying.
- show `twoFactorBackendError` on failure and remain on screen.
- do not read or write any token storage directly from the UI.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `grep -q "class TwoFactorScreen" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `grep -q "Pinput" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `grep -q "'totp'" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `grep -q "'recovery'" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `grep -q "verifyTwoFactor" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `! grep -q "AuthTokenStore" lib/features/auth/ui/two_factor_screen.dart` exits 0.
- `! grep -q "secureStorageProvider" lib/features/auth/ui/two_factor_screen.dart` exits 0.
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
- `grep -q "String get twoFactorCodeLabel" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "twoFactorCodeLabel" lib/l10n/app_localizations_en.dart` exits 0.
- `grep -q "twoFactorCodeLabel" lib/l10n/app_localizations_ar.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="tdd">
<title>Cover 2FA screen modes and errors</title>
<read_first>
- `lib/features/auth/ui/two_factor_screen.dart`
- `lib/features/auth/auth_controller.dart`
- `test/features/auth/auth_controller_test.dart`
</read_first>
<action>
Add `test/features/auth/two_factor_screen_test.dart` verifying:
- authenticator mode renders `Pinput`/code entry and submit calls method `totp`.
- recovery toggle renders recovery field and submit calls method `recovery`.
- backend failure shows `twoFactorBackendError`.
- failed verification keeps the screen visible.
- no secure storage/token store imports are used by UI.
</action>
<acceptance_criteria>
- `test -f test/features/auth/two_factor_screen_test.dart` exits 0.
- `grep -q "totp" test/features/auth/two_factor_screen_test.dart` exits 0.
- `grep -q "recovery" test/features/auth/two_factor_screen_test.dart` exits 0.
- `grep -q "twoFactorBackendError" test/features/auth/two_factor_screen_test.dart` exits 0.
- `flutter test test/features/auth/two_factor_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/features/auth/two_factor_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- 2FA screen satisfies AUTH-08 and D-09 through D-12.
- Authenticator and recovery modes submit backend-compatible payloads.
- UI never persists or directly handles auth tokens.
</success_criteria>
