# Phase 67: Security Hardening — Plan

**Goal:** Harden network layer and data storage — silent token refresh on 401, encrypted credentials, cleartext blocked at OS level, obfuscated release binary.
**Requirements:** SEC-03, SEC-05, SEC-06, SEC-07, SEC-08, SEC-09

---

## Task 1 — SEC-09: Add Bearer prefix to Authorization header

**File:** `lib/core/api/interceptors/auth_interceptor.dart`

**Current:** `options.headers['Authorization'] = storedToken;`

**Fix:** Replace with:
```dart
options.headers['Authorization'] = 'Bearer $storedToken';
```

Do this FIRST — SEC-03 refresh interceptor will also set a new token using this same pattern; fix the prefix before adding retry logic.

**Validation:** `grep 'Authorization' lib/core/api/interceptors/auth_interceptor.dart` shows `'Bearer $storedToken'`.

**Note:** `auth_repository.dart`'s `verifyTwoFactor` sets `Authorization: pendingToken` directly via per-request `Options`, bypassing the interceptor. This is intentional — the pending token from 2FA initiation is a temporary credential, not a Bearer session token. No change needed there.

---

## Task 2 — SEC-03: 401 silent token refresh interceptor

### 2a. Add refreshToken() to AuthRepository

**File:** `lib/features/auth/data/auth_repository.dart`

Add method:
```dart
Future<TokenResponse> refreshToken() async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/api-token/refresh'),
  );
  return TokenResponse.fromJson(response.data ?? const {});
}
```

### 2b. Rewrite AuthInterceptor to add 401 retry

**File:** `lib/core/api/interceptors/auth_interceptor.dart`

Replace entire file. Key fix: `Dio` instance passed as constructor parameter so `_dio.fetch(retryOptions)` can retry the original request.

```dart
import 'package:dio/dio.dart';

import '../auth_token_store.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required Dio dio,
    required AuthTokenStore tokenStore,
    required Future<String?> Function() readActiveToken,
    required Future<String?> Function() refreshToken,
    required Future<void> Function() onLogout,
  })  : _dio = dio,
        _tokenStore = tokenStore,
        _readActiveToken = readActiveToken,
        _refreshToken = refreshToken,
        _onLogout = onLogout;

  final Dio _dio;
  final AuthTokenStore _tokenStore;
  final Future<String?> Function() _readActiveToken;
  final Future<String?> Function() _refreshToken;
  final Future<void> Function() _onLogout;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final inMemoryToken = await _readActiveToken();
    final storedToken = inMemoryToken ?? await _tokenStore.readToken();

    if (storedToken != null && storedToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $storedToken';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    try {
      final newToken = await _refreshToken();
      if (newToken == null || newToken.isEmpty) {
        await _onLogout();
        handler.next(err);
        return;
      }

      // Retry original request with the refreshed token
      final retryOptions = err.requestOptions.copyWith(
        headers: {
          ...err.requestOptions.headers,
          'Authorization': 'Bearer $newToken',
        },
      );
      final response = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } catch (_) {
      await _onLogout();
      handler.next(err);
    }
  }
}
```

**Note:** `QueuedInterceptor` serializes all 401s — only one refresh fires even under concurrent requests. `_dio.fetch()` replays the original request with the new token.

### 2c. Update dio_provider.dart to wire refresh callbacks

**File:** `lib/core/api/dio_provider.dart`

Pass `dio` instance and callbacks. Since `Dio` is constructed first, then `AuthInterceptor` is added, the same `dio` reference is valid:

Replace the `AuthInterceptor` addition block:
```dart
dio.interceptors.add(
  AuthInterceptor(
    dio: dio,
    tokenStore: tokenStore,
    readActiveToken: () async => ref.read(activeAuthTokenProvider),
    refreshToken: () async {
      try {
        final response = await ref.read(authRepositoryProvider).refreshToken();
        final newToken = response.token;
        ref.read(activeAuthTokenProvider.notifier).state = newToken;
        await tokenStore.writeToken(newToken);
        return newToken;
      } catch (_) {
        return null;
      }
    },
    onLogout: () async {
      try {
        await ref.read(authControllerProvider.notifier).logout();
      } catch (_) {
        ref.read(activeAuthTokenProvider.notifier).state = null;
        await tokenStore.clearToken();
      }
    },
  ),
);
```

Add import at top of `dio_provider.dart`:
```dart
import '../../features/auth/auth_controller.dart';
import '../../features/auth/data/auth_repository.dart';
```

**Validation:** `grep -n '401\|refreshToken\|onLogout' lib/core/api/interceptors/auth_interceptor.dart` shows refresh logic.

---

## Task 3 — SEC-05: Verify WS logs contain no token

**File:** `lib/core/websocket/websocket_service.dart`

**Action:** Run verification — Phase 66 already removed query params from URI. Confirm:
```bash
grep -n 'token\|access_token\|queryParameters' lib/core/websocket/websocket_service.dart
```

Expected: only `token` in class field definition (`final String token;`) and protocols array (`protocols: [token]`). No query params. No log line prints the token value.

If any log line prints `token` as a string value (not the field name): redact it.

**No code change expected** unless a log prints the token value directly.

---

## Task 4 — SEC-06: Encrypted SharedPreferences + iOS Keychain options

**File:** `lib/core/auth/secure_storage_provider.dart`

Replace with:
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Provider for FlutterSecureStorage with platform-hardened options.
/// Android: encrypted shared preferences (hardware-backed when available)
/// iOS: accessible only after first device unlock (survives app restart)
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first),
  );
});
```

**Validation:** `grep 'encryptedSharedPreferences\|KeychainAccessibility' lib/core/auth/secure_storage_provider.dart` shows both options.

---

## Task 5 — SEC-07: Android Network Security Config

### 5a. Create res/xml directory and config file

**New file:** `android/app/src/main/res/xml/network_security_config.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <!-- Block cleartext traffic to all domains (enforces HTTPS everywhere) -->
    <base-config cleartextTrafficPermitted="false">
        <trust-anchors>
            <certificates src="system" />
        </trust-anchors>
    </base-config>
    <!-- Allow user-installed certificates in debug builds only (for Charles/mitmproxy) -->
    <debug-overrides>
        <trust-anchors>
            <certificates src="user" />
        </trust-anchors>
    </debug-overrides>
</network-security-config>
```

### 5b. Reference in AndroidManifest.xml

**File:** `android/app/src/main/AndroidManifest.xml`

Add `android:networkSecurityConfig="@xml/network_security_config"` to the `<application>` tag:

Change:
```xml
    <application
        android:label="hoomi_app"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
```

To:
```xml
    <application
        android:label="hoomi_app"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher"
        android:networkSecurityConfig="@xml/network_security_config">
```

**Validation:** `grep 'networkSecurityConfig' android/app/src/main/AndroidManifest.xml` shows the attribute.

---

## Task 6 — SEC-08: R8/ProGuard minification + obfuscation

### 6a. Create proguard-rules.pro

**New file:** `android/app/proguard-rules.pro`

```pro
# Flutter — keep generated class names
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Sentry — keep stack trace symbols
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception
-keep class io.sentry.** { *; }

# Dio / OkHttp — keep serialization
-keepattributes Signature
-keepattributes *Annotation*
-dontwarn okhttp3.**
-dontwarn okio.**

# Freezed / json_serializable — keep generated fromJson/toJson
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# Keep R8 from removing Dart isolate entry points
-keep class com.google.crypto.tink.** { *; }
```

### 6b. Enable minification in build.gradle.kts

**File:** `android/app/build.gradle.kts`

In the `release` buildType block, change:
```kotlin
isMinifyEnabled = false
isShrinkResources = false
```

To:
```kotlin
isMinifyEnabled = true
isShrinkResources = true
proguardFiles(
    getDefaultProguardFile("proguard-android-optimize.txt"),
    "proguard-rules.pro"
)
```

**Validation:** `grep 'isMinifyEnabled\|proguardFiles' android/app/build.gradle.kts` shows `true` and proguard file reference.

---

## Execution Order

1. Task 1 (SEC-09: Bearer prefix) — standalone, no deps
2. Task 2a (auth_repository refresh method) — no deps
3. Task 2b (auth_interceptor 401 retry) — after Task 1 (needs Bearer prefix)
4. Task 2c (dio_provider wiring) — after Task 2a + 2b
5. Task 3 (SEC-05: verify WS logs) — verify-only, any order
6. Task 4 (SEC-06: encrypted storage) — standalone
7. Task 5a + 5b (SEC-07: network security config) — standalone
8. Task 6a + 6b (SEC-08: ProGuard) — standalone
9. `flutter pub get` + `flutter analyze` — must pass clean

## Threat Model

| Threat | Mitigation |
|--------|-----------|
| Expired token → silent re-auth failure | 401 interceptor refreshes and retries automatically |
| Token stored unencrypted on Android | AndroidOptions(encryptedSharedPreferences: true) |
| Network MitM via cleartext HTTP | Network security config blocks all cleartext |
| APK reverse-engineering | R8 minification + obfuscation |
| Token sent without standard RFC prefix | Bearer prefix on all Authorization headers |
| Token in WS URI logs | Verified clean by Phase 66 fix |
