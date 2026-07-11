---
phase: 36-auth-ui-restyling
plan: "03"
subsystem: auth-ui
tags: [flutter, ui, auth, fieldgroup, pinput, restyling]
dependency_graph:
  requires: [36-01]
  provides: [register-fieldgroup, twofactor-pinput-v2, forgotpassword-fieldgroup, blocked-fieldgroup]
  affects: [lib/features/auth/ui]
tech_stack:
  added: []
  patterns: [FieldGroup InputDecoration, stacked label, PinTheme v2, HoomiColors extension]
key_files:
  created: []
  modified:
    - lib/features/auth/ui/register_screen.dart
    - lib/features/auth/ui/two_factor_screen.dart
    - lib/features/auth/ui/forgot_password_screen.dart
    - lib/features/auth/ui/blocked_screen.dart
decisions:
  - "BlockedScreen has a TextFormField (reason textarea) — FieldGroup applied (not a no-op)"
  - "Password eye toggle added to RegisterScreen per threat model T-36-03-01 (obscureText preserved)"
  - "TwoFactorScreen Pinput themes defined inline in build() — no separate helper needed (only used once)"
metrics:
  duration: "~12 minutes"
  completed: "2026-05-19T11:29:23Z"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 36 Plan 03: Wave 2 Secondary Screens Field Restyling Summary

FieldGroup InputDecoration applied to RegisterScreen (4 fields), ForgotPasswordScreen (email), and BlockedScreen (reason textarea); TwoFactorScreen Pinput boxes restyled with PinTheme v2 using surfaceAlt/hairlineSoft/accent tokens.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | FieldGroup inputs — RegisterScreen, ForgotPasswordScreen, BlockedScreen | 355e6df | register_screen.dart, forgot_password_screen.dart, blocked_screen.dart |
| 2 | Restyle TwoFactorScreen Pinput boxes | 124287a | two_factor_screen.dart |

## What Was Built

### RegisterScreen
- Stacked label + FieldGroup InputDecoration applied to all 4 fields: name, email, password, groupToken
- Password field: `obscureText: _obscurePassword` with eye toggle `IconButton` (tooltip: `l10n.showPassword` / `l10n.hidePassword`)
- Inter-field gap: `SizedBox(height: 8)` (plan spec)
- All validators, form submission, authControllerProvider calls, AuthErrorBanner preserved

### ForgotPasswordScreen
- Stacked label + FieldGroup on email field
- `_buildForm` updated to accept `HoomiColors colors` parameter
- All existing validators, form key, submission logic unchanged

### BlockedScreen
- **TextFormField confirmed present** (reason textarea, multi-line) — FieldGroup applied
- Stacked label + FieldGroup InputDecoration on reason field
- `_buildContent` updated to accept `HoomiColors colors` parameter
- `alignLabelWithHint: true` removed (replaced by stacked label pattern above field)
- All validators and submission logic preserved

### TwoFactorScreen
- `defaultPinTheme`: surfaceAlt fill, radius:16, hairlineSoft border, 20/w700/ink text
- `focusedPinTheme`: surfaceAlt fill, radius:16, accent border (width:1.5), 20/w700/ink text
- Preserved: `_totpController`, `length: 6`, `_useRecoveryCode` toggle, existing `_submit()` logic
- No `submittedPinTheme` or `errorPinTheme` added (not previously present)

## Verification Results

```
flutter analyze (all 4 files): No issues found!
obscureText count in register_screen.dart: 1 (preserved)
PinTheme count in two_factor_screen.dart: 4 (default + focused, each referenced twice)
colorScheme.* in all 4 files: 0
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing Critical Functionality] Password eye toggle added to RegisterScreen**
- **Found during:** Task 1
- **Issue:** Original RegisterScreen had `obscureText: true` with no toggle, making password invisible and unrecoverable if mistyped during registration. Threat model T-36-03-01 requires obscureText preserved with eye toggle for accessibility.
- **Fix:** Added `_obscurePassword` bool state, eye toggle `IconButton` with `tooltip` using `l10n.showPassword` / `l10n.hidePassword` (keys verified present in app_localizations_en.dart)
- **Files modified:** `lib/features/auth/ui/register_screen.dart`
- **Commit:** 355e6df

**2. [Rule 1 - Bug/Clarification] BlockedScreen has TextFormField — FieldGroup applied**
- **Found during:** Task 1
- **Issue:** Plan stated "If it has NO TextFormField: the file requires no changes". Reading the file revealed it has a TextFormField (reason textarea for unblock requests).
- **Fix:** Applied stacked label + FieldGroup as per the conditional branch in the plan instructions. This is correct behavior per plan.
- **Commit:** 355e6df

## Known Stubs

None — all fields wired to existing controllers and validators.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes. Styling-only changes; existing validators and `obscureText` preserved.

## Self-Check: PASSED

- [x] register_screen.dart exists and modified
- [x] two_factor_screen.dart exists and modified
- [x] forgot_password_screen.dart exists and modified
- [x] blocked_screen.dart exists and modified
- [x] Commit 355e6df exists
- [x] Commit 124287a exists
- [x] All 4 files: `flutter analyze` clean
- [x] No colorScheme.* calls in any file
- [x] obscureText preserved in register
- [x] PinTheme count >= 2 in two_factor_screen
