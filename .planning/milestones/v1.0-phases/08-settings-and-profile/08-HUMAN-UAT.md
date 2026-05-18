---
status: partial
phase: 08-settings-and-profile
source: [08-VERIFICATION.md]
started: 2026-05-14T00:15:00.000Z
updated: 2026-05-14T00:15:00.000Z
---

## Current Test

[awaiting human testing]

## Tests

### 1. Theme persistence across cold restart
expected: Selecting Dark/Light/System theme in Settings → Appearance persists after killing and reopening the app. MaterialApp.themeMode reflects the saved value on startup.
result: [pending]

### 2. Locale persistence across cold restart
expected: Switching language (AR/EN) in Settings persists after killing and reopening the app. MaterialApp.locale reflects the saved value; RTL layout applies for Arabic.
result: [pending]

### 3. Profile save state liveness
expected: Editing display name in EditProfileScreen and tapping Save shows a success SnackBar and the ProfileScreen immediately reflects the updated name without requiring a manual reload.
result: [pending]

### 4. Change-password live API round-trip
expected: Submitting correct current password + new password in ChangePasswordScreen succeeds (200 from backend), shows success SnackBar, and clears the form. Wrong current password shows an error.
result: [pending]

### 5. LicensePage navigation
expected: Tapping the OSS Licenses row in AboutScreen launches Flutter's built-in LicensePage with package license entries visible.
result: [pending]

### 6. Form mismatch error display
expected: In ChangePasswordScreen, entering mismatching new passwords and tapping Submit shows the inline validation error "Passwords do not match" without making an API call.
result: [pending]

## Summary

total: 6
passed: 0
issues: 0
pending: 6
skipped: 0
blocked: 0

## Gaps
