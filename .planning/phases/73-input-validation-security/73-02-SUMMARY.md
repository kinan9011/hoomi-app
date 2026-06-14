---
phase: 73-input-validation-security
plan: "02"
subsystem: auth-validation
tags: [security, l10n, validation, SEC-13, SEC-14]
dependency_graph:
  requires: []
  provides: [passwordTooShort-l10n, emailInvalidFormat-l10n, register-password-min-8, login-email-regex, change-password-min-8]
  affects: [register_screen, login_screen, change_password_screen]
tech_stack:
  added: []
  patterns: [TextFormField-validator, AppLocalizations-l10n, RegExp-email-validation]
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
    - lib/features/auth/ui/register_screen.dart
    - lib/features/auth/ui/login_screen.dart
    - lib/features/settings/ui/change_password_screen.dart
decisions:
  - "Used emailInvalidFormat as new key (not repurposing registerEmailInvalid/loginEmailInvalid) per plan — old keys remain for backward compatibility"
  - "flutter gen-l10n required separately from build_runner — l10n uses its own generator"
metrics:
  duration: "~8 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 73 Plan 02: Input Validator Upgrade Summary

**One-liner:** Regex email validation and 8-char minimum password enforcement on register, login, and change-password screens via l10n-backed inline errors.

## What Was Done

### Task 1 — Add l10n strings (SEC-13, SEC-14)

Added four entries to `app_en.arb`:
- `passwordTooShort` — "Password must be at least 8 characters" (with `@`-metadata)
- `emailInvalidFormat` — "Please enter a valid email address" (with `@`-metadata)

Added matching Arabic translations to `app_ar.arb` (no `@`-metadata, consistent with existing pattern in that file):
- `passwordTooShort` — "يجب أن تكون كلمة المرور 8 أحرف على الأقل"
- `emailInvalidFormat` — "يرجى إدخال عنوان بريد إلكتروني صالح"

Ran `flutter gen-l10n` to regenerate `app_localizations_en.dart` and `app_localizations_ar.dart`.

### Task 2 — Upgrade validators (SEC-13, SEC-14)

**register_screen.dart:**
- Email validator: replaced `contains('@')` check with `RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)` → returns `l10n.emailInvalidFormat` on mismatch
- Password validator: added `value.length < 8` check → returns `l10n.passwordTooShort`

**login_screen.dart:**
- Email validator: replaced `contains('@')` check with same regex → returns `l10n.emailInvalidFormat`
- Empty-field path unchanged: still returns `l10n.loginEmailRequired`

**change_password_screen.dart:**
- New password validator: added `v.length < 8` check after the empty check → returns `l10n.passwordTooShort`
- Current password and confirm password fields left untouched

## Must-Haves Satisfied

| Truth | How Satisfied |
|-------|---------------|
| Register screen rejects passwords < 8 chars with inline error | `register_screen.dart` validator: `if (value.length < 8) return l10n.passwordTooShort` |
| Change-password rejects new passwords < 8 chars with inline error | `change_password_screen.dart` validator: same guard |
| Register screen rejects invalid emails with inline error | `register_screen.dart` uses `RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')` |
| Login screen email validator uses same regex | `login_screen.dart` upgraded identically |
| Error strings in both ARB files | `app_en.arb` and `app_ar.arb` both contain `passwordTooShort` and `emailInvalidFormat` |

## Commits

| Hash | Message |
|------|---------|
| 97a30f1 | feat(73-02): add passwordTooShort and emailInvalidFormat l10n keys (SEC-13, SEC-14) |
| c268dac | feat(73-02): upgrade email/password validators on register, login, change-password screens (SEC-13, SEC-14) |

## Deviations from Plan

**1. [Rule 3 - Blocking] flutter gen-l10n required after ARB edits**
- Build_runner does not regenerate l10n; `flutter gen-l10n` must run separately.
- Ran `flutter gen-l10n` after Task 1 commit, before Task 2 commit.
- Generated `app_localizations_en.dart` and `app_localizations_ar.dart` included in Task 2 commit.

## Verification

- `flutter analyze` on all three screens: **No issues found**
- `grep -c passwordTooShort` on register_screen.dart: **1**
- `grep -c emailInvalidFormat` on login_screen.dart: **1**
- `grep -c passwordTooShort` on change_password_screen.dart: **1**
- Smoke test: pre-existing failures unrelated to this plan (HoomiApp constructor mismatch, ItemsState arg mismatch) — out of scope per deviation rule scope boundary.

## Known Stubs

None. All validators wire directly to l10n keys with no placeholder text.

## Threat Flags

None. No new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- lib/l10n/app_en.arb — FOUND (passwordTooShort, emailInvalidFormat)
- lib/l10n/app_ar.arb — FOUND (passwordTooShort, emailInvalidFormat)
- lib/features/auth/ui/register_screen.dart — FOUND (passwordTooShort, emailInvalidFormat)
- lib/features/auth/ui/login_screen.dart — FOUND (emailInvalidFormat)
- lib/features/settings/ui/change_password_screen.dart — FOUND (passwordTooShort)
- Commits 97a30f1 and c268dac — FOUND in git log
