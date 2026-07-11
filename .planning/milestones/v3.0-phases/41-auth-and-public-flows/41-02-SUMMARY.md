---
phase: 41-auth-and-public-flows
plan: 02
subsystem: auth-ui
tags: [validation, l10n, auth, two-factor]
dependency_graph:
  requires: [41-01]
  provides: [AUTH-01-validators]
  affects: [login_screen, forgot_password_screen, two_factor_screen]
tech_stack:
  added: []
  patterns: [form-validation, l10n-error-messages, submit-guard]
key_files:
  created: []
  modified:
    - lib/features/auth/ui/login_screen.dart
    - lib/features/auth/ui/forgot_password_screen.dart
    - lib/features/auth/ui/two_factor_screen.dart
decisions:
  - "D-01: Validators return descriptive l10n keys (loginEmailRequired, loginEmailInvalid, loginPasswordRequired, forgotPasswordEmailRequired, forgotPasswordEmailInvalid, twoFactorCodeRequired) — not field labels"
  - "D-03: TwoFactorScreen — _formKey.currentState!.validate() guard added before _submit() body"
  - "Pinput (TOTP) has no Form validator support; added explicit empty-code check after formKey.validate() for TOTP path"
metrics:
  duration: 10m
  completed: 2026-05-20
  tasks_completed: 3
  tasks_total: 3
  files_modified: 3
---

# Phase 41 Plan 02: Auth Field Validators Summary

**One-liner:** Replaced field-label validator returns with descriptive l10n error keys on all three auth screens; added Form+submit guard to TwoFactorScreen.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Fix validators in login_screen.dart | 6309e19 | lib/features/auth/ui/login_screen.dart |
| 2 | Fix validator in forgot_password_screen.dart | 1c5e427 | lib/features/auth/ui/forgot_password_screen.dart |
| 3 | Fix validator + submit guard in two_factor_screen.dart | 8b24f12 | lib/features/auth/ui/two_factor_screen.dart |

## What Was Done

**Task 1 — login_screen.dart:**
- Email validator: was `return l10n.email` for both empty+no-@ cases → now returns `l10n.loginEmailRequired` (empty) and `l10n.loginEmailInvalid` (no @) separately
- Password validator: was `return l10n.password` → now returns `l10n.loginPasswordRequired`
- Submit guard (`_formKey.currentState!.validate()`) was already present — not touched

**Task 2 — forgot_password_screen.dart:**
- Email validator: was `return l10n.email` for both cases → now returns `l10n.forgotPasswordEmailRequired` (empty) and `l10n.forgotPasswordEmailInvalid` (no @)

**Task 3 — two_factor_screen.dart:**
- Added `_formKey = GlobalKey<FormState>()` field
- Wrapped Column child in `Form(key: _formKey, child: ...)`
- Recovery code `TextField` → `TextFormField` with validator returning `l10n.twoFactorCodeRequired`
- `_submit()` now calls `if (!_formKey.currentState!.validate()) return Future.value();` before proceeding
- Additional `if (code.isEmpty) return Future.value();` guard for TOTP (Pinput) path, since Pinput does not integrate with Flutter's Form validation

## Deviations from Plan

**1. [Rule 2 - Missing Guard] Added explicit empty-code check for TOTP path**
- **Found during:** Task 3
- **Issue:** The plan required `_formKey.currentState!.validate()` before submit; however, the TOTP field uses `Pinput` widget which does not participate in Form validation. The `Form.validate()` call only covers the recovery code `TextFormField`.
- **Fix:** Added `if (code.isEmpty) return Future.value();` after the form validate guard, covering both TOTP and recovery paths.
- **Files modified:** lib/features/auth/ui/two_factor_screen.dart
- **Commit:** 8b24f12

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundaries introduced.

## Self-Check: PASSED

- lib/features/auth/ui/login_screen.dart: exists, flutter analyze clean
- lib/features/auth/ui/forgot_password_screen.dart: exists, flutter analyze clean
- lib/features/auth/ui/two_factor_screen.dart: exists, flutter analyze clean
- Commits 6309e19, 1c5e427, 8b24f12: all present in git log
