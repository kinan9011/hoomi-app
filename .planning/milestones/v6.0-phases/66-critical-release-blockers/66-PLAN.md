# Phase 66: Critical Release Blockers — Plan

**Goal:** Make the app safe to submit to production stores — tokens never logged, release build signed with production keystore, all API traffic uses HTTPS, every unhandled error reaches a crash reporter.
**Requirements:** SEC-01, SEC-02, SEC-04, OPS-01, PROD-01

---

## Task 1 — SEC-01: Remove auth token from WebSocket URI

**File:** `lib/core/websocket/websocket_service.dart`

**Current problem:** Token injected as query parameter `?access_token=<token>` — visible in server/proxy logs even over TLS. Log line prints the full URI including the token.

**Change `connect()` method:**

1. Build `wsUri` WITHOUT `queryParameters`:
```dart
final wsUri = httpUri.replace(
  scheme: wsScheme,
  path: '/api/v1/ws/events',
);
```

2. Pass token via WebSocket sub-protocols array (server already documents sub-protocol auth):
```dart
if (channelFactory != null) {
  _channel = channelFactory!(wsUri, [token]);
} else {
  _channel = WebSocketChannel.connect(wsUri, protocols: [token]);
}
```

3. Sanitize log line (log URI without query params — already clean after fix):
```dart
printLog('[WebSocket] connecting to $wsUri');
```
No change needed after removing query params from URI construction.

**Validation:** `grep -r 'access_token' lib/core/websocket/` returns no matches after the fix.

---

## Task 2 — SEC-04: Fix default API URL to HTTPS + release assertion

**File:** `lib/core/env.dart`

**Current problem:** Default `'http://192.168.8.221:7745'` — plaintext HTTP to private LAN IP ships in release builds.

**Changes:**

1. Change `DEFAULT_BASE_URL` default value:
```dart
'DEFAULT_BASE_URL': const String.fromEnvironment(
  'DEFAULT_BASE_URL',
  defaultValue: 'https://hoomi-backend.kinan.me',
),
```

2. Add SENTRY_DSN and ENV constants (used by Task 3):
```dart
'SENTRY_DSN': const String.fromEnvironment('SENTRY_DSN', defaultValue: ''),
'APP_ENV': const String.fromEnvironment('APP_ENV', defaultValue: 'dev'),
```

3. Add HTTPS release-mode assertion after the map definition:
```dart
// Enforce HTTPS in release mode — never ship plaintext API traffic
assert(() {
  return true; // skip in debug
}());
// Release-only check (assert is disabled in release, so use kReleaseMode):
```

Actually: add a top-level function called from `main.dart` before `runApp`:

In `env.dart` add:
```dart
void assertHttpsInRelease() {
  if (kReleaseMode) {
    final url = environment['DEFAULT_BASE_URL'] as String;
    if (!url.startsWith('https://')) {
      throw StateError(
        'Release build requires HTTPS API URL. '
        'Got: $url. Pass --dart-define=DEFAULT_BASE_URL=https://...',
      );
    }
  }
}
```

Add `import 'package:flutter/foundation.dart';` to env.dart.

**Validation:** `grep 'DEFAULT_BASE_URL' lib/core/env.dart` shows `https://hoomi-backend.kinan.me`.

---

## Task 3 — OPS-01 + PROD-01: Global error handler + Sentry

### 3a. Add sentry_flutter to pubspec.yaml

Add under `dependencies:`:
```yaml
  sentry_flutter: ^8.13.2
```

Run `flutter pub get` after editing.

### 3b. Rewrite lib/main.dart

Replace the entire file:
```dart
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'core/app.dart';
import 'core/env.dart';
import 'core/logging/logs.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      assertHttpsInRelease();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        Sentry.captureException(
          details.exception,
          stackTrace: details.stack,
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        Sentry.captureException(error, stackTrace: stack);
        return true;
      };

      final sentryDsn = environment['SENTRY_DSN'] as String;
      final appEnv = environment['APP_ENV'] as String;

      if (sentryDsn.isNotEmpty) {
        await SentryFlutter.init(
          (options) {
            options.dsn = sentryDsn;
            options.environment = appEnv;
            options.tracesSampleRate = appEnv == 'prod' ? 0.2 : 1.0;
            options.debug = kDebugMode;
          },
          appRunner: () => runApp(const ProviderScope(child: HoomiApp())),
        );
      } else {
        printLog('[App] Sentry DSN not configured — crash reporting disabled');
        runApp(const ProviderScope(child: HoomiApp()));
      }
    },
    (error, stack) {
      printError(error, stack, '[App] Unhandled error in zone');
      Sentry.captureException(error, stackTrace: stack);
    },
  );
}
```

**Key decisions:**
- `runZonedGuarded` wraps the entire async body including `WidgetsFlutterBinding.ensureInitialized()`
- Empty DSN = Sentry no-ops (safe local dev, no crashes)
- `FlutterError.onError` + `PlatformDispatcher.instance.onError` both forward to Sentry
- `SentryFlutter.init` wraps `runApp` (Sentry captures app startup errors too)

**Validation:** `grep -n 'runZonedGuarded\|FlutterError.onError\|PlatformDispatcher' lib/main.dart` shows all three.

---

## Task 4 — SEC-02: Production keystore signing config

### 4a. Create android/key.properties.example

```properties
# Copy this file to android/key.properties and fill in real values.
# NEVER commit key.properties — it is in .gitignore.
storePassword=<your_keystore_password>
keyPassword=<your_key_password>
keyAlias=<your_key_alias>
storeFile=<absolute_path_to_your_keystore.jks>
```

### 4b. Add android/key.properties to .gitignore

Append to `android/.gitignore` (create if missing) or project root `.gitignore`:
```
# Production keystore — NEVER commit
android/key.properties
*.jks
*.keystore
```

### 4c. Update android/app/build.gradle.kts

Replace the current content with the keystore-aware version. **Env vars are primary source (CI); `key.properties` file is local-dev fallback.**

```kotlin
import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

// Signing config: env vars (CI) take precedence; key.properties file is local-dev fallback.
// CI injects: KEY_STORE_PATH, STORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

fun signingProp(envKey: String, fileKey: String): String? =
    System.getenv(envKey) ?: keystoreProperties[fileKey] as String?

val releaseStoreFile   = signingProp("KEY_STORE_PATH",  "storeFile")
val releaseStorePass   = signingProp("STORE_PASSWORD",  "storePassword")
val releaseKeyAlias    = signingProp("KEY_ALIAS",       "keyAlias")
val releaseKeyPass     = signingProp("KEY_PASSWORD",    "keyPassword")
val hasReleaseKeystore = listOf(releaseStoreFile, releaseStorePass, releaseKeyAlias, releaseKeyPass).all { !it.isNullOrBlank() }

android {
    namespace = "com.swovo.hoomi"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.swovo.hoomi"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                storeFile = file(releaseStoreFile!!)
                storePassword = releaseStorePass!!
                keyAlias = releaseKeyAlias!!
                keyPassword = releaseKeyPass!!
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                // Local dev fallback — CI must always supply keystore env vars
                signingConfigs.getByName("debug")
            }
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

flutter {
    source = "../.."
}
```

**Note on minification:** `isMinifyEnabled` kept false — SEC-08 (obfuscation) is Phase 67's scope.

**Validation:** `grep 'System.getenv\|hasReleaseKeystore' android/app/build.gradle.kts` shows env var reading.

---

### 4d. Document keystore CI configuration in android/SIGNING.md

Create `android/SIGNING.md`:

```markdown
# Android Release Signing

## CI Environment Variables

Set these secrets in GitHub Actions (or your CI system) for release builds:

| Variable | Description |
|----------|-------------|
| `KEY_STORE_PATH` | Absolute path to the `.jks` keystore file (upload as CI artifact) |
| `STORE_PASSWORD` | Keystore password |
| `KEY_ALIAS` | Key alias inside the keystore |
| `KEY_PASSWORD` | Key password |

## Local Development

Copy `android/key.properties.example` to `android/key.properties` and fill in values.
`key.properties` is gitignored — never commit it.

## Fallback Behavior

If none of the env vars (and no `key.properties`) are found, Gradle falls back to the
debug signing config. This allows `flutter run --release` to work locally without a keystore.
CI builds without the signing env vars will also fall back — this is intentional for PRs
from forks that cannot access secrets.
```

**Validation:** `ls android/SIGNING.md` exists.

---

## Execution Order

1. Task 2 (env.dart) — foundational, no deps
2. Task 1 (websocket_service.dart) — no deps
3. Task 3a (pubspec.yaml) — add sentry_flutter
4. Task 3b (main.dart) — depends on env.dart changes (assertHttpsInRelease, SENTRY_DSN)
5. Task 4a (key.properties.example) — no deps
6. Task 4b (.gitignore) — no deps
7. Task 4c (build.gradle.kts) — env vars + file fallback
8. Task 4d (android/SIGNING.md) — document CI env vars
9. `flutter pub get` — after pubspec change
10. `flutter analyze` — verify no errors

## Threat Model

| Threat | Mitigation |
|--------|-----------|
| Token in WS query param leaked to logs | Remove query param; use protocols array |
| Debug keystore in release APK | Production keystore config via key.properties |
| Plaintext HTTP in release | Default HTTPS + release assertion |
| Silent production crashes | runZonedGuarded + Sentry |
| Missing Sentry DSN breaks local dev | Empty DSN = no-op (graceful fallback) |
