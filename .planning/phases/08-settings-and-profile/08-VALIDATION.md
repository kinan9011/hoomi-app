---
phase: "08"
phase_slug: "settings-and-profile"
date: "2026-05-13"
---

## Phase 08 — Validation Strategy

## Test Infrastructure

| Property | Value |
|----------|-------|
| Framework | flutter_test (SDK) + mocktail ^1.0.5 |
| Config file | none (standard `flutter test`) |
| Quick run command | `flutter test test/features/settings/ test/features/profile/ --reporter compact` |
| Full suite command | `flutter test --reporter compact` |

---

## Sampling Rate

- **Per task commit:** `flutter test test/features/settings/ test/features/profile/ --reporter compact`
- **Per wave merge:** `flutter test --reporter compact`
- **Phase gate:** Full suite green + `flutter analyze` clean before `/gsd-verify-work`

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|-----------------|-----------|-------------------|-------------|--------|
| 08-01-01 | 8.1 | 1 | SETT-01 | fetchProfile calls GET /api/v1/users/self | unit | `flutter test test/features/settings/settings_repository_test.dart` | ❌ W0 | ⬜ pending |
| 08-01-02 | 8.1 | 1 | SETT-01 | updateProfile calls PUT /api/v1/users/self | unit | `flutter test test/features/settings/settings_repository_test.dart` | ❌ W0 | ⬜ pending |
| 08-01-03 | 8.1 | 1 | SETT-01 | changePassword calls PUT /api/v1/users/change-password | unit | `flutter test test/features/settings/settings_repository_test.dart` | ❌ W0 | ⬜ pending |
| 08-01-04 | 8.1 | 1 | SETT-01 | Wrong current password surfaces error not crash | unit | `flutter test test/features/settings/settings_repository_test.dart` | ❌ W0 | ⬜ pending |
| 08-02-01 | 8.2 | 2 | SETT-02 | ProfileScreen renders display name and email from loaded state | widget | `flutter test test/features/profile/profile_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-02-02 | 8.2 | 2 | SETT-02 | ProfileScreen renders LoadingView in loading state | widget | `flutter test test/features/profile/profile_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-02-03 | 8.2 | 2 | SETT-02 | ProfileScreen renders ErrorView with retry on failure | widget | `flutter test test/features/profile/profile_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-02-04 | 8.2 | 2 | SETT-02 | ProfileAvatar shows initials when no avatar URL | widget | `flutter test test/features/profile/profile_avatar_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-01 | 8.3 | 2 | SETT-03 | ThemeModeNotifier persists selection to SharedPreferences | unit | `flutter test test/features/settings/theme_mode_notifier_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-02 | 8.3 | 2 | SETT-03 | ThemeModeNotifier reads persisted value on init | unit | `flutter test test/features/settings/theme_mode_notifier_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-03 | 8.3 | 2 | SETT-03 | LocaleNotifier persists locale to SharedPreferences | unit | `flutter test test/features/settings/locale_notifier_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-04 | 8.3 | 2 | SETT-03 | LocaleNotifier reads persisted locale on init | unit | `flutter test test/features/settings/locale_notifier_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-05 | 8.3 | 2 | SETT-03 | ChangePasswordScreen form validates empty fields | widget | `flutter test test/features/settings/change_password_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-03-06 | 8.3 | 2 | SETT-03 | ChangePasswordScreen form validates mismatch | widget | `flutter test test/features/settings/change_password_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-04-01 | 8.4 | 3 | SETT-04 | AboutScreen displays Env.appVersion string | widget | `flutter test test/features/settings/about_screen_test.dart` | ❌ W0 | ⬜ pending |
| 08-04-02 | 8.4 | 3 | SETT-04 | AboutScreen contains LicensePage or licenses link | widget | `flutter test test/features/settings/about_screen_test.dart` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/settings/settings_repository_test.dart` — covers SETT-01 (mock Dio via mocktail)
- [ ] `test/features/profile/profile_screen_test.dart` — covers SETT-02 widget states
- [ ] `test/features/profile/profile_avatar_test.dart` — covers SETT-02 avatar initials fallback
- [ ] `test/features/settings/theme_mode_notifier_test.dart` — covers SETT-03 theme persistence
- [ ] `test/features/settings/locale_notifier_test.dart` — covers SETT-03 locale persistence
- [ ] `test/features/settings/change_password_screen_test.dart` — covers SETT-03 form validation
- [ ] `test/features/settings/about_screen_test.dart` — covers SETT-04 version display
- [ ] `test/helpers/mock_settings_repository.dart` — shared mock via mocktail

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Theme switches live (Light/Dark/System) on device | SETT-03 | Requires real OS dark mode toggle | Toggle in Settings screen; verify MaterialApp.themeMode updates without restart |
| Locale switches live (AR/EN) in same session | SETT-03 | Requires real localized string rendering | Switch language in Settings; verify all strings update immediately |
| Server URL field visible only when subscribed or self-hosted | SETT-03 | Requires subscription state mock | Hard-code `isSubscribed=true` in debug, verify field appears |
| Profile edit save reflects updated name in greeting | SETT-02 | Requires real network call | Update name in edit screen; verify dashboard greeting updates |
| Password change rejects wrong current password with user-visible error | SETT-01 | Requires live backend | Enter wrong current password; verify snackbar/inline error shown |
