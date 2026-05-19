---
phase: 08-settings-and-profile
plan: "03"
subsystem: settings-ui
tags:
  - riverpod
  - settings
  - flutter
  - l10n
  - go_router
dependency_graph:
  requires:
    - lib/features/settings/data/theme_mode_notifier.dart
    - lib/features/settings/data/locale_notifier.dart
    - lib/features/settings/data/settings_repository.dart
    - lib/features/auth/auth_controller.dart
    - lib/core/api/server_config_provider.dart
    - lib/core/env.dart
  provides:
    - SettingsScreen (/settings route — five sections)
    - ChangePasswordScreen (/settings/change-password sub-route)
    - ThemeSelectorTile (SegmentedButton, wires themeModeNotifierProvider)
    - LanguageSelectorTile (SegmentedButton, wires localeNotifierProvider)
    - NotificationToggleTile (SwitchListTile, persists to SharedPreferences)
    - ServerUrlStubTile (disabled TextFormField, no write path)
    - AppRoutes.settingsEditProfile/settingsChangePassword/settingsAbout constants
  affects:
    - lib/core/routing/app_router.dart (/settings nested routes, protected paths)
    - lib/l10n/app_en.arb (26 new keys)
    - lib/l10n/app_ar.arb (26 new keys)
tech_stack:
  added: []
  patterns:
    - ConsumerWidget with SegmentedButton for theme/locale selection
    - ConsumerStatefulWidget with initState async load for NotificationToggleTile
    - ConsumerStatefulWidget with GlobalKey<FormState> + TextEditingController dispose pattern
    - _isSubmitting guard pattern (T-08-03-01)
    - GoRoute nested children with relative paths (change-password, no leading slash)
    - _isProtectedPath prefix check for /settings/* paths
key_files:
  created:
    - lib/features/settings/ui/settings_screen.dart
    - lib/features/settings/ui/change_password_screen.dart
    - lib/features/settings/ui/widgets/theme_selector_tile.dart
    - lib/features/settings/ui/widgets/language_selector_tile.dart
    - lib/features/settings/ui/widgets/notification_toggle_tile.dart
    - lib/features/settings/ui/widgets/server_url_stub_tile.dart
    - test/features/settings/change_password_screen_test.dart
  modified:
    - lib/core/routing/app_router.dart (nested routes, AppRoutes constants, protected paths)
    - lib/l10n/app_en.arb (26 settings/password/about keys)
    - lib/l10n/app_ar.arb (26 settings/password/about keys)
    - lib/l10n/app_localizations.dart (regenerated)
    - lib/l10n/app_localizations_en.dart (regenerated)
    - lib/l10n/app_localizations_ar.dart (regenerated)
decisions:
  - "LanguageSelectorTile uses SegmentedButton instead of RadioListTile — RadioListTile.groupValue/onChanged deprecated in Flutter v3.32+; SegmentedButton is the current idiomatic API"
  - "NotificationToggleTile uses serverPreferencesStoreProvider (not appPreferencesStoreProvider) to read/write notifications_enabled — plan specifies serverPreferencesStoreProvider access; both are SharedPreferencesServerStore instances"
  - "ServerUrlStubTile uses ConsumerStatefulWidget to async-load the stored URL on initState — keeps widget stateless for reads while respecting the no-write constraint"
  - "app_router.dart: edit-profile and about GoRoute children NOT added — per plan spec to avoid forward-reference compile errors; those children registered in Plan 8.4"
metrics:
  duration: "~20 minutes"
  completed: "2026-05-14"
  tasks_completed: 2
  files_created: 7
  files_modified: 6
---

# Phase 8 Plan 03: Settings UI Summary

**One-liner:** SettingsScreen (five sections) and ChangePasswordScreen (three-field form with mismatch validation) wired to GoRouter /settings nested route, with ThemeSelectorTile/LanguageSelectorTile/NotificationToggleTile/ServerUrlStubTile sub-widgets, and 26 new ARB keys in both locales.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | ARB localization keys and GoRouter sub-routes | 7274556 | app_en.arb, app_ar.arb, app_router.dart, app_localizations.dart |
| 2 | SettingsScreen, ChangePasswordScreen, sub-widgets, and test stubs | 97a6a86 | settings_screen.dart, change_password_screen.dart, 4 widget files, test stub |

## Acceptance Criteria — Verified

- lib/l10n/app_en.arb contains "settingsTitle", "changePasswordTitle", "aboutTitle" — PASS
- lib/l10n/app_ar.arb contains same 26 keys with Arabic values — PASS
- flutter gen-l10n exits 0 (no missing key errors) — PASS
- lib/l10n/app_localizations.dart contains getter settingsTitle — PASS
- lib/core/routing/app_router.dart contains AppRoutes.settingsEditProfile = '/settings/edit-profile' — PASS
- app_router.dart /settings GoRoute has routes: [...] with ONE nested child GoRoute for 'change-password' — PASS
- app_router.dart nested child path is 'change-password' (relative, no leading slash) — PASS
- app_router.dart does NOT import EditProfileScreen or AboutScreen — PASS
- app_router.dart _protectedPaths includes settingsEditProfile, settingsChangePassword, settingsAbout — PASS
- app_router.dart _isProtectedPath includes path.startsWith('${AppRoutes.settings}/') — PASS
- flutter analyze exits 0 on modified files — PASS
- lib/features/settings/ui/settings_screen.dart contains class SettingsScreen as ConsumerWidget — PASS
- settings_screen.dart contains context.push(AppRoutes.settingsChangePassword) in Change Password tile — PASS
- settings_screen.dart contains context.push(AppRoutes.settingsAbout) in About tile — PASS
- settings_screen.dart contains ref.read(authControllerProvider.notifier).logout() in Sign Out tile — PASS
- ThemeSelectorTile calls themeModeNotifierProvider.notifier.setThemeMode() on selection — PASS
- LanguageSelectorTile calls localeNotifierProvider.notifier.setLocale() with 'en' or 'ar' only — PASS
- ServerUrlStubTile has enabled: false and readOnly: true on its TextFormField — PASS
- lib/features/settings/ui/change_password_screen.dart contains class ChangePasswordScreen — PASS
- change_password_screen.dart all three TextFormFields have obscureText and suffixIcon visibility toggle — PASS
- change_password_screen.dart confirm field validator checks v != _newPasswordController.text — PASS
- change_password_screen.dart submit button has onPressed: _isSubmitting ? null : _submit — PASS
- change_password_screen.dart calls settingsRepositoryProvider.changePassword on submit — PASS
- test/features/settings/change_password_screen_test.dart compiles and runs (skipped) — PASS
- flutter analyze exits 0 on lib/features/settings/ — PASS

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Replaced deprecated RadioListTile API with SegmentedButton**
- **Found during:** Task 2
- **Issue:** Flutter v3.32+ deprecated `RadioListTile.groupValue` and `onChanged` params; analyzer reported 4 deprecation infos
- **Fix:** Rewrote LanguageSelectorTile to use `SegmentedButton<String>` (same pattern as ThemeSelectorTile), which matches the current idiomatic Material 3 API
- **Files modified:** lib/features/settings/ui/widgets/language_selector_tile.dart
- **Commit:** 97a6a86 (included in Task 2 commit)

## Threat Model Coverage

| Threat ID | Mitigation Applied |
|-----------|-------------------|
| T-08-03-01 | _isSubmitting flag set to true before changePassword() call; FilledButton onPressed: _isSubmitting ? null : _submit |
| T-08-03-02 | changePassword uses put<void> (no request body logged); LogInterceptor gated on kDebugMode in dioProvider (inherited from Plan 8.1) |
| T-08-03-03 | ServerUrlStubTile has enabled: false, readOnly: true, no onChanged, no write to prefs |
| T-08-03-04 | LanguageSelectorTile only passes 'en' or 'ar' literals; LocaleNotifier asserts on those values |
| T-08-03-05 | settingsEditProfile, settingsChangePassword, settingsAbout added to _protectedPaths; _isProtectedPath extended with path.startsWith('/settings/') |

## Known Stubs

Wave-0 test stubs — intentional, marked `skip: 'Wave 0 stub'`:
- `test/features/settings/change_password_screen_test.dart` — 2 skipped tests (SETT-03 coverage)

Note: ARB key count is 26 new keys (not 38) because 14 profile/edit-profile keys were already added to both ARB files in Plan 8.2. The remaining 26 keys (settings, change-password, about) are added here. Total new ARB additions across Plans 8.2 + 8.3 = 40 keys.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes beyond what the plan's threat model covers.

## Self-Check: PASSED

Files created — verified:
- lib/features/settings/ui/settings_screen.dart — FOUND
- lib/features/settings/ui/change_password_screen.dart — FOUND
- lib/features/settings/ui/widgets/theme_selector_tile.dart — FOUND
- lib/features/settings/ui/widgets/language_selector_tile.dart — FOUND
- lib/features/settings/ui/widgets/notification_toggle_tile.dart — FOUND
- lib/features/settings/ui/widgets/server_url_stub_tile.dart — FOUND
- test/features/settings/change_password_screen_test.dart — FOUND

Commits verified:
- 7274556 — FOUND (feat(08-03): ARB keys and GoRouter settings sub-routes)
- 97a6a86 — FOUND (feat(08-03): SettingsScreen, ChangePasswordScreen, sub-widgets...)
