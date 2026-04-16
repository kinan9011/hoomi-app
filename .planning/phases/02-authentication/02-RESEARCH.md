# Phase 02: Authentication - Research

**Researched:** 2026-04-16
**Domain:** Flutter, Authentication, JWT, 2FA, Security
**Confidence:** HIGH

## Summary

This phase focuses on implementing a complete, secure authentication flow for the Hoomi app. The existing codebase has a skeleton for login and routing but currently relies on `SharedPreferences` for token storage, which violates the security requirements (AUTH-03). The core implementation will transition to `FlutterSecureStorage` for tokens and implement a robust `QueuedInterceptor` in Dio to handle automatic token refresh (AUTH-04) without race conditions.

The generated `hoomi_api` package provides all necessary endpoints for login, registration, 2FA setup, and verification. The navigation layer (`go_router`) will be enhanced with reactive redirection based on authentication state, ensuring unauthenticated users are consistently directed to the login or registration screens.

**Primary recommendation:** Refactor `AuthRepository` to use `FlutterSecureStorage`, implement a `QueuedInterceptor` for token refresh, and build out the presentation layer for registration and 2FA setup.

<user_constraints>
## User Constraints (from CONTEXT.md)

*No CONTEXT.md found for this phase. Research is based on ROADMAP.md and REQUIREMENTS.md.*
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| AUTH-01 | User can log in with email and password | `AuthenticationApi.v1UsersLoginPost` identified in `hoomi_api`. |
| AUTH-02 | User can register a new account | `UserApi.v1UsersRegisterPost` identified in `hoomi_api`. |
| AUTH-03 | Auth token stored securely (flutter_secure_storage) | `flutter_secure_storage` ^10.0.0 is available in `pubspec.yaml`. |
| AUTH-04 | Token refresh handled automatically on 401 | `QueuedInterceptor` in `dio` documented for this use case. |
| AUTH-05 | User can log out (clears all local state) | `AuthenticationApi.v1UsersLogoutPost` and `FlutterSecureStorage.deleteAll` support this. |
| AUTH-06 | Session persists across app restart | `AuthRepository` can load initial token from secure storage. |
| AUTH-07 | User can set up 2FA (TOTP) | `Class2FAApi.v1UsersSelfTotpSetupPost` identified in `hoomi_api`. |
| AUTH-08 | User can verify 2FA during login | `Class2FAApi.v1UsersSelf2faVerifyPost` identified in `hoomi_api`. |
</phase_requirements>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Login | Browser / Client | API / Backend | Client collects credentials; API validates and issues JWT. |
| Register | Browser / Client | API / Backend | Client collects user data; API creates account. |
| Token Refresh | Browser / Client | API / Backend | Dio interceptor detects 401 and calls API refresh. |
| Secure Storage | Browser / Client | — | Client stores tokens in platform-native secure vaults. |
| Redirect Guards | Browser / Client | — | GoRouter handles unauthorized access attempts. |
| 2FA Verification | Browser / Client | API / Backend | Client collects TOTP; API validates it for session issuance. |

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| dio | ^5.4.3+1 | HTTP client | Industry standard for Flutter; supports queued interceptors. [VERIFIED: pubspec.yaml] |
| flutter_riverpod | ^2.5.1 | State management | Reactive, compile-safe, and handles async state well. [VERIFIED: pubspec.yaml] |
| flutter_secure_storage | ^10.0.0 | Secure persistence | Uses iOS Keychain and Android Keystore (AES). [VERIFIED: pubspec.yaml] |
| go_router | ^14.1.4 | Routing | Declarative routing with built-in redirection support. [VERIFIED: pubspec.yaml] |
| hoomi_api | local | Generated API | Type-safe interaction with Hoomi backend services. [VERIFIED: pubspec.yaml] |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|--------------|
| shared_preferences | ^2.2.3 | Simple storage | For non-sensitive settings (theme, server URL). [VERIFIED: pubspec.yaml] |
| validator | — | Form validation | Optional; simplifies email/password validation logic. [ASSUMED] |

**Installation:**
```bash
# Core packages already present in pubspec.yaml
flutter pub get
```

## Architecture Patterns

### System Architecture Diagram

```mermaid
graph TD
    UI[Login/Register Screen] -->|calls| CTRL[AuthController]
    CTRL -->|uses| REPO[AuthRepository]
    REPO -->|calls| API[Hoomi API Client]
    API -->|uses| DIO[Dio with Interceptors]
    DIO -->|AuthInterceptor| REQ[Network Request]
    RESP[Network Response] -->|401 Error| REFRESH[Refresh Interceptor]
    REFRESH -->|gets token| REPO
    REPO -->|stores| FSS[FlutterSecureStorage]
    REPO -->|reads| FSS
    ROUTER[GoRouter] -->|watches| AUTH_STATE[Auth State Provider]
    AUTH_STATE -->|redirects| UI
```

### Recommended Project Structure
```
lib/src/features/authentication/
├── data/
│   └── auth_repository.dart      # Persistence and low-level API calls
├── domain/
│   └── auth_state.dart           # Typed state classes (Authenticated, Unauthenticated)
└── presentation/
    ├── auth_controller.dart      # ViewModels for login/register/2FA logic
    ├── login_screen.dart         # Login UI
    ├── register_screen.dart      # Registration UI
    └── setup_2fa_screen.dart     # 2FA setup and QR display
```

### Pattern 1: Queued Token Refresh
**What:** Use `QueuedInterceptor` in Dio to handle 401 Unauthorized errors by attempting a token refresh and retrying original requests.
**When to use:** Required for AUTH-04 to prevent multiple refresh calls from concurrent requests.
**Example:**
```typescript
// Source: https://context7.com/cfug/dio/llms.txt (Adapted for Dart)
class TokenRefreshInterceptor extends QueuedInterceptor {
  final Ref ref;
  bool _isRefreshing = false;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;
      try {
        // Refresh token logic
        final newToken = await ref.read(authRepositoryProvider).refresh();
        // Retry original request
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
        final response = await ref.read(dioProvider).fetch(err.requestOptions);
        handler.resolve(response);
      } catch (e) {
        handler.next(err);
      } finally {
        _isRefreshing = false;
      }
    } else {
      handler.next(err);
    }
  }
}
```

### Anti-Patterns to Avoid
- **Manual Navigation Guards:** Putting navigation logic inside build methods or button callbacks instead of `go_router` redirection.
- **Storing JWT in SharedPreferences:** Exposes tokens to root users on Android and isn't encrypted on iOS.
- **Leaking Tokens in Logs:** Ensure the logging interceptor filters out the `Authorization` header.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Secure Storage | Custom encryption | flutter_secure_storage | Handles complex OS-level security (Keystore/Keychain). |
| API Client | Manual Dio calls | hoomi_api package | Generated from OpenAPI; type-safe and consistent. |
| Form Validation | Complex Regex | validator or built-in | Standardizes validation across the app. |
| Navigation Redir | Manual context.go | GoRouter redirect | Centralizes logic and handles browser history correctly. |

## Runtime State Inventory

| Category | Items Found | Action Required |
|----------|-------------|------------------|
| Stored data | `auth_token` in `SharedPreferences` | **Migration Required**: Move token to `FlutterSecureStorage` and clear from prefs. [VERIFIED: auth_repository.dart] |
| Live service config | None | — |
| OS-registered state | None | — |
| Secrets/env vars | API tokens in memory | Ensure they are cleared on logout. |
| Build artifacts | None | — |

## Common Pitfalls

### Pitfall 1: Refresh Token Infinite Loops
**What goes wrong:** If the refresh endpoint itself returns 401, the interceptor might try to refresh again, causing a loop.
**How to avoid:** Explicitly check the request path in `onError`. Never attempt to refresh if the failed request was the refresh request itself.

### Pitfall 2: Race Conditions on App Startup
**What goes wrong:** Router attempts to redirect before the initial token check from `FlutterSecureStorage` is complete.
**How to avoid:** Use a `FutureProvider` or `StateNotifier` for auth state that starts in a `Loading` state, preventing redirection until persistence is resolved.

### Pitfall 3: Android Options for Secure Storage
**What goes wrong:** Default Android options may fail on older devices or with specific backup settings.
**How to avoid:** Use `AndroidOptions(encryptedSharedPreferences: true)` for better compatibility with modern Android security standards. [CITED: flutter_secure_storage docs]

## Code Examples

### Secure Storage Provider
```dart
// Source: lib/src/services/secure_storage_provider.dart
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
});
```

### Reactive Router Redirection
```dart
// Source: Based on https://pub.dev/documentation/go_router/latest/topics/Redirection-topic
final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/';
      return null;
    },
    // ... routes
  );
});
```

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Refresh endpoint uses same JWT header | Pattern 1 | Interceptor logic may need to use separate Refresh Token. |
| A2 | hoomi_api `AuthenticationApi` methods | Phase Req | If methods differ, implementation tasks will need update. |
| A3 | migration from prefs needed | Runtime State | If no users exist yet, migration is unnecessary overhead. |

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | All | ✓ | 3.41.5 | — |
| Dart SDK | All | ✓ | 3.11.3 | — |
| hoomi_api | All | ✓ | local | — |
| Android Device/Emulator | Testing 2FA/FSS | ✓ | API 33 | iOS Simulator |

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test |
| Config file | default |
| Quick run command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| AUTH-01 | Successful Login | Integration | `flutter test test/features/auth/login_test.dart` | ❌ Wave 0 |
| AUTH-03 | Token Persistence | Unit | `flutter test test/features/auth/persistence_test.dart` | ❌ Wave 0 |
| AUTH-04 | Auto Token Refresh | Integration | `flutter test test/features/auth/refresh_test.dart` | ❌ Wave 0 |

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | JWT + 2FA (TOTP) |
| V3 Session Management | yes | Token Refresh + Secure Storage |
| V5 Input Validation | yes | Email/Password validation rules |
| V6 Cryptography | yes | platform-native (Keychain/Keystore) |

### Known Threat Patterns for Flutter/Dio

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Token Theft | Information Disclosure | Store in Secure Storage, not SharedPreferences |
| Replay Attack | Spoofing | Short-lived JWTs with Refresh Tokens |
| UI Redirection | Spoofing | Strict GoRouter guard logic |

## Sources

### Primary (HIGH confidence)
- `/cfug/dio` - QueuedInterceptor usage
- `/websites/pub_dev_go_router` - Redirection patterns
- `/juliansteenbakker/flutter_secure_storage` - Platform options
- `pubspec.yaml` - Project versions

### Secondary (MEDIUM confidence)
- `hoomi_api` source code - API method discovery

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - Verified via pubspec and docs.
- Architecture: HIGH - Standard Riverpod/GoRouter patterns.
- Pitfalls: MEDIUM - Based on common Flutter auth experiences.

**Research date:** 2026-04-16
**Valid until:** 2026-05-16
