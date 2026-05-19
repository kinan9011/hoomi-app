---
phase: 41-auth-and-public-flows
plan: "03"
subsystem: auth-ui
tags: [auth, register, l10n, form-validation, terms-checkbox]
dependency_graph:
  requires:
    - lib/l10n/app_en.arb (21 Phase 41 keys from plan 41-01)
  provides:
    - lib/features/auth/ui/register_screen.dart (complete registration form)
  affects: []
tech_stack:
  added: []
  patterns:
    - FormField<bool> wrapping CheckboxListTile for terms acceptance
    - TapGestureRecognizer inline in RichText for ToS link (launchUrl external)
    - Cross-field validator closure comparing confirmPassword to passwordController.text
    - _fieldDecoration() helper matching login_screen.dart pattern (hairlineSoft, surfaceAlt, r=16)
key_files:
  created: []
  modified:
    - lib/features/auth/ui/register_screen.dart
decisions:
  - "D-04: _confirmPasswordController client-side only — RegisterRequest unchanged, server never receives confirm-password"
  - "D-05: Cross-field validator compares _confirmPasswordController.text to _passwordController.text at validation time"
  - "D-06: FormField<bool> with inline TapGestureRecognizer — no disposal needed for inline build() recognizer"
  - "D-REG: _fieldDecoration() copied from login_screen pattern (hairlineSoft border, surfaceAlt fill, r=16) for visual consistency"
metrics:
  duration: "12 minutes"
  completed: "2026-05-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 1
---

# Phase 41 Plan 03: Register Screen — Confirm-Password + Terms Checkbox Summary

**One-liner:** Added confirm-password field with obscure toggle and cross-field mismatch validator, terms-acceptance FormField<bool> with RichText ToS link, and fixed all existing validators to use descriptive l10n error keys.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Fix existing validators + add confirm-password field | ba8aa51 | lib/features/auth/ui/register_screen.dart |
| 2 | Add terms-acceptance checkbox with FormField validator | ba8aa51 | lib/features/auth/ui/register_screen.dart |

## Verification

- flutter analyze: No issues found on register_screen.dart
- Name validator: returns `registerNameRequired` (was: `nameLabel`)
- Email validator: returns `registerEmailRequired` (empty) or `registerEmailInvalid` (no '@') (was: `email`)
- Password validator: returns `registerPasswordRequired` (was: `password`)
- `_confirmPasswordController` declared alongside other controllers; disposed in dispose()
- `_obscureConfirmPassword` bool present; confirm-password field has visibility toggle
- Cross-field validator: empty → `registerConfirmPasswordRequired`; mismatch → `registerPasswordMismatch`
- `_termsAccepted` bool present; FormField<bool> with CheckboxListTile and error text below on failure
- `TapGestureRecognizer` opens `https://hoomi.app/terms` via `launchUrl(externalApplication)` — does not toggle checkbox
- Submit guard `_formKey.currentState!.validate()` already present — FormField<bool> validator called automatically
- RegisterRequest fields unchanged: name, email, password, token only

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] _fieldDecoration used non-existent HoomiColors.borderSubtle**
- **Found during:** Task 1 implementation
- **Issue:** Plan template referenced `colors.borderSubtle` which does not exist in HoomiColors
- **Fix:** Used `colors.hairlineSoft` and `colors.surfaceAlt` matching login_screen.dart's exact _fieldDecoration implementation
- **Files modified:** lib/features/auth/ui/register_screen.dart
- **Commit:** ba8aa51

**2. [Rule 2 - Enhancement] Migrated existing fields to label+Column pattern**
- **Found during:** Task 1 implementation
- **Issue:** Existing name/email/password/groupToken fields used plain `InputDecoration(labelText:)` without HoomiColors styling
- **Fix:** Converted all fields to Column(label Text + SizedBox + TextFormField) pattern matching login_screen and UI-SPEC; added password obscure toggle to existing password field
- **Files modified:** lib/features/auth/ui/register_screen.dart
- **Commit:** ba8aa51

## Known Stubs

None — all form fields are wired and functional.

## Threat Flags

None — no new network endpoints. RegisterRequest unchanged; confirm-password and terms are client-side only.

## Self-Check: PASSED

- lib/features/auth/ui/register_screen.dart: FOUND
- Commit ba8aa51: verified in git log
- flutter analyze: No issues found
