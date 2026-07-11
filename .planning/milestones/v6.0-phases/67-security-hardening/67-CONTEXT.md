# Phase 67: Security Hardening — Context

**Gathered:** 2026-06-13
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous --auto mode)

<domain>
## Phase Boundary

Harden the app's network layer and data storage against token interception and unauthorized data access — token refresh works silently, stored credentials are encrypted, cleartext traffic is blocked at OS level, and the release binary is obfuscated.

**Requirements:** SEC-03, SEC-05, SEC-06, SEC-07, SEC-08, SEC-09

</domain>

<decisions>
## Implementation Decisions

### SEC-03: 401 token refresh interceptor
No refresh endpoint currently exists in AuthRepository. Add `refreshToken()` at `/api/v1/users/self/api-token/refresh` (POST, returns TokenResponse). `AuthInterceptor` already extends `QueuedInterceptor` — ideal for thread-safe refresh. Add `onError` that: catches 401, calls refresh, updates token in AuthTokenStore + activeAuthTokenProvider, retries original request with new token. If refresh itself gets 401 or throws, call logout callback and re-throw.

### SEC-05: WS URI sanitization confirmation
Phase 66 removed query params from URI construction — the `printLog` URI will already be clean. Verify no other log statement in websocket_service.dart prints the token. No code change expected; add explicit grep validation to confirm.

### SEC-06: Encrypted SharedPreferences
Change `secure_storage_provider.dart`: `FlutterSecureStorage(aOptions: AndroidOptions(encryptedSharedPreferences: true), iOptions: IOSOptions(accessibility: KeychainAccessibility.first))`.

### SEC-07: Network Security Config
Create `android/app/src/main/res/xml/network_security_config.xml` with cleartext blocked. Add `android:networkSecurityConfig="@xml/network_security_config"` to `<application>` in AndroidManifest.xml. Also create `android/app/src/main/res/xml/` directory.

### SEC-08: R8/ProGuard obfuscation
Enable `isMinifyEnabled = true` and `isShrinkResources = true` in release buildType. Create `android/app/proguard-rules.pro` with Flutter + Sentry + Dio + Riverpod keep rules. Add `proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")` to release block.

### SEC-09: Bearer prefix on Authorization header
Current: `options.headers['Authorization'] = storedToken;` — missing `Bearer ` prefix. Fix: `options.headers['Authorization'] = 'Bearer $storedToken';`.

</decisions>

<code_context>
## Existing Code Insights

- AuthInterceptor: `lib/core/api/interceptors/auth_interceptor.dart` — extends QueuedInterceptor, only has `onRequest`. Sets `Authorization: $token` (no Bearer prefix — SEC-09).
- AuthRepository: `lib/features/auth/data/auth_repository.dart` — no refresh endpoint. Has login, logout, currentUser, verifyTwoFactor.
- SecureStorageProvider: `lib/core/auth/secure_storage_provider.dart` — `AndroidOptions()` only, no encryption options.
- AndroidManifest: no `networkSecurityConfig` attribute.
- build.gradle.kts: `isMinifyEnabled = false` (set in Phase 66).
- WebSocket logs: Phase 66 fixed — URI has no query params. SEC-05 is verify-only.

</code_context>

<specifics>
## Specific Ideas

- `QueuedInterceptor.onError` already serializes parallel requests during refresh — no mutex needed
- Pass `refreshToken` and `onLogout` as callbacks to `AuthInterceptor` (injects via `dio_provider.dart`)
- ProGuard rules: Flutter keeps are handled by Flutter Gradle plugin; add Sentry, Riverpod, Freezed, and Dio specifically
- `res/xml/` directory must be created before writing network_security_config.xml

</specifics>
