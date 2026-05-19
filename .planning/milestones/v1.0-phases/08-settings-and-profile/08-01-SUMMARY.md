---
phase: 08-settings-and-profile
plan: "01"
subsystem: settings-data-layer
tags:
  - riverpod
  - settings
  - shared-preferences
  - dio
  - freezed
  - auth
dependency_graph:
  requires:
    - lib/core/api/dio_provider.dart
    - lib/core/api/server_config_provider.dart
    - lib/features/auth/models/auth_models.dart
    - lib/features/auth/data/auth_repository.dart
  provides:
    - settingsRepositoryProvider
    - themeModeNotifierProvider
    - localeNotifierProvider
    - AuthController.updateUser
  affects:
    - lib/core/app.dart (wired themeMode + locale)
    - lib/features/auth/auth_controller.dart (new updateUser method)
tech_stack:
  added: []
  patterns:
    - _guard error-mapping pattern (copied from AuthRepository)
    - StateNotifier + SharedPreferencesAsync for preference persistence
    - appPreferencesStoreProvider (separate from serverPreferencesStoreProvider)
key_files:
  created:
    - lib/features/settings/models/settings_models.dart
    - lib/features/settings/models/settings_models.freezed.dart
    - lib/features/settings/models/settings_models.g.dart
    - lib/features/settings/data/settings_repository.dart
    - lib/features/settings/data/theme_mode_notifier.dart
    - lib/features/settings/data/locale_notifier.dart
    - test/helpers/mock_settings_repository.dart
    - test/features/settings/settings_repository_test.dart
    - test/features/settings/theme_mode_notifier_test.dart
    - test/features/settings/locale_notifier_test.dart
  modified:
    - lib/core/env.dart (added 3 SharedPreferences keys)
    - lib/features/auth/auth_controller.dart (added updateUser method)
    - lib/core/app.dart (wired themeMode + locale to MaterialApp.router)
decisions:
  - "appPreferencesStoreProvider defined in theme_mode_notifier.dart, imported by locale_notifier.dart — separate from serverPreferencesStoreProvider per RESEARCH.md recommendation"
  - "updateProfile re-fetches via GET after PUT to avoid partial-shape parse (Pitfall 1)"
  - "changePassword uses put<void> to avoid Dio body-parse on HTTP 204 (Pitfall 6)"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-13"
  tasks_completed: 2
  files_created: 10
  files_modified: 3
---

# Phase 8 Plan 01: Settings Data Layer Summary

**One-liner:** SettingsRepository wrapping 3 endpoints with _guard, ThemeModeNotifier + LocaleNotifier persisting to SharedPreferences, MaterialApp wired to both providers, AuthController.updateUser for profile-save sync.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Env keys, settings models, SettingsRepository, AuthController.updateUser | 5e2d482 | env.dart, settings_models.dart, settings_repository.dart, auth_controller.dart |
| 2 | ThemeModeNotifier, LocaleNotifier, wire app.dart, wave-0 test stubs | 48933d1 | theme_mode_notifier.dart, locale_notifier.dart, app.dart, 3 test stubs |

## Acceptance Criteria — Verified

- lib/core/env.dart contains `static const String themeModeKey = 'theme_mode'` — PASS
- lib/core/env.dart contains `static const String appLocaleKey = 'app_locale'` — PASS
- lib/core/env.dart contains `static const String notificationsEnabledKey = 'notifications_enabled'` — PASS
- lib/features/settings/models/settings_models.dart contains class UserUpdateRequest — PASS
- settings_models.freezed.dart and settings_models.g.dart generated without errors — PASS
- lib/features/settings/data/settings_repository.dart contains settingsRepositoryProvider — PASS
- settings_repository.dart contains `_dio.get` referencing '/api/v1/users/self' — PASS
- settings_repository.dart contains `_dio.put` referencing '/api/v1/users/self' for updateProfile — PASS
- settings_repository.dart contains `_dio.put<void>` referencing '/api/v1/users/change-password' — PASS
- settings_repository.dart updateProfile calls fetchProfile() after PUT succeeds — PASS
- settings_repository.dart contains _guard method — PASS
- lib/features/auth/auth_controller.dart contains `void updateUser(AuthUser user)` — PASS
- lib/features/settings/data/theme_mode_notifier.dart contains appPreferencesStoreProvider — PASS
- ThemeModeNotifier has load() and setThemeMode() — PASS
- LocaleNotifier has load(), setLocale(), clearLocale() — PASS
- locale_notifier.dart setLocale asserts languageCode == 'en' || languageCode == 'ar' — PASS
- lib/core/app.dart contains ref.watch(themeModeNotifierProvider) — PASS
- lib/core/app.dart contains ref.watch(localeNotifierProvider) — PASS
- lib/core/app.dart MaterialApp.router has themeMode: and locale: props — PASS
- Test stubs: flutter test exits 0 on the three stub files (all 12 tests skipped) — PASS
- flutter analyze clean on all modified files — PASS

## Deviations from Plan

None — plan executed exactly as written.

## Threat Model Coverage

All mitigations from the plan's threat register applied:

| Threat ID | Mitigation Applied |
|-----------|-------------------|
| T-08-01-01 | changePassword uses `put<void>` — body never parsed; LogInterceptor is already gated on kDebugMode in dioProvider |
| T-08-01-02 | Repository is stateless; UI submit-disable handled in Wave 2 ChangePasswordScreen (Plan 8.3) |
| T-08-01-03 | AuthController.updateUser() added; ProfileController.save() will call it after re-fetch |
| T-08-01-04 | Accepted — theme/locale are non-sensitive display choices |
| T-08-01-05 | try/catch in load() for both ThemeModeNotifier and LocaleNotifier — keeps defaults on error |

## Known Stubs

Wave-0 test stubs — intentional, all marked `skip: 'Wave 0 stub — implement in Wave 2'`:
- `test/features/settings/settings_repository_test.dart` — 4 skipped tests (SETT-01 coverage)
- `test/features/settings/theme_mode_notifier_test.dart` — 4 skipped tests (SETT-03 coverage)
- `test/features/settings/locale_notifier_test.dart` — 4 skipped tests (SETT-03 coverage)

These are resolved in Wave 2 (Plans 8.2 and 8.3).

## Self-Check: PASSED

Files created — verified:
- lib/features/settings/data/settings_repository.dart — FOUND
- lib/features/settings/data/theme_mode_notifier.dart — FOUND
- lib/features/settings/data/locale_notifier.dart — FOUND
- lib/features/settings/models/settings_models.dart — FOUND
- lib/features/settings/models/settings_models.freezed.dart — FOUND
- lib/features/settings/models/settings_models.g.dart — FOUND

Commits verified:
- 5e2d482 — FOUND (feat(08-01): env keys, UserUpdateRequest model...)
- 48933d1 — FOUND (feat(08-01): ThemeModeNotifier, LocaleNotifier...)
