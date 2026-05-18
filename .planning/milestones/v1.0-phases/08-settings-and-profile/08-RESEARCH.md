# Phase 8: Settings and Profile - Research

**Researched:** 2026-05-13
**Domain:** Flutter settings/profile screens — Riverpod state, SharedPreferences, GoRouter, Dio repository, Material 3 UI
**Confidence:** HIGH (all key findings verified from codebase or backend source)

---

## Summary

Phase 8 replaces two placeholder screens (`/profile`, `/settings`) with full implementations and adds three pushed sub-routes (`/settings/edit-profile`, `/settings/change-password`, `/settings/about`). The infrastructure is already in place: GoRouter branches exist, `AppTheme.lightTheme`/`darkTheme` are defined, `SharedPreferencesAsync` is wired via `ServerConfigController`, and `dioProvider` handles auth headers automatically.

The primary missing pieces are: (1) a `SettingsRepository` wrapping the confirmed backend endpoints, (2) `ThemeModeNotifier` and `LocaleNotifier` Riverpod providers that persist to `SharedPreferences`, (3) an update to `HoomiApp` (`core/app.dart`) to consume those providers and pass `themeMode`/`locale` to `MaterialApp.router`, and (4) the five UI screens with their sub-widgets.

The backend profile endpoint is `GET /api/v1/users/self` (already used by auth) and `PUT /api/v1/users/self` with body `{"name": string, "email": string}`. The password change endpoint is `PUT /api/v1/users/change-password` with body `{"current": string, "new": string}` — returning HTTP 204 on success. Both are Bearer-authenticated, handled by the existing `AuthInterceptor`.

**Primary recommendation:** Follow the `ServerConfigController` + `SharedPreferencesAsync` pattern exactly for `ThemeModeNotifier` and `LocaleNotifier`. Reuse the `_guard` pattern from existing repositories for `SettingsRepository`. Update `HoomiApp` to watch the two new providers — this is the single integration point for theme and locale.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Profile screen is read-only by default. A top-right Edit button pushes to a dedicated Edit Profile screen with a form.
- **D-02:** Avatar is display-only — no upload UI in Phase 8. Show the avatar if the backend returns one; fall back to user initials in a colored circle.
- **D-03:** Profile fields: display name (editable) and email address (read-only). No phone or extra fields.
- **D-04:** Password change lives under the Settings screen in an Account section, not on the Profile screen.
- **D-05:** Change password opens a dedicated `ChangePasswordScreen`. Form requires three fields: current password, new password, and confirm new password.
- **D-06:** Theme preference is persisted via SharedPreferences. A `ThemeModeNotifier` (Riverpod) reads the preference on startup and writes on change. The root `MaterialApp.themeMode` listens to this provider.
- **D-07:** Settings screen offers three theme options: Light, Dark, System (follows device OS).
- **D-08:** Language switching is live (same session). A `LocaleNotifier` updates `MaterialApp.locale` immediately — no app restart required.
- **D-09:** The server URL field in Settings is gated by the self-hosted subscription tier (to be enforced in Phase 9).
- **D-10:** In Phase 8, the field is always visible but rendered as read-only/disabled with a stub gate. Phase 9 wires up the real subscription check.

### Claude's Discretion
- Notification preference toggle behavior (on/off or granular) — follow the design reference or apply standard "master toggle" pattern.
- About screen exact content (links, store version, legal text) — follow platform conventions; include OSS licenses page via Flutter's `LicensePage`.
- Settings screen visual grouping (sections) — use `ListTile`-based sections consistent with the rest of the app.

### Deferred Ideas (OUT OF SCOPE)
- Avatar upload (pick from gallery / camera).
- Granular per-event notification toggles.
- Two-factor authentication.
- Subscription gating logic for server URL.
- Payment or paywall screens.
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SETT-01 | Settings repository supports profile retrieval/update and password change. | Confirmed endpoints: `GET /api/v1/users/self`, `PUT /api/v1/users/self`, `PUT /api/v1/users/change-password`. Follow `AuthRepository._guard` pattern. |
| SETT-02 | Profile screen replaces placeholder and follows the profile design reference. | `ProfileScreen` at `lib/features/profile/ui/profile_screen.dart` is a `FeaturePlaceholderView` — full replacement. Auth controller already holds `AuthUser` with `name`, `email`. |
| SETT-03 | Settings screen supports theme, language, notification preferences, and gated server URL field. | `ThemeModeNotifier` + `LocaleNotifier` with `SharedPreferencesAsync`. `HoomiApp` (`core/app.dart`) must be updated to consume both. `SharedPreferencesAsync` already used by `ServerConfigController`. |
| SETT-04 | About screen shows app version, licenses, and links. | `Env.appVersion` holds the version string. `package_info_plus` is not in pubspec — use `Env.appVersion` + Flutter's built-in `LicensePage`. |
</phase_requirements>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Profile GET/PUT | API / Backend | — | Backend owns user data; repository pattern wraps Dio calls |
| Password change | API / Backend | — | Backend validates current password; never client-side only |
| Theme mode persistence | Client (SharedPreferences) | Riverpod notifier | Pure client preference, no backend involved |
| Locale persistence | Client (SharedPreferences) | Riverpod notifier | Pure client preference, no backend involved |
| Notification toggle | Client (SharedPreferences) | — | No backend notification endpoint confirmed for Phase 8 |
| Server URL stub display | Client (read-only UI) | — | Phase 8 only shows the stored value; Phase 9 owns editing |
| Theme/locale propagation | Frontend (`MaterialApp`) | Riverpod providers | `MaterialApp.router` must watch `ThemeModeNotifier` and `LocaleNotifier` |
| App version display | Client (`Env.appVersion`) | — | Hardcoded constant in `Env` class; `package_info_plus` not available |
| OSS licenses | Flutter framework | — | `LicensePage` widget is built into Flutter |

---

## Standard Stack

### Core (already in pubspec.yaml)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `flutter_riverpod` | ^2.6.1 | State management for `ThemeModeNotifier`, `LocaleNotifier`, `ProfileController` | Project-wide standard |
| `shared_preferences` | ^2.3.5 | Persist theme, locale, notification preferences | Already used by `ServerConfigController` |
| `go_router` | ^14.8.1 | New sub-routes for edit-profile, change-password, about | Project-wide router |
| `dio` | ^5.7.0 | HTTP calls in `SettingsRepository` | Project-wide HTTP client |
| `freezed_annotation` + `freezed` | ^2.4.4 / ^2.5.7 | Models for `UserProfile`, `UserUpdateRequest`, `ChangePasswordRequest` | Project-wide model codegen |
| `json_annotation` + `json_serializable` | ^4.9.0 / ^6.8.0 | JSON serialization for new models | Project-wide |
| `google_fonts` | ^6.2.1 | Plus Jakarta Sans — already in theme | Phase 1 established |

### No new packages required
All Phase 8 functionality is covered by the existing pubspec.yaml dependencies. `package_info_plus` is **not** in the project — use `Env.appVersion` for the About screen version string. [VERIFIED: pubspec.yaml grep]

---

## Backend API Endpoints

**Source: sysadminsmedia/homebox backend source** [VERIFIED: raw.githubusercontent.com/sysadminsmedia/homebox/main/backend/app/api/handlers/v1/v1_ctrl_user.go]

### GET /api/v1/users/self
- **Auth:** Bearer token (handled by `AuthInterceptor`)
- **Response:** `{"item": UserOut}` — same wrapped shape already parsed by `AuthRepository.currentUser()`
- **UserOut fields (confirmed from repo_users.go):**
  ```
  id, name, email, isSuperuser, defaultGroupId, groupIds, oidcIssuer, oidcSubject
  ```
- **Note:** `AuthUser` model in `auth_models.dart` already covers these fields. `SettingsRepository` can reuse it or define a narrower `UserProfile` model.

### PUT /api/v1/users/self
- **Auth:** Bearer token
- **Request body:**
  ```json
  { "name": "string", "email": "string" }
  ```
  (`repo.UserUpdate` struct — only `name` and `email` fields)
- **Response:** `{"item": UserUpdate}` — echoes back the update fields
- **Phase 8 behavior:** Only send `name` in the update; keep `email` read-only in the UI but include the current email in the PUT body (backend requires both fields). [ASSUMED: backend requires both fields — verify against actual backend response if email-only update fails]

### PUT /api/v1/users/change-password
- **Auth:** Bearer token
- **Request body:**
  ```json
  { "current": "string", "new": "string" }
  ```
  (`ChangePassword` struct)
- **Response:** HTTP 204 No Content on success; non-2xx on wrong current password
- **Error handling:** Map DioException via existing `ApiErrorMapper`. A wrong current password will return a server error — surface as `AuthException` or `ServerException` to the UI.

### No avatar endpoint
The `UserOut` struct has no avatar URL field. [VERIFIED: repo_users.go]. The backend does not return an avatar. Phase 8 always renders the initials fallback.

---

## Existing Code to Reuse

### `lib/core/api/server_config_provider.dart` — SharedPreferences pattern
```dart
// Source: lib/core/api/server_config_provider.dart
final serverPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(SharedPreferencesAsync());
});
```
`ThemeModeNotifier` and `LocaleNotifier` must use the same `SharedPreferencesAsync()` approach. They can share the same `serverPreferencesStoreProvider` or define a dedicated `appPreferencesStoreProvider` for clarity.

### `lib/core/env.dart` — SharedPreferences keys and constants
```dart
// Source: lib/core/env.dart
static const String customServerUrlKey = 'custom_server_url';
static const String appVersion = '1.0.0';
```
Add two new keys here:
```dart
static const String themeModeKey = 'theme_mode';       // values: 'light', 'dark', 'system'
static const String appLocaleKey = 'app_locale';       // values: 'en', 'ar'
static const String notificationsEnabledKey = 'notifications_enabled'; // bool stored as string
```

### `lib/core/app.dart` — MaterialApp.router integration point
```dart
// Source: lib/core/app.dart — MUST be updated in Phase 8
class HoomiApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    // ADD: final themeMode = ref.watch(themeModeNotifierProvider);
    // ADD: final locale = ref.watch(localeNotifierProvider);
    return MaterialApp.router(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // ADD: themeMode: themeMode,
      // ADD: locale: locale,
      ...
    );
  }
}
```

### `lib/features/auth/data/auth_repository.dart` — `_guard` pattern
```dart
// Source: lib/features/auth/data/auth_repository.dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```
Copy this pattern verbatim into `SettingsRepository`.

### `lib/features/auth/auth_controller.dart` — existing user data
The `authControllerProvider` already holds `AuthState.user` (an `AuthUser`). `ProfileController` can seed its initial display from `ref.read(authControllerProvider).user` to avoid an extra network call on screen open — then refresh via `GET /api/v1/users/self` to confirm freshness.

### Existing `AuthUser` model fields available for Profile screen
```dart
// Source: lib/features/auth/models/auth_models.dart
AuthUser { id, name, email, isSuperuser, isBlocked, defaultGroupId, groupIds, isOwner, ... }
```
`name` is the display name; `email` is the email. No avatar URL field exists — initials fallback is always used.

---

## Routing — Current State and Required Changes

### Current router state [VERIFIED: lib/core/routing/app_router.dart]

`/profile` — branch 5 (index 4) of `StatefulShellRoute.indexedStack`. Currently builds `ProfileScreen` (placeholder).

`/settings` — inside branch 1 (dashboard branch), NOT a primary nav tab. It is in `footerDestinations` (accessed from the module drawer/settings gear). Currently builds `_buildPlaceholderScreen`.

**Critical finding:** `/settings` is in the **dashboard branch** (branch index 0), not its own branch. This means `context.go('/settings')` navigates within the dashboard branch shell. Sub-routes of `/settings` must be declared as nested `GoRoute` children under the `/settings` route.

### Required router changes

1. Replace `ProfileScreen` builder in branch 5 with the new `ProfileScreen`.
2. Replace the `/settings` builder in branch 0 with the new `SettingsScreen`.
3. Add nested routes under `/settings`:
   ```dart
   GoRoute(
     path: AppRoutes.settings,
     builder: (context, state) => const SettingsScreen(),
     routes: [
       GoRoute(path: 'edit-profile', builder: ...),
       GoRoute(path: 'change-password', builder: ...),
       GoRoute(path: 'about', builder: ...),
     ],
   ),
   ```
4. Add new constants to `AppRoutes`:
   ```dart
   static const settingsEditProfile = '/settings/edit-profile';
   static const settingsChangePassword = '/settings/change-password';
   static const settingsAbout = '/settings/about';
   ```
5. Add new sub-routes to `_protectedPaths` if they need auth redirect guard.

---

## Architecture Patterns

### Recommended Project Structure
```
lib/features/profile/
├── data/
│   └── profile_controller.dart       # StateNotifier wrapping SettingsRepository
├── models/
│   └── profile_models.dart           # UserProfile, UserUpdateRequest (freezed)
└── ui/
    ├── profile_screen.dart           # Read-only view (replaces placeholder)
    ├── edit_profile_screen.dart      # Edit form
    └── widgets/
        └── profile_avatar.dart       # Avatar with initials fallback

lib/features/settings/
├── data/
│   ├── settings_repository.dart      # Dio calls: GET/PUT /users/self, PUT /change-password
│   ├── theme_mode_notifier.dart      # StateNotifier<ThemeMode> with SharedPreferences
│   └── locale_notifier.dart          # StateNotifier<Locale?> with SharedPreferences
├── models/
│   └── (reuse AuthUser — no separate model needed for read-only)
└── ui/
    ├── settings_screen.dart          # ListTile sections
    ├── change_password_screen.dart   # Three-field form
    ├── about_screen.dart             # Version + LicensePage launcher
    └── widgets/
        ├── theme_selector.dart
        ├── language_selector.dart
        ├── notification_toggle.dart
        └── server_url_stub.dart
```

### Pattern: StateNotifier for ThemeModeNotifier

```dart
// Source: adapted from lib/core/api/server_config_provider.dart pattern
final themeModeNotifierProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.read(appPreferencesStoreProvider))..load();
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._prefs) : super(ThemeMode.system);

  final ServerPreferencesStore _prefs; // or AppPreferencesStore

  Future<void> load() async {
    final stored = await _prefs.getString(Env.themeModeKey);
    state = _parseThemeMode(stored);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(Env.themeModeKey, _serializeThemeMode(mode));
    state = mode;
  }

  ThemeMode _parseThemeMode(String? value) => switch (value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
```

### Pattern: StateNotifier for LocaleNotifier

```dart
// Same pattern — state type is Locale? (null = use device locale)
final localeNotifierProvider =
    StateNotifierProvider<LocaleNotifier, Locale?>((ref) {
  return LocaleNotifier(ref.read(appPreferencesStoreProvider))..load();
});

class LocaleNotifier extends StateNotifier<Locale?> {
  LocaleNotifier(this._prefs) : super(null);

  Future<void> load() async {
    final stored = await _prefs.getString(Env.appLocaleKey);
    state = stored != null ? Locale(stored) : null;
  }

  Future<void> setLocale(String languageCode) async {
    await _prefs.setString(Env.appLocaleKey, languageCode);
    state = Locale(languageCode);
  }
}
```

### Pattern: SettingsRepository

```dart
// Pattern: mirror AuthRepository and ItemsRepository
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.read(dioProvider));
});

class SettingsRepository {
  const SettingsRepository(this._dio);
  final Dio _dio;

  Future<AuthUser> fetchProfile() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
    );
    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  Future<AuthUser> updateProfile(UserUpdateRequest request) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/users/self',
        data: request.toJson(),
      ),
    );
    // Response is {"item": {"name": ..., "email": ...}} — partial UserUpdate shape
    // Re-fetch or merge with cached state
    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  Future<void> changePassword({
    required String current,
    required String newPassword,
  }) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/users/change-password',
        data: {'current': current, 'new': newPassword},
      ),
    );
    // Returns 204 — no body to parse
  }
}
```

**Important:** `PUT /api/v1/users/self` response shape is `{"item": {"name": "...", "email": "..."}}` (a `UserUpdate` object, not a full `UserOut`). The repository must handle this partial shape. Options:
1. Re-fetch via `GET /api/v1/users/self` after a successful PUT to get the full `AuthUser`.
2. Merge the returned name/email into the cached `AuthUser`.
Option 1 is simpler and matches the existing `_completeAuthenticatedSession` pattern in `AuthController`.

### Pattern: ProfileController

```dart
// Mirror DashboardController's section-based state machine
// States: initial → loading → loaded(user) / failure
// Actions: load(), save(name), — password change is separate controller
```

Use `AsyncValue<AuthUser>` (standard Riverpod pattern) rather than a custom state class, since profile is a single entity with no sub-sections.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| OSS licenses page | Custom scrollable list | `Flutter LicensePage` widget | Built into Flutter framework, auto-collects all registered licenses |
| App version string | Platform channel / package_info_plus | `Env.appVersion` constant | `package_info_plus` not in pubspec; `Env.appVersion` is the established project pattern |
| Password visibility toggle | Custom icon button | Standard `TextFormField` with `obscureText` + `suffixIcon` toggle | Already implemented this way in `LoginScreen` and `RegisterScreen` |
| SharedPreferences key conflicts | Ad-hoc string literals | `Env` class constants (`themeModeKey`, `appLocaleKey`, `notificationsEnabledKey`) | Prevents typo bugs; matches existing `customServerUrlKey` pattern |
| Theme switching | Rebuild entire widget tree | `MaterialApp.router`'s `themeMode` prop watched via Riverpod | Framework handles theme propagation — just update the notifier |
| Locale switching | App restart | `MaterialApp.router`'s `locale` prop watched via Riverpod | Framework re-renders with new locale immediately |

---

## Common Pitfalls

### Pitfall 1: PUT /api/v1/users/self returns partial shape
**What goes wrong:** Code tries to parse the PUT response as a full `AuthUser` (with `isSuperuser`, `groupIds`, etc.) but the response is `{"item": {"name": "...", "email": "..."}}` only.
**Why it happens:** The backend `PUT /users/self` returns `repo.UserUpdate`, not `repo.UserOut`.
**How to avoid:** After a successful PUT, re-call `GET /api/v1/users/self` to get the full user object. Do not try to deserialize the PUT response into `AuthUser`.
**Warning signs:** `fromJson` throws or fields default to empty/null unexpectedly.

### Pitfall 2: ThemeModeNotifier initialized after MaterialApp renders
**What goes wrong:** On first launch, `ThemeModeNotifier` async-loads the preference and the app flashes the wrong theme before the preference is read.
**Why it happens:** `StateNotifier` starts with `ThemeMode.system` and updates async; `MaterialApp` renders immediately.
**How to avoid:** Accept the flash as acceptable UX (system default is a safe starting state). Alternatively, initialize from `SharedPreferences` synchronously in `main()` before `runApp` and pass as override to `ProviderScope`. If the flash is unacceptable, use a `SplashScreen` that delays `runApp` until preferences are loaded.

### Pitfall 3: /settings sub-routes not accessible from profile branch
**What goes wrong:** Navigating to `/settings/change-password` from the Profile branch fails or lands on wrong shell tab.
**Why it happens:** `/settings` is in the dashboard branch (branch 0). Calling `context.go('/settings/change-password')` from inside branch 4 (profile) switches the shell to branch 0 and shows settings — which may disorient the user.
**How to avoid:** Per UI-SPEC, Change Password is accessible only from Settings (not from Profile). Ensure the navigation flow always enters Settings first, then pushes Change Password. Use `context.push('/settings/change-password')` from `SettingsScreen` so the back button returns to Settings within the same shell branch.

### Pitfall 4: LocaleNotifier breaks localizationsDelegates
**What goes wrong:** Setting an explicit `locale` on `MaterialApp` causes fallback issues if the locale is not in `supportedLocales`.
**Why it happens:** Flutter ignores the `locale` prop if it is not in `supportedLocales`.
**How to avoid:** `LocaleNotifier` must only emit `const Locale('en')` or `const Locale('ar')` — both are in `AppLocalizations.supportedLocales`. When `state` is `null`, pass `null` to `MaterialApp.locale` (device default).

### Pitfall 5: AuthUser in authControllerProvider not updated after profile save
**What goes wrong:** Profile screen shows old name after successful save.
**Why it happens:** `authControllerProvider` holds a cached `AuthUser`. Saving profile via `SettingsRepository` updates the backend but not the auth state.
**How to avoid:** After a successful profile PUT+re-fetch, update `authControllerProvider`'s user field by calling a new `updateUser(AuthUser)` method on `AuthController`, or invalidate/re-check session. This keeps the greeting in `DashboardScreen` in sync.

### Pitfall 6: Password change 204 response body parse
**What goes wrong:** Dio throws because it tries to parse an empty body as JSON.
**Why it happens:** `PUT /api/v1/users/change-password` returns HTTP 204 with no body; Dio may error if response type is `Map<String, dynamic>`.
**How to avoid:** Use `_dio.put<void>(...)` — the `void` response type tells Dio not to parse the body. Already established pattern in `AuthRepository.logout()`.

---

## Localization — Existing vs. Required

### Existing keys relevant to Phase 8 [VERIFIED: lib/l10n/app_en.arb]
| Key | Value |
|-----|-------|
| `profile` | "Profile" |
| `settings` | "Settings" |
| `password` | "Password" |
| `showPassword` | "Show Password" |
| `hidePassword` | "Hide Password" |
| `forgotPassword` | "Forgot Password?" |
| `serverUrl` | "Server URL" |
| `serverUrlHelper` | "Use your Hoomi cloud or self-hosted server URL." |
| `save` | "Save" |
| `cancel` | "Cancel" |
| `signOut` | "Sign Out" |

### All new ARB keys required (from UI-SPEC copywriting contract)
The following keys do NOT exist in `app_en.arb` and must be added to both `app_en.arb` and `app_ar.arb`:

**Profile screen:** `profileTitle`, `editProfileTitle`, `editProfileAction`, `saveProfileChanges`, `profileLoading`, `profileError`, `profileRetry`, `profileSavedNote`, `displayNameLabel`, `emailAddressLabel`, `emailReadOnlyCaption`, `editProfileError`

**Change password:** `changePasswordTitle`, `changePasswordAction`, `updatePassword`, `currentPasswordLabel`, `newPasswordLabel`, `confirmNewPasswordLabel`, `passwordMismatchError`, `passwordUpdatedNote`, `changePasswordError`, `requiredDisplayNameError`, `requiredCurrentPasswordError`, `requiredNewPasswordError`, `requiredConfirmPasswordError`

**Settings screen:** `settingsTitle`, `settingsSectionAccount`, `settingsSectionAppearance`, `settingsSectionNotifications`, `settingsSectionServer`, `changePasswordTileLabel`, `themeLabel`, `themeLight`, `themeDark`, `themeSystem`, `languageLabel`, `languageEnglish`, `languageArabic`, `notificationsToggleLabel`, `notificationsToggleDescription`, `serverUrlStubCaption`

**About screen:** `aboutTitle`, `appVersionLabel`, `openSourceLicensesLabel`, `privacyPolicyLabel`, `termsOfServiceLabel`

**Count: ~38 new ARB keys** (English + Arabic = 76 new strings total).

---

## Theme System

### Current state [VERIFIED: lib/core/theme/app_theme.dart]
- `AppTheme.lightTheme` and `AppTheme.darkTheme` are static `ThemeData` getters — already complete.
- Both use `HoomiColors.light`/`HoomiColors.dark` extensions and `HoomiTypography.light`/`HoomiTypography.dark`.
- `HoomiColors` has `success`, `warning`, `danger`, `info` semantic tokens.
- `HoomiApp` (`core/app.dart`) currently passes `theme:` and `darkTheme:` but has NO `themeMode:` or `locale:` prop — those are the two additions Phase 8 must make.

### No new ThemeData work needed
Phase 8 only adds the `themeMode` prop and a `ThemeModeNotifier`. No new color tokens or theme extensions are needed.

---

## Environment Availability

Step 2.6: SKIPPED — Phase 8 is code-only changes consuming existing backend infrastructure. No new tools, services, CLIs, or runtimes required beyond what Phases 1–7 already use.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (SDK) + mocktail ^1.0.5 |
| Config file | none (standard `flutter test`) |
| Quick run command | `flutter test test/features/settings/ test/features/profile/ --reporter compact` |
| Full suite command | `flutter test --reporter compact` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|--------------|
| SETT-01 | `SettingsRepository.fetchProfile` calls `GET /api/v1/users/self` | unit | `flutter test test/features/settings/settings_repository_test.dart -x` | ❌ Wave 0 |
| SETT-01 | `SettingsRepository.updateProfile` calls `PUT /api/v1/users/self` | unit | `flutter test test/features/settings/settings_repository_test.dart -x` | ❌ Wave 0 |
| SETT-01 | `SettingsRepository.changePassword` calls `PUT /api/v1/users/change-password` | unit | `flutter test test/features/settings/settings_repository_test.dart -x` | ❌ Wave 0 |
| SETT-01 | Wrong current password surfaces error (not crash) | unit | `flutter test test/features/settings/settings_repository_test.dart -x` | ❌ Wave 0 |
| SETT-02 | `ProfileScreen` renders display name and email from loaded state | widget | `flutter test test/features/profile/profile_screen_test.dart -x` | ❌ Wave 0 |
| SETT-02 | `ProfileScreen` renders `LoadingView` in loading state | widget | `flutter test test/features/profile/profile_screen_test.dart -x` | ❌ Wave 0 |
| SETT-02 | `ProfileScreen` renders `ErrorView` with retry on failure | widget | `flutter test test/features/profile/profile_screen_test.dart -x` | ❌ Wave 0 |
| SETT-02 | `ProfileAvatar` shows initials when no avatar URL | widget | `flutter test test/features/profile/profile_avatar_test.dart -x` | ❌ Wave 0 |
| SETT-03 | `ThemeModeNotifier` persists selection to SharedPreferences | unit | `flutter test test/features/settings/theme_mode_notifier_test.dart -x` | ❌ Wave 0 |
| SETT-03 | `ThemeModeNotifier` loads saved preference on startup | unit | `flutter test test/features/settings/theme_mode_notifier_test.dart -x` | ❌ Wave 0 |
| SETT-03 | `LocaleNotifier` updates locale immediately without restart | unit | `flutter test test/features/settings/locale_notifier_test.dart -x` | ❌ Wave 0 |
| SETT-03 | `ChangePasswordScreen` disables submit when fields are blank | widget | `flutter test test/features/settings/change_password_screen_test.dart -x` | ❌ Wave 0 |
| SETT-03 | Password mismatch error appears when new ≠ confirm | widget | `flutter test test/features/settings/change_password_screen_test.dart -x` | ❌ Wave 0 |
| SETT-04 | `AboutScreen` displays `Env.appVersion` | widget | `flutter test test/features/settings/about_screen_test.dart -x` | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/features/settings/ test/features/profile/ --reporter compact`
- **Per wave merge:** `flutter test --reporter compact`
- **Phase gate:** Full suite green + `flutter analyze` clean before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/settings/settings_repository_test.dart` — covers SETT-01 (mock Dio)
- [ ] `test/features/profile/profile_screen_test.dart` — covers SETT-02 widget states
- [ ] `test/features/profile/profile_avatar_test.dart` — covers SETT-02 avatar fallback
- [ ] `test/features/settings/theme_mode_notifier_test.dart` — covers SETT-03 theme persistence
- [ ] `test/features/settings/locale_notifier_test.dart` — covers SETT-03 locale persistence
- [ ] `test/features/settings/change_password_screen_test.dart` — covers SETT-03 form validation
- [ ] `test/features/settings/about_screen_test.dart` — covers SETT-04 version display
- [ ] `test/helpers/mock_settings_repository.dart` — shared mock via mocktail

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Current password required for change — enforced server-side at `PUT /api/v1/users/change-password` |
| V3 Session Management | no | No session changes in Phase 8 |
| V4 Access Control | yes | All endpoints require Bearer token — handled by `AuthInterceptor` |
| V5 Input Validation | yes | Client-side: display name non-empty, passwords match. Server-side validates further. |
| V6 Cryptography | no | Password hashing is server-side; client transmits plaintext over TLS only |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Password field leak via logs | Information Disclosure | `LogInterceptor(requestBody: false)` in production. Verify `kDebugMode` gate on `LogInterceptor` — already present in `dioProvider`. |
| Duplicate password change submission | Tampering | Disable submit button while request is in-flight (submitting state) |
| Stale session showing wrong profile after logout/login as different user | Spoofing | Invalidate `profileControllerProvider` on logout; `authControllerProvider` already clears state on logout |
| Server URL stub enabling premature self-host config | Elevation of Privilege | Stub is read-only in Phase 8; no `setString` call for server URL from settings UI in Phase 8 |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `PUT /api/v1/users/self` requires both `name` and `email` fields (not name-only partial update) | Backend API Endpoints | Profile save silently drops email or returns 400 — fix by always sending both fields from existing AuthUser |
| A2 | `PUT /api/v1/users/self` response `{"item": {"name":"...","email":"..."}}` can be parsed via `WrappedAuthUser` if a partial `AuthUser` is tolerated, or requires a separate `UserUpdateResponse` model | Backend API Endpoints | Deserialization fails — fix by defining a minimal `UserUpdateResponse` freezed model |
| A3 | No avatar URL is returned by any user endpoint in this backend version | Backend API Endpoints (UserOut struct) | If future backend version adds avatar, Phase 8 code ignores it — acceptable, deferred |
| A4 | Wrong current password returns a non-2xx HTTP response (not a 200 with error body) | Backend API Endpoints | Error not surfaced to user — fix by checking response body for error indicators |

---

## Open Questions (RESOLVED)

1. **Does AuthController need a `updateUser` method after profile save?** [RESOLVED]
   - What we know: `authControllerProvider` holds `AuthState.user` used by `DashboardScreen` greeting.
   - What's unclear: Whether the planner should add an `updateUser(AuthUser)` method to `AuthController` or if profile controller manages its own independent user state.
   - Recommendation: Add `updateUser` to `AuthController` so the greeting stays in sync. Single source of truth for the current user.
   - **Resolution:** Plan 8.2 Task 1 adds `updateUser(AuthUser)` to `AuthController`. `ProfileController` calls it after a successful PUT+re-fetch so `DashboardScreen` greeting stays in sync.

2. **SharedPreferences instance — shared or separate?** [RESOLVED]
   - What we know: `ServerConfigController` uses `SharedPreferencesAsync()` directly.
   - What's unclear: Whether `ThemeModeNotifier` and `LocaleNotifier` should share the same `ServerPreferencesStore` provider or get a new `appPreferencesStoreProvider`.
   - Recommendation: Create a new `appPreferencesStoreProvider` (same implementation) to avoid tight coupling between server config and app preferences. They're different concern domains.
   - **Resolution:** Plan 8.1 Task 1 creates a dedicated `appPreferencesStoreProvider` (separate from `serverPreferencesStoreProvider`). `ThemeModeNotifier` and `LocaleNotifier` use `appPreferencesStoreProvider`; server config remains on its own provider.

---

## Sources

### Primary (HIGH confidence)
- `lib/core/routing/app_router.dart` — routing structure, `/settings` branch placement, `/profile` branch
- `lib/core/app.dart` — `HoomiApp` MaterialApp integration point
- `lib/core/api/server_config_provider.dart` — SharedPreferencesAsync pattern
- `lib/core/env.dart` — existing SharedPreferences keys, `appVersion`
- `lib/features/auth/data/auth_repository.dart` — `_guard` pattern, confirmed `/api/v1/users/self` endpoint
- `lib/features/auth/models/auth_models.dart` — `AuthUser`, `WrappedAuthUser` shapes
- `lib/features/auth/auth_controller.dart` — `AuthState.user` cache
- `lib/core/theme/app_theme.dart` — `lightTheme`/`darkTheme` ready, no `themeMode` prop yet
- `lib/features/profile/ui/profile_screen.dart` — confirmed placeholder to replace
- `pubspec.yaml` — confirmed `shared_preferences`, no `package_info_plus`
- `raw.githubusercontent.com/sysadminsmedia/homebox/main/backend/app/api/handlers/v1/v1_ctrl_user.go` — confirmed endpoints and request shapes
- `raw.githubusercontent.com/sysadminsmedia/homebox/main/backend/internal/data/repo/repo_users.go` — confirmed `UserOut` and `UserUpdate` struct fields

### Secondary (MEDIUM confidence)
- `lib/l10n/app_en.arb` — confirmed existing localization keys; new keys enumerated from UI-SPEC

---

## Metadata

**Confidence breakdown:**
- Backend endpoints: HIGH — verified from live backend source
- Standard stack: HIGH — verified from pubspec.yaml
- Architecture patterns: HIGH — verified from codebase
- SharedPreferences keys: HIGH — Env.dart verified, new keys are ASSUMED
- Routing changes: HIGH — verified from app_router.dart
- Localization gaps: HIGH — verified by ARB file scan
- Avatar: HIGH — confirmed no avatar field in UserOut
- Test infrastructure: MEDIUM — test directory structure not scanned; standard Flutter test assumed

**Research date:** 2026-05-13
**Valid until:** 2026-06-13 (backend endpoints stable; Flutter/Riverpod APIs stable)
