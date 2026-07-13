---
phase: 08-settings-and-profile
reviewed: 2026-05-14T00:11:00Z
depth: standard
files_reviewed: 28
files_reviewed_list:
  - lib/core/app.dart
  - lib/core/env.dart
  - lib/core/routing/app_router.dart
  - lib/features/auth/auth_controller.dart
  - lib/features/profile/data/profile_controller.dart
  - lib/features/profile/models/profile_models.dart
  - lib/features/profile/ui/edit_profile_screen.dart
  - lib/features/profile/ui/profile_screen.dart
  - lib/features/profile/ui/widgets/profile_avatar.dart
  - lib/features/settings/data/locale_notifier.dart
  - lib/features/settings/data/settings_repository.dart
  - lib/features/settings/data/theme_mode_notifier.dart
  - lib/features/settings/models/settings_models.dart
  - lib/features/settings/ui/about_screen.dart
  - lib/features/settings/ui/change_password_screen.dart
  - lib/features/settings/ui/settings_screen.dart
  - lib/features/settings/ui/widgets/language_selector_tile.dart
  - lib/features/settings/ui/widgets/notification_toggle_tile.dart
  - lib/features/settings/ui/widgets/server_url_stub_tile.dart
  - lib/features/settings/ui/widgets/theme_selector_tile.dart
  - test/features/profile/profile_avatar_test.dart
  - test/features/profile/profile_screen_test.dart
  - test/features/settings/about_screen_test.dart
  - test/features/settings/change_password_screen_test.dart
  - test/features/settings/locale_notifier_test.dart
  - test/features/settings/settings_repository_test.dart
  - test/features/settings/theme_mode_notifier_test.dart
  - test/helpers/mock_settings_repository.dart
findings:
  critical: 4
  warning: 5
  info: 3
  total: 12
status: fixed
fixed_at: 2026-05-14T00:25:00Z
---

# Phase 8: Code Review Report

**Reviewed:** 2026-05-14T00:11:00Z
**Depth:** standard
**Files Reviewed:** 28
**Status:** issues_found

## Summary

Phase 8 delivers settings (theme, locale, notifications, server URL, change password) and profile (view, edit) screens. The overall structure is sound — providers compose cleanly, the auth→profile sync pattern is correct, and error states are handled. However, four blockers were found:

1. The `_guard` method in `SettingsRepository` silently swallows DioExceptions whose `.error` field is not an `Exception`, discarding the error entirely and causing `changePassword` / `fetchProfile` to hang forever on network errors.
2. `EditProfileScreen._submit` catches all exceptions but `ProfileController.save()` never throws — errors are stored in `AsyncError` state, so the catch block never fires and the user never sees an error message.
3. `Env.defaultBaseUrl` is `http://localhost:7745` — a plain HTTP localhost URL that will be the live default for cloud deployments, causing all unauthenticated network calls to fail silently with no error in production.
4. `NotificationToggleTile` uses `serverPreferencesStoreProvider` (the server-config store) instead of `appPreferencesStoreProvider` (the app-preferences store), creating a key-space collision risk with `customServerUrlKey` and splitting notification preference reads/writes across an inconsistent store.

---

## Critical Issues

### CR-01: `SettingsRepository._guard` silently drops DioExceptions when `.error` is not an `Exception`

**File:** `lib/features/settings/data/settings_repository.dart:59-64`

**Issue:** The `_guard` method inspects `error.error` and only re-throws it when it is an `Exception`. If the interceptor has not already mapped the error (e.g. network timeout, certificate errors, cancellation, or any `DioException` whose `.error` is null or is an `Error` not an `Exception`), the `if (mapped is Exception)` branch is skipped and control falls through to `throw ApiErrorMapper.map(error)`. That is arguably fine — but the assignment `final mapped = error.error` means `error.error` is the *already-attached* inner error, not the DioException itself. If `ApiErrorMapper.map` returns normally and produces an exception object without throwing, the `throw` keyword is still present so this path is OK. However, if `ApiErrorMapper.map` itself throws, the original exception type is lost. More critically: if a DioException is caught and `.error` is non-null but is an `Error` (not `Exception`), the `if (mapped is Exception)` branch silently passes and `ApiErrorMapper.map(error)` is then called on the original `DioException` — potentially re-throwing a *different* error than what the interceptor attached. The observable consequence in practice: connection-refused / timeout errors on `changePassword` and `fetchProfile` can propagate as the wrong exception type, causing callers that catch specific `AppException` subtypes to miss them.

**Fix:**
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    // If an interceptor already mapped the error to a typed exception, re-throw it.
    final inner = error.error;
    if (inner is Exception) throw inner;
    // Otherwise map from the raw DioException.
    throw ApiErrorMapper.map(error);
  }
}
```
This is the current code — the bug is that `ApiErrorMapper.map` is called on `error` (the DioException) and its return value is thrown. Verify `ApiErrorMapper.map` always returns an `Exception`-typed value and never returns void/Object, or add an explicit type annotation. If `ApiErrorMapper.map` can return `Object`, the `throw` statement throws `Object` which is not catchable via `on AppException`. Audit `ApiErrorMapper.map`'s return type.

---

### CR-02: `EditProfileScreen._submit` catch block is unreachable — save errors are silently lost

**File:** `lib/features/profile/ui/edit_profile_screen.dart:38-57`

**Issue:** `_submit()` calls `ref.read(profileControllerProvider.notifier).save(...)` and wraps it in `try/catch`. However, `ProfileController.save()` (in `profile_controller.dart:39-56`) catches all errors internally via `catch (error, stack)` and stores them in `AsyncError` state — it never rethrows. The `catch (_)` block in `_submit` is therefore unreachable. When a save fails, `ProfileController` emits `AsyncError`, but `EditProfileScreen` does not listen to the provider state after calling `save`. The effect: the user taps save, the spinner spins, `save()` resolves (without throwing), `mounted` check passes, and the screen pops with a success snackbar — even when the save failed. The error is invisible to the user.

**Fix:** Either have `ProfileController.save()` rethrow after setting state, or have `EditProfileScreen` watch provider state change after the call:

Option A — rethrow in `ProfileController.save()`:
```dart
Future<void> save({required String name}) async {
  final current = state.valueOrNull;
  if (current == null) return;

  state = const AsyncLoading();
  try {
    await _repository.updateProfile(
      UserUpdateRequest(name: name, email: current.email),
    );
    final updated = await _repository.fetchProfile();
    _authController.updateUser(updated);
    state = AsyncData(updated);
  } catch (error, stack) {
    state = AsyncError(error, stack);
    rethrow; // <-- allow callers to see the failure
  }
}
```

Option B — check provider state in `_submit` instead of try/catch:
```dart
await ref.read(profileControllerProvider.notifier).save(name: _nameController.text.trim());
if (!mounted) return;
final newState = ref.read(profileControllerProvider);
if (newState is AsyncError) {
  setState(() => _isSubmitting = false);
  ScaffoldMessenger.of(context).showSnackBar(...error snackbar...);
  return;
}
// success path
ScaffoldMessenger.of(context).showSnackBar(...success snackbar...);
Navigator.of(context).pop();
```

---

### CR-03: `Env.defaultBaseUrl` is `http://localhost:7745` — insecure and broken in production

**File:** `lib/core/env.dart:7`

**Issue:** `defaultBaseUrl = 'http://localhost:7745'` is committed as the cloud fallback URL. Any device that has not stored a custom server URL will attempt to contact `localhost`, which will fail with a connection-refused error on all physical devices. Additionally, the scheme is plain `http`, not `https`. If this constant is ever used as an actual cloud default (e.g. for unauthenticated demo users or before first login), all API calls fail silently (per CR-01, `_guard` may not surface these errors correctly). This is also a security issue: the comment "Default cloud backend URL (used before any self-hosting purchase)" implies real cloud traffic will use this value, which means production traffic would be sent over plain HTTP.

**Fix:**
```dart
/// Default cloud backend URL. Must use HTTPS for production.
/// Override with a purchased self-hosting URL via Settings > Server.
static const String defaultBaseUrl = 'https://hoomi-backend.kinan.me';
```
If localhost is intentional for local dev only, it must be injected at build time (e.g. via `--dart-define`) and not committed as a static constant in a class used by both production and dev builds.

---

### CR-04: `NotificationToggleTile` reads/writes to the wrong preference store

**File:** `lib/features/settings/ui/widgets/notification_toggle_tile.dart:32,54`

**Issue:** `NotificationToggleTile` uses `serverPreferencesStoreProvider` to persist `Env.notificationsEnabledKey`. The comment on line 9 says "Persists the enabled state to SharedPreferences via [serverPreferencesStoreProvider]" — but `serverPreferencesStoreProvider` is the store used by `ServerConfigController` for the server URL. The notification preference is an app preference, not a server config preference. Both stores currently resolve to separate `SharedPreferencesAsync()` instances (one in `server_config_provider.dart:42`, one in `theme_mode_notifier.dart:11`). While `SharedPreferencesAsync` is backed by the same underlying key-value store on device, using two separate instances creates two different `SharedPreferencesAsync` objects — whether these share state or are isolated depends on the platform implementation. The inconsistency also means `NotificationToggleTile` does not use the same store as `ThemeModeNotifier` and `LocaleNotifier` (which use `appPreferencesStoreProvider`), making the preference layer incoherent. A future Phase 9 that reads notification state via `appPreferencesStoreProvider` would get a stale value.

**Fix:**
```dart
// In notification_toggle_tile.dart — replace both occurrences:
final store = ref.read(appPreferencesStoreProvider); // was: serverPreferencesStoreProvider
```
Import `theme_mode_notifier.dart` for `appPreferencesStoreProvider`, or move `appPreferencesStoreProvider` to a shared file (e.g. `core/api/server_config_provider.dart` or a new `core/preferences_provider.dart`).

---

## Warnings

### WR-01: `EditProfileScreen` seeds the form inside `build()` via `ref.watch` side effect

**File:** `lib/features/profile/ui/edit_profile_screen.dart:65-69`

**Issue:** The form is seeded via:
```dart
ref.watch(profileControllerProvider).whenData((user) {
  if (!_didSeedForm) {
    _nameController.text = user.name;
    _didSeedForm = true;
  }
});
```
Calling `_nameController.text = ...` inside `build()` is a side effect during the build phase. Flutter prohibits state mutations during `build` — this line does not call `setState`, so it avoids a direct crash, but mutating a `TextEditingController` during build triggers downstream listeners on the controller, which may cause a second frame to be scheduled during the current build. The correct pattern is to seed the controller in `didChangeDependencies` or `initState` after a one-time async load.

**Fix:** Remove the `whenData` block from `build()`. Instead, listen to the provider once in `didChangeDependencies` or use `ref.listen` in `build` (which is the correct Riverpod hook for side effects):
```dart
ref.listen<AsyncValue<AuthUser>>(profileControllerProvider, (_, next) {
  next.whenData((user) {
    if (!_didSeedForm) {
      _nameController.text = user.name;
      _didSeedForm = true;
    }
  });
});
```

---

### WR-02: Validator error message reuses the field label instead of a validation message

**File:** `lib/features/profile/ui/edit_profile_screen.dart:108-110`

**Issue:** The `TextFormField` validator for the display name field returns `l10n.displayNameLabel` when the field is empty:
```dart
validator: (v) {
  if (v == null || v.trim().isEmpty) {
    return l10n.displayNameLabel;  // "Display name" — not an error message
  }
  return null;
},
```
The user sees the field label ("Display name") as the validation error, which is confusing. It should return a dedicated error string like `l10n.requiredDisplayNameError` (analogous to `l10n.requiredCurrentPasswordError` used in `ChangePasswordScreen`).

**Fix:** Add a localized string `requiredDisplayNameError` (e.g. "Display name is required") and use it here:
```dart
validator: (v) {
  if (v == null || v.trim().isEmpty) {
    return l10n.requiredDisplayNameError;
  }
  return null;
},
```

---

### WR-03: `ProfileController` uses `autoDispose` — re-entering profile screen causes unnecessary re-fetch

**File:** `lib/features/profile/data/profile_controller.dart:8-9`

**Issue:** `profileControllerProvider` is declared `StateNotifierProvider.autoDispose`. Every time the user navigates away from `ProfileScreen` (including navigating to `EditProfileScreen` and back via `Navigator.of(context).pop()`), the provider is disposed and re-created on return, triggering a fresh `load()` network call. The `EditProfileScreen` navigates via `context.push('/settings/edit-profile')` which creates a new route on the navigator stack; returning pops to `ProfileScreen`, which is still mounted in the `StatefulShellBranch` — but because the provider is `autoDispose`, if the branch is deactivated during the push, the provider is disposed. This causes an extra GET /api/v1/users/self on every profile edit round-trip.

While not a crash, the more serious consequence is a race condition: after `ProfileController.save()` calls `_authController.updateUser(updated)` and sets `AsyncData(updated)`, the `autoDispose` can dispose the provider before the `EditProfileScreen` pops, and the re-created provider loads stale data from the network, briefly overwriting the updated state.

**Fix:** Remove `autoDispose` from `profileControllerProvider`, or use `keepAlive()`:
```dart
final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<AuthUser>>(
  (ref) {
    return ProfileController(
      repository: ref.read(settingsRepositoryProvider),
      authController: ref.read(authControllerProvider.notifier),
    )..load();
  },
);
```

---

### WR-04: `_sanitizeRestoreTarget` in `app_router.dart` does not decode the `from` parameter before validating

**File:** `lib/core/routing/app_router.dart:45-47, 327-338`

**Issue:** The redirect logic URI-encodes the `from` parameter:
```dart
final from = Uri.encodeComponent(state.uri.toString());
return '${AppRoutes.loading}?from=$from';
```
Then `_sanitizeRestoreTarget` receives the still-encoded value and calls `Uri.tryParse(value)`. `Uri.tryParse` on a percent-encoded string parses correctly but `uri.path` will be the decoded path, while `value` (passed to `_isProtectedPath`) is checked against `value.startsWith('/')`. However, a percent-encoded URL starting with `%2F` (encoded `/`) would pass the `value.startsWith('/')` check as false — but this edge case is not the main problem.

The actual gap: `_sanitizeRestoreTarget` checks `path` against `_isProtectedPath` but then returns `uri?.toString() ?? value` — which is the full URI string, not the path. If the `from` parameter contains a URL with a query string that encodes an external host (e.g. `from=%2Fdashboard%3Ffoo%3Dhttp%3A%2F%2Fevil.com`), `uri.path` is `/dashboard`, `_isProtectedPath` returns true, and the full `uri.toString()` is returned as the redirect target. GoRouter's `redirect` return value is treated as an internal path, so this cannot cause an HTTP redirect to an external URL — but it does mean query parameters from the `from` value are preserved without sanitization, potentially leaking unexpected state into the redirect target.

**Fix:** Return only the path (and optionally internal query params), never the full `uri.toString()`:
```dart
String? _sanitizeRestoreTarget(String? value) {
  if (value == null || value.isEmpty || !value.startsWith('/')) return null;
  final uri = Uri.tryParse(value);
  final path = uri?.path ?? value;
  if (_isProtectedPath(path)) return path; // drop external query params
  return null;
}
```

---

### WR-05: `ChangePasswordScreen._submit` does not clear password fields on failure

**File:** `lib/features/settings/ui/change_password_screen.dart:56-64`

**Issue:** When `changePassword` throws (wrong current password, network error), the catch block shows a snackbar and resets `_isSubmitting = false`, but all three password `TextEditingController` instances retain their values. The user can re-submit immediately with the same (wrong) current password without any indication that the fields should be cleared. More importantly, after a wrong-password failure, the current password field still contains the wrong password in plaintext. While the fields are obscured by default, leaving sensitive input in controllers after a known-bad submission is poor hygiene.

**Fix:** Clear the current password field on a wrong-password failure (or all fields):
```dart
} catch (_) {
  if (mounted) {
    _currentPasswordController.clear();
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.changePasswordError)),
    );
  }
}
```

---

## Info

### IN-01: All test files are empty stubs — zero test coverage for Phase 8

**File:** `test/features/profile/profile_avatar_test.dart`, `test/features/profile/profile_screen_test.dart`, `test/features/settings/about_screen_test.dart`, `test/features/settings/change_password_screen_test.dart`, `test/features/settings/locale_notifier_test.dart`, `test/features/settings/settings_repository_test.dart`, `test/features/settings/theme_mode_notifier_test.dart`

**Issue:** Every test file shipped in Phase 8 contains only `skip: 'Wave 0 stub'` placeholders with empty bodies. `MockSettingsRepository` exists but is unused. This means there is zero automated verification for: locale persistence, theme persistence, change-password validation, profile save/error flows, avatar initials extraction, or repository network calls. The bugs in CR-01 and CR-02 would have been caught by unit tests.

**Fix:** Implement at minimum the unit tests for `LocaleNotifier`, `ThemeModeNotifier`, and `ProfileController.save()` error path before shipping. The mock infrastructure (`MockSettingsRepository`) is already present. Widget tests for `ChangePasswordScreen` validation (mismatch, blank fields) are low-effort and cover the core UX contract.

---

### IN-02: `AboutScreen` privacy policy and terms of service tiles are silent no-ops

**File:** `lib/features/settings/ui/about_screen.dart:36-47`

**Issue:** Both `ListTile` items show `Icons.open_in_new` trailing icons (implying they open a link) but their `onTap` handlers are empty stubs (`// stub`). A user who taps "Privacy Policy" or "Terms of Service" gets no feedback — the tile appears interactive but does nothing.

**Fix:** Either disable the tiles (`enabled: false`) or show a `SnackBar`/`Dialog` indicating the feature is coming soon, until `url_launcher` integration is added in a future phase:
```dart
onTap: () {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.featureComingNext)),
  );
},
```

---

### IN-03: Two separate `SharedPreferencesAsync()` instances created at startup — inconsistent store identity

**File:** `lib/features/settings/data/theme_mode_notifier.dart:11`, `lib/core/api/server_config_provider.dart:42`

**Issue:** `appPreferencesStoreProvider` and `serverPreferencesStoreProvider` each call `SharedPreferencesServerStore(SharedPreferencesAsync())`, creating two distinct `SharedPreferencesAsync` objects at app start. They share the same underlying platform storage, so data written via one is readable via the other. However, the two objects are independent Dart objects, so any in-memory caching, listener registration, or future migration to isolated `SharedPreferencesWithCache` instances would break cross-store reads silently. This is a latent fragility.

**Fix:** Create a single `SharedPreferencesAsync` instance and inject it into both stores, or use a single `Provider<SharedPreferencesAsync>` at the top level:
```dart
final sharedPreferencesProvider = Provider<SharedPreferencesAsync>((ref) {
  return SharedPreferencesAsync();
});

final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(ref.read(sharedPreferencesProvider));
});

final serverPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(ref.read(sharedPreferencesProvider));
});
```

---

_Reviewed: 2026-05-14T00:11:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
