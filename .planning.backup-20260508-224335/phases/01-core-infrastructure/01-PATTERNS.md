# Phase 01 — Pattern Map

**Generated:** 2026-04-16
**Phase:** 01 — Core Infrastructure

## Codebase Patterns Extracted

### 1. Provider Pattern (Riverpod)
**File:** `lib/src/services/shared_preferences_provider.dart`
**Role:** Dependency injection / service provider

```dart
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});
```
> Pattern: `Provider<T>((ref) { ... })` with `UnimplementedError` sentinel for overrides in tests.
> New providers for `SecureStorageProvider` MUST use this same structure.

---

### 2. Repository Pattern
**File:** `lib/src/features/authentication/data/auth_repository.dart`
**Role:** Data layer over a storage primitive

```dart
class AuthRepository {
  AuthRepository(this._prefs);
  final SharedPreferences _prefs;

  String? get authToken => _prefs.getString(_authTokenKey);
  Future<void> setAuthToken(String token) async { ... }
  Future<void> clearAuthToken() async { ... }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return AuthRepository(prefs);
});

final authTokenProvider = Provider<String?>((ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  return authRepo.authToken;
});
```
> Pattern: Repository class → repositoryProvider → derived value provider (3-tier).
> `SecureStorageAuthRepository` should replicate this structure, replacing `SharedPreferences` with `FlutterSecureStorage`.

---

### 3. HTTP Client Extension (http.BaseClient)
**File:** `lib/src/services/api_client_provider.dart`
**Role:** HTTP middleware / auth injection

```dart
class AuthClient extends http.BaseClient {
  final http.Client _inner;
  final Ref ref;
  AuthClient(this._inner, this.ref);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final token = ref.read(authTokenProvider);
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    return _inner.send(request);
  }
}

final hoomiApiProvider = Provider<ApiClient>((ref) {
  final backendUrl = ref.watch(backendUrlProvider);
  final client = ApiClient(basePath: backendUrl);
  client.client = AuthClient(http.Client(), ref);
  return client;
});
```
> **Critical:** The generated `hoomi_api` uses `http` package (NOT Dio). Error mapping and logging interceptors must be added here inside `AuthClient.send()`, NOT via Dio interceptors.

---

### 4. Theme Pattern (Current — Minimal)
**File:** `lib/src/theme/app_theme.dart`
**Role:** Material theme entry point

```dart
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      brightness: Brightness.light,
    );
  }
  static ThemeData get darkTheme { ... }
}
```
> **Target state:** Extend `lightTheme` and `darkTheme` to attach `HoomiColors`, `HoomiSpacing`, `HoomiTypography` ThemeExtensions. Replace `colorSchemeSeed: Colors.blue` with a full explicit `ColorScheme.fromSeed(seedColor: const Color(0xFF1A5CFF), ...)`.

---

### 5. App Entry Pattern
**File:** `lib/src/app.dart`
**Role:** Root widget hooking theme + router

```dart
class HoomiApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Hoomi',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: goRouter,
    );
  }
}
```
> New theme extensions attach inside `AppTheme`, not in `HoomiApp`. This file does NOT need modification.

---

### 6. Current Dependencies Status
**File:** `pubspec.yaml`

| Package | Status |
|---------|--------|
| `flutter_riverpod: ^2.5.1` | ✅ Present |
| `go_router: ^14.1.4` | ✅ Present |
| `dio: ^5.4.3+1` | ✅ Present (not used for API yet) |
| `shared_preferences: ^2.2.3` | ✅ Present |
| `http: ^0.13.6` | ✅ Present (used by hoomi_api) |
| `hoomi_api` (path) | ✅ Present |
| `flutter_secure_storage` | ❌ **MISSING — must be added** |
| `google_fonts` | ❌ **MISSING — must be added** |
| `shimmer` | ❌ MISSING — needed for skeleton loading |

---

### 7. Existing Directory Structure

```
lib/
  src/
    app.dart                     ← Root widget (ConsumerWidget)
    app_init.dart                ← Init logic
    env.dart                     ← (empty now — needs env vars)
    theme/
      app_theme.dart             ← TARGET for ThemeExtensions
    services/
      api_client_provider.dart   ← AuthClient (http.BaseClient)
      shared_preferences_provider.dart ← Provider pattern template
    routing/
      app_router.dart            ← GoRouter setup
    features/
      authentication/
        data/auth_repository.dart   ← Repository pattern template
        presentation/login_screen.dart
      settings/
        data/settings_repository.dart
        presentation/custom_server_screen.dart
        presentation/paywall_screen.dart
    common_widgets/              ← TARGET for LoadingView, ErrorView, EmptyStateView
    utils/                       ← TARGET for breakpoints.dart, exceptions.dart
```

## PATTERN MAPPING COMPLETE
