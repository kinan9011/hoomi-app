# Hoomi App — Comprehensive Audit Report

**Date:** 2026-06-13  
**Auditor:** Senior Flutter Developer + Cybersecurity Review  
**Scope:** 507 Dart source files, 27 feature modules, Android/iOS platform config  
**Branch:** `master`

---

## Executive Summary

The hoomi_app codebase demonstrates solid architectural foundations and good security instincts in several areas (secure token storage, 2FA, auth error mapping, debug-only logging). However, the app is **not production-ready** and has multiple release-blocking issues.

**Overall Readiness Score: 4.5 / 10 — Development-phase quality.**

| Domain | CRITICAL | HIGH | MEDIUM | LOW |
|--------|----------|------|--------|-----|
| Security | 2 | 6 | 7 | 5 |
| Architecture | 0 | 2 | 2 | 1 |
| Performance | 0 | 1 | 1 | 2 |
| Bugs & Reliability | 0 | 2 | 2 | 1 |
| Code Quality | 0 | 0 | 2 | 4 |
| Testing | 0 | 1 | 2 | 0 |
| Accessibility | 0 | 0 | 2 | 2 |
| Missing Features | 1 | 4 | 3 | 1 |
| Production Readiness | 0 | 2 | 2 | 0 |
| **TOTAL** | **3** | **18** | **23** | **16** |

### Release Blockers (must fix before shipping)
1. **SEC-01** — Auth token exposed in WebSocket query parameter (server log leakage)
2. **SEC-02** — Android release build signed with debug keys (Play Store ineligible)
3. **SEC-04** — Default API URL uses plaintext HTTP to a private LAN IP
4. **SEC-08** — No code obfuscation; APK trivially reversible
5. **PROD-01** — Zero crash reporting; production errors are invisible
6. **OPS-01** — No global Flutter error handler; unhandled exceptions crash silently

---

## Table of Contents

1. [Security](#1-security)
2. [Architecture](#2-architecture)
3. [Performance](#3-performance)
4. [Bugs & Reliability](#4-bugs--reliability)
5. [Code Quality](#5-code-quality)
6. [Testing](#6-testing)
7. [Accessibility](#7-accessibility)
8. [Missing Production Features](#8-missing-production-features)
9. [Production Readiness](#9-production-readiness)
10. [Prioritized Action Plan](#10-prioritized-action-plan)
11. [Summary Matrix](#11-summary-matrix)
12. [Appendix: Positive Security Controls](#12-appendix-positive-security-controls)

---

## 1. Security

### 1.1 Critical

#### SEC-01: Token Exposed in WebSocket Query Parameter
| Field | Value |
|-------|-------|
| **Severity** | CRITICAL |
| **File** | `lib/core/websocket/websocket_service.dart:79,82` |
| **Impact** | Token leaked into server access logs, proxy logs, CDN logs, even over TLS |

The auth token is appended as `?access_token=<token>` when building the WebSocket URI. The full URI (including the token) is then logged on line 82 via `printLog`. Even though `printLog` is debug-only, the URI itself is sent to the server on every connection and appears in server-side access logs in cleartext.

**Remediation:**
Pass the token via the WebSocket sub-protocol array (`protocols` parameter) or send an authentication frame as the first message after the connection is established. The class docstring already mentions sub-protocol auth but the implementation ignores it. Also sanitize the log line: log `wsUri.replace(queryParameters: {})` instead of the full URI.

---

#### SEC-02: Release Build Signed with Debug Keys
| Field | Value |
|-------|-------|
| **Severity** | CRITICAL |
| **File** | `android/app/build.gradle.kts:37` |
| **Impact** | Cannot publish to Google Play; debug keystore is publicly known |

`signingConfig = signingConfigs.getByName("debug")` in the release block. The debug keystore (stored in `~/.android/debug.keystore`) is identical across developer machines and provides zero integrity guarantee. This is a comment-acknowledged TODO (line 35).

**Remediation:**
1. Generate a production keystore: `keytool -genkey -v -keystore hoomi-release.jks ...`
2. Store credentials in `android/key.properties` (excluded from git via `.gitignore`)
3. Load in `build.gradle.kts`:
```kotlin
val keyProps = Properties().apply { load(rootProject.file("key.properties").inputStream()) }
signingConfigs.create("release") {
    keyAlias = keyProps["keyAlias"] as String
    keyPassword = keyProps["keyPassword"] as String
    storeFile = file(keyProps["storeFile"] as String)
    storePassword = keyProps["storePassword"] as String
}
```

---

### 1.2 High

#### SEC-03: No Token Refresh Mechanism
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/features/auth/auth_controller.dart`, `lib/core/api/interceptors/auth_interceptor.dart` |
| **Impact** | 30-day session silently expires; user loses work without refresh opportunity |

No refresh token is stored, no Dio interceptor retries after 401 with a refreshed token. When access token expires, `ApiErrorMapper` throws `SessionExpiredException` and the user is logged out with no recovery path.

**Remediation:** Implement a Dio `QueuedInterceptorsWrapper` that on 401: (1) calls a `POST /auth/refresh` endpoint with a stored refresh token, (2) retries the original request with the new access token, (3) logs out only if refresh itself returns 401.

---

#### SEC-04: Default API URL Uses Plaintext HTTP to Private IP
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/core/env.dart:10` |
| **Impact** | Auth tokens and all API traffic sent in cleartext if production build ships without `--dart-define` override |

`defaultValue: 'http://192.168.8.221:7745'` — a private LAN IP over HTTP. Any production build that does not override `DEFAULT_BASE_URL` will fail to connect AND would send credentials in cleartext if it somehow reached a server.

**Remediation:** Change default to `'https://hoomi-backend.kinan.me'` (or your actual production domain). Add a `kReleaseMode` assertion in the Dio provider that blocks HTTP URLs:
```dart
assert(!kReleaseMode || baseUrl.startsWith('https://'), 'HTTP URLs are forbidden in release builds');
```

---

#### SEC-05: Token Logged as Part of WebSocket URL
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/core/websocket/websocket_service.dart:82` |
| **Impact** | Token visible in debug output; risky if crash reporters capture debug logs |

`printLog('[WebSocket] connecting to $wsUri')` — `wsUri` at this point contains the `access_token` query parameter. Even though `printLog` uses `kDebugMode`, crash reporting SDKs sometimes capture console output in debug builds.

**Remediation:** `printLog('[WebSocket] connecting to ${wsUri.removeFragment().replace(queryParameters: {})}');`

---

#### SEC-06: AndroidOptions Missing `encryptedSharedPreferences`
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/core/auth/secure_storage_provider.dart:7` |
| **Impact** | Token stored with weaker encryption on Android < API 23 fallback path |

`AndroidOptions()` uses default storage which falls back to a less secure implementation. `encryptedSharedPreferences: true` uses the EncryptedSharedPreferences API backed by Android Keystore.

**Remediation:**
```dart
return const FlutterSecureStorage(
  aOptions: AndroidOptions(encryptedSharedPreferences: true),
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
);
```

---

#### SEC-07: No Android Network Security Configuration
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `android/app/src/main/AndroidManifest.xml` |
| **Impact** | No explicit cleartext blocking; no foundation for certificate pinning |

No `android:networkSecurityConfig` attribute and no `network_security_config.xml`. While Android 9+ blocks cleartext by default, explicit config is needed to: enforce it on all API levels, optionally pin certificates, and restrict trusted CAs.

**Remediation:** Create `android/app/src/main/res/xml/network_security_config.xml`:
```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <base-config cleartextTrafficPermitted="false">
        <trust-anchors>
            <certificates src="system" />
        </trust-anchors>
    </base-config>
    <debug-overrides>
        <trust-anchors>
            <certificates src="user" />
        </trust-anchors>
    </debug-overrides>
</network-security-config>
```
Add `android:networkSecurityConfig="@xml/network_security_config"` to `<application>` in the manifest.

---

#### SEC-08: No Code Obfuscation / R8 Minification
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `android/app/build.gradle.kts` |
| **Impact** | Release APK ships with unobfuscated code; trivially reversible to read API endpoints, logic, credentials |

Release build type has no `isMinifyEnabled = true`, no `isShrinkResources = true`, and no ProGuard rules.

**Remediation:**
```kotlin
release {
    isMinifyEnabled = true
    isShrinkResources = true
    proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
    // Flutter also requires split-debug-info for obfuscation:
    // flutter build apk --obfuscate --split-debug-info=build/debug-info
}
```

---

### 1.3 Medium

#### SEC-09: Authorization Header Sent Without Bearer Prefix
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `lib/core/api/interceptors/auth_interceptor.dart:24` |
| **Impact** | Deviates from RFC 6750; may fail with API gateways or WAFs expecting standard Bearer format |

`options.headers['Authorization'] = storedToken` — raw token with no `Bearer ` prefix.

**Remediation:** `options.headers['Authorization'] = 'Bearer $storedToken';` (verify with backend first).

---

#### SEC-10: No Certificate Pinning
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `lib/core/api/dio_provider.dart` |
| **Impact** | MITM attack possible if attacker has a device-trusted rogue CA installed |

No `badCertificateCallback`, no `SecurityContext`, no pinning library.

**Remediation:** Use `dio_certificate_pinning` or configure a `SecurityContext` with the server's leaf/intermediate certificate SHA-256 fingerprint. Consider a backup pin to avoid lockout during cert rotation.

---

#### SEC-11: Android Backup Not Disabled
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `android/app/src/main/AndroidManifest.xml` |
| **Impact** | Android auto-backup may back up SharedPreferences (custom server URL, recent searches) to Google Drive |

No `android:allowBackup="false"` or `android:fullBackupContent` defined.

**Remediation:** Add `android:allowBackup="false"` to the `<application>` tag, or define a `backup_rules.xml` that excludes `shared_prefs/` and `databases/`.

---

#### SEC-12: Deep Link Intent Filter Overly Broad
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `android/app/src/main/AndroidManifest.xml:31-36` |
| **Impact** | Any app can craft a `hoomi://` URI and this app will appear as a handler for it |

`<data android:scheme="hoomi"/>` with no host restriction. The in-app handler validates host/path (good), but Android presents this app as a candidate for all `hoomi://` URIs, enabling phishing-style intent fishing.

**Remediation:** Add `android:host="subscription"` to the intent filter's `<data>` element to narrow scope.

---

#### SEC-13: Weak Password Validation (Client-Side)
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `lib/features/auth/ui/register_screen.dart:174-175`, `lib/features/settings/ui/change_password_screen.dart:128-130` |
| **Impact** | Users can set single-character passwords with no UX feedback |

Password validator only checks for emptiness.

**Remediation:**
```dart
validator: (value) {
  if (value == null || value.isEmpty) return l10n.passwordRequired;
  if (value.length < 8) return l10n.passwordTooShort;
  return null;
},
```

---

#### SEC-14: Weak Email Validation
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `lib/features/auth/ui/login_screen.dart:257` |
| **Impact** | Strings like `@` or `a@` pass validation |

`!trimmed.contains('@')` is the entire email check.

**Remediation:** Use `RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmed)` at minimum.

---

#### SEC-15: File Upload Has No Client-Side Validation
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **File** | `lib/features/items/data/items_repository.dart:133-154,194-206` |
| **Impact** | Users can attempt to upload arbitrarily large files or unexpected types |

Attachments and CSV imports are sent directly without checking file size or MIME type.

**Remediation:** Before `FormData` construction: check file size (e.g., max 25MB for attachments, 5MB for CSV), validate extension (`.csv` for imports, image types for photos).

---

### 1.4 Low

#### SEC-16: No Session Timeout / Inactivity Lock
| Severity | LOW | File | `lib/features/auth/auth_controller.dart` |
|----------|-----|------|------------------------------------------|

No timer-based session expiry. A 30-day token + no app lock = unlimited silent access to a device left unattended.

**Remediation:** Add a configurable inactivity timeout (e.g., 15 minutes in background) that requires re-authentication.

---

#### SEC-17: No Biometric / App Lock
| Severity | LOW | File | (missing feature) |
|----------|-----|------|-------------------|

No `local_auth` integration. Sensitive screens (API keys, admin panel) are accessible to anyone who unlocks the device.

**Remediation:** Integrate `local_auth` for app-open biometric prompt, especially for admin/API key screens.

---

#### SEC-18: Local Database Unencrypted (If Used)
| Severity | LOW | File | `pubspec.yaml:28` |
|----------|-----|------|-------------------|

Drift/SQLite is declared as a dependency but not currently used. If inventory data is persisted locally in the future, it will be unencrypted on rooted devices.

**Remediation:** Use `sqlcipher_flutter_libs` instead of `sqlite3_flutter_libs` when implementing local DB; derive key from FlutterSecureStorage.

---

#### SEC-19: No Client-Side Login Rate Limiting
| Severity | LOW | File | `lib/features/auth/auth_controller.dart` |
|----------|-----|------|------------------------------------------|

No lockout, no delay, no CAPTCHA after repeated failed login attempts.

**Remediation:** Track failure count locally; disable login button for exponentially increasing delays after 3, 5, 10 failures.

---

#### SEC-20: Deep Link Handler Does Not Validate URI Parameters
| Severity | LOW | File | `lib/core/app.dart:61-85` |
|----------|-----|------|--------------------------|

The `hoomi://subscription/confirm` handler reads `uri.queryParameters['subscriptionId']` without validating format or length before passing to the controller.

**Remediation:** Validate that `subscriptionId` matches expected UUID format before processing.

---

## 2. Architecture

#### ARCH-01: Core Layer Imports Feature Layer
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **Files** | `lib/core/websocket/websocket_provider.dart:3-12`, `lib/core/app.dart:8-10`, `lib/core/api/dio_provider.dart:10`, `lib/core/theme/app_theme.dart:3`, `lib/core/widgets/hoomi_card.dart:7` |
| **Impact** | Core is untestable in isolation; circular coupling risk; feature changes break core |

`websocket_provider.dart` imports 10 concrete feature controllers directly. `core/theme/app_theme.dart` imports `appearance_notifier` from features. This inverts the intended dependency direction (features should depend on core, not vice versa).

**Remediation:** Extract an abstract event bus interface in `lib/core/events/`. WebSocket provider emits typed events; feature controllers subscribe. Core depends on the interface, not on concrete feature implementations.

---

#### ARCH-02: 18 Family Providers Without `autoDispose` (Memory Leak)
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **Files** | `item_detail_controller.dart:113`, `item_form_controller.dart:432`, `location_detail_controller.dart:79`, `recipe_detail_controller.dart:154`, `food_detail_controller.dart:94`, `template_detail_controller.dart:54`, `tag_detail_controller.dart:161`, `printing_spool_detail_controller.dart:62`, `subscription_tracker_detail_controller.dart:67`, `supplies_detail_controller.dart:93`, `maintenance_tab_controller.dart:59`, `lending_tab_controller.dart:57`, `condition_history_tab_controller.dart:46`, `activity_tab_controller.dart:79`, `move_history_tab_controller.dart:59`, `floor_plan_controller.dart:182`, `meal_plan_calendar_controller.dart:74`, `shared_item_viewer_controller.dart:8` |
| **Impact** | Each navigation to a detail screen adds a provider instance that is never freed; memory grows unbounded |

All are per-ID family providers for detail/tab screens. None use `.autoDispose`.

**Remediation:** Add `.autoDispose` modifier to all 18 providers. Example:
```dart
// Before
@riverpod
class ItemDetailController extends _$ItemDetailController { ... }

// After  
@Riverpod(keepAlive: false)  // or use autoDispose annotation
class ItemDetailController extends _$ItemDetailController { ... }
```

---

#### ARCH-03: Dio Provider Not autoDispose
| Severity | MEDIUM | File | `lib/core/api/dio_provider.dart:15` |
|----------|--------|------|-------------------------------------|

Global `Provider<Dio>` is never re-created. If the user changes the server URL, the old Dio instance (with the old base URL) is still used until app restart.

**Remediation:** Either make `dioProvider` watch `serverConfigProvider` and rebuild on URL change, or invalidate it explicitly in the server config notifier.

---

#### ARCH-04: WebSocket Event Routing Hardcoded to Concrete Features
| Severity | MEDIUM | File | `lib/core/websocket/websocket_provider.dart:43-90` |
|----------|--------|------|--------------------------------------------------|

The WebSocket listener manually calls `.update()` on specific controllers per event type. Adding a new feature that needs WebSocket events requires modifying `core/`.

**Remediation:** Event bus pattern (see ARCH-01). Alternatively, use a `ChangeNotifier`-based `WsEventBus` that features subscribe to by event type.

---

#### ARCH-05: `ProviderScope.containerOf` Used in Router Redirects
| Severity | LOW | File | `lib/core/routing/app_router.dart:306,368,418,446,473` |
|----------|-----|------|-------------------------------------------------------|

5 `ProviderScope.containerOf(context)` calls in redirect callbacks. Bypasses normal Riverpod widget tree; subtle state consistency risk.

**Remediation:** Use a `ref`-capturing pattern via `RouterNotifier` (standard GoRouter + Riverpod pattern) to avoid direct container access.

---

## 3. Performance

#### PERF-01: `Image.network()` Without Caching (10+ Locations)
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **Files** | `item_detail_header.dart:25`, `attachment_saved_row.dart:132`, `photo_card_with_star.dart:30`, `shared_item_viewer_screen.dart:154`, `recipe_card.dart:43`, `recipe_scrape_preview.dart:58`, `recipe_step_row.dart:59`, `recipe_gallery_strip.dart:25`, `recipe_detail_screen.dart:194`, `floor_plan_canvas.dart:65` |
| **Impact** | Re-downloads images on every scroll/rebuild; flickering; wasted bandwidth |

`cached_network_image` is already in `pubspec.yaml` and used in `item_card.dart` — but not in 10 other locations.

**Remediation:** Replace all `Image.network(url)` with:
```dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (_, __) => const ShimmerPlaceholder(),
  errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
)
```

---

#### PERF-02: Dashboard Uses Non-Lazy `SliverChildListDelegate`
| Severity | MEDIUM | File | `lib/features/dashboard/ui/dashboard_screen.dart:118` |
|----------|--------|------|------------------------------------------------------|

All dashboard widgets (stats, recent items, pantry, shopping, printing, subscription tracker, maintenance — 15+ widgets) are built eagerly even when off-screen.

**Remediation:** Replace with `SliverChildBuilderDelegate` or individual `SliverToBoxAdapter` widgets in a `CustomScrollView`.

---

#### PERF-03: No Image Thumbnail/Resize Parameters
| Severity | LOW | File | All image URL call sites |
|----------|-----|------|--------------------------|

Full-resolution images are fetched for thumbnails. No `?width=` or `?quality=` query params.

**Remediation:** Confirm backend supports image resize parameters; append them at call sites to serve appropriately sized thumbnails.

---

#### PERF-04: Search Debounce Not Using Shared Constant
| Severity | LOW | File | `items_controller.dart:203` (350ms), `printing_spools_controller.dart:138` (300ms), `admin_users_screen.dart:55` (400ms) |
|----------|-----|------|--------------------------------------------------------------------------------------------------------------------------|

`env.dart` defines `SEARCH_DEBOUNCE_MSEC: 400` but most features use hardcoded millisecond values.

**Remediation:** Use `Env.SEARCH_DEBOUNCE_MSEC` everywhere.

---

## 4. Bugs & Reliability

#### BUG-01: WebSocket State Set to `connected` Before Stream Is Established
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/core/websocket/websocket_service.dart:90` |
| **Impact** | Race condition: UI shows "connected" while WebSocket handshake is still in-flight |

Line 90 sets `connectionState.value = WsConnectionState.connected` before the stream subscription (line 94) is established. If the connection immediately fails, the state is `connected` then `disconnected` with no error state in between.

**Remediation:** Set `connected` only inside the `onData` callback of the first successful message, or after the stream is confirmed to be alive (check `channel.closeCode == null`).

---

#### BUG-02: Static `StreamSubscription` in `PaymentRepository`
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/features/payments/data/payment_repository.dart:27` |
| **Impact** | IAP subscription orphaned on provider re-creation; potential duplicate purchase events |

`static StreamSubscription<List<PurchaseDetails>>? _iapSub` persists across `PaymentRepository` provider re-creations. `initIAP()` early-returns if `_iapSub != null`, so a new repository instance never registers a new listener.

**Remediation:** Move subscription ownership to a singleton service or manage it as an instance field with proper disposal in a `ref.onDispose` callback.

---

#### BUG-03: No Global 401 Interceptor — Auto-Logout Not Guaranteed
| Severity | MEDIUM | File | `lib/core/api/interceptors/error_interceptor.dart`, `lib/features/auth/auth_controller.dart` |
|----------|--------|------|----------------------------------------------------------------------------------------------|

`SessionExpiredException` is mapped correctly in `ApiErrorMapper` but each controller individually handles or ignores it. Several controllers have no 401 handler at all.

**Remediation:** Add a `DioException` interceptor that catches 401 responses globally and calls `ref.read(authControllerProvider.notifier).logout()` before re-throwing.

---

#### BUG-04: Forced Unwraps on Nullable State in Item Detail
| Severity | MEDIUM | File | `lib/features/items/data/item_detail_controller.dart:251,257,277,288,290,295`, `lib/features/reports/ui/controllers/label_sheet_controller.dart:128,132`, `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart:22,26` |
|----------|--------|------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|

Multiple `state.detail!` forced unwraps after a null check, `repaintKey.currentContext!` (can be null if widget unmounts), and `byteData!` from `toByteData()` which can legitimately return null.

**Remediation:** Use `?.` and explicit null guards. For `toByteData()`: `final bytes = byteData?.buffer.asUint8List(); if (bytes == null) return;`.

---

#### BUG-05: `_scheduleUserFetchRetry` Uses Fixed Delay, No Backoff
| Severity | LOW | File | `lib/features/auth/auth_controller.dart:247` |
|----------|-----|------|----------------------------------------------|

Single 10-second retry with no exponential backoff. If the backend is down, this creates a steady polling loop.

**Remediation:** Implement exponential backoff: 5s → 10s → 20s → 40s → max 120s.

---

## 5. Code Quality

#### CQ-01: 50+ Hardcoded UI Strings Not in L10n
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **Files** | `dashboard_screen.dart:102,132,152,166`, `admin_instance_settings_screen.dart:127-292` (15+ strings), `admin_shell.dart:119,222`, `notification_log_screen.dart:35,62,69,96`, `item_detail_screen.dart:184,189`, `settings/shares_screen.dart:186,213`, and others |
| **Impact** | Arabic (and future) localization broken for these strings |

**Remediation:** Add corresponding keys to `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`; replace `Text('...')` with `Text(l10n.keyName)`.

---

#### CQ-02: Magic Numbers in Theme/Typography
| Severity | MEDIUM | File | `dashboard_screen.dart:104-105`, multiple others |
|----------|--------|------|--------------------------------------------------|

`fontSize: 28`, `fontWeight: FontWeight.w800`, pixel values scattered across feature files instead of using `HoomiColors` or `ThemeData` text styles.

**Remediation:** Define named text styles in `HoomiColors` or `AppTheme.textTheme`; reference by name.

---

#### CQ-03: Unused Dependencies in `pubspec.yaml`
| Severity | LOW | File | `pubspec.yaml` |
|----------|-----|------|----------------|

- `drift: ^2.22.1` + `sqlite3_flutter_libs` — in pubspec but **no `.drift` files** exist and no Drift imports in `lib/`. Adds ~2MB to APK.
- `shimmer: ^3.0.0` — no `Shimmer` widget imports found in `lib/`.
- `connectivity_plus: ^6.1.4` — declared but **zero imports** in `lib/` (see OPS-03).

**Remediation:** Remove all three from `pubspec.yaml` until actually used.

---

#### CQ-04: `env.dart` Uses Stringly-Typed Dynamic Map
| Severity | LOW | File | `lib/core/env.dart` |
|----------|-----|------|---------------------|

`Map<String, dynamic>` with string key access requires `as int`/`as String` casts; no IDE autocomplete; typos are runtime errors.

**Remediation:** Convert to a typed class:
```dart
class Env {
  static String get baseUrl => const String.fromEnvironment('DEFAULT_BASE_URL', defaultValue: 'https://hoomi-backend.kinan.me');
  static int get searchDebounceMsec => 400;
  // ...
}
```

---

#### CQ-05: Blank `/tags` Route (Phase Stub Left in Production Code)
| Severity | LOW | File | `lib/core/routing/app_router.dart:658` |
|----------|-----|------|----------------------------------------|

`/tags` route returns `const SizedBox.shrink()` with a comment "tags list is out of scope for Phase 35". Navigating to `/tags` shows a blank screen.

**Remediation:** Either implement the tags list screen or redirect `/tags` to an appropriate screen and remove the stub.

---

#### CQ-06: Empty Catch Blocks in Printing Feature
| Severity | LOW | File | `printing_spool_card.dart:41`, `printing_spool_detail_screen.dart:315`, `printing_spools_widget.dart:103`, `printing_filament_card.dart:38` |
|----------|-----|------|---------------------------------------------------------------------------------------------------------------------------------------------|

`} catch (_) {}` silently swallows color parsing errors.

**Remediation:** At minimum: `} catch (e) { printLog('Color parse error: $e'); }`.

---

## 6. Testing

#### TEST-01: 7 Features with Zero Test Coverage
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **Features** | `food`, `onboarding`, `recipes`, `shared`, `shopping`, `subscription_tracker`, `supplies` |
| **Impact** | ~40% of codebase (all v4.0 Pantry + v5.0 Extended modules) has no test protection |

These are production features with CRUD operations, pagination, complex state, and API calls.

**Remediation:** Add controller unit tests + repository mock tests for each. Minimum test per feature: happy path load, error state, and one mutation operation. Use existing `test/items/` as the template.

---

#### TEST-02: No CI/CD Pipeline
| Severity | MEDIUM | File | (missing) |
|----------|--------|------|-----------|

No `.github/workflows/`, no `Fastfile`, no `Makefile`. The 112 existing test files are never automatically run.

**Remediation:** Add GitHub Actions workflow:
```yaml
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
```

---

#### TEST-03: No Integration or E2E Tests
| Severity | MEDIUM | File | (missing `integration_test/`) |
|----------|--------|------|-------------------------------|

All 112 test files are unit/widget tests. No full-app integration tests (login → navigate → perform action) exist.

**Remediation:** Add `integration_test/` directory with at minimum: auth flow test, items CRUD test, and admin panel access test using `flutter_test`'s `IntegrationTestWidgetsFlutterBinding`.

---

## 7. Accessibility

#### A11Y-01: Minimal Semantics Coverage (6 of 507 Files)
| Field | Value |
|-------|-------|
| **Severity** | MEDIUM |
| **Files** | `Semantics` only in: `loading_view.dart`, `attachment_saved_row.dart`, `attachment_queued_row.dart`, `item_card.dart`, `item_form_fields.dart`, `photo_card_with_star.dart`, `printing_spend_chart.dart` |
| **Impact** | App is effectively unusable with TalkBack/VoiceOver for most screens |

The food, shopping, recipes, supplies, subscription tracker, analytics, notifications, and admin modules have no `Semantics` widgets on any interactive element.

**Remediation:** Audit all custom `GestureDetector`, `InkWell`, and `IconButton` widgets; add `Tooltip` or `Semantics(label: ...)` to all. Run TalkBack/VoiceOver on each major screen.

---

#### A11Y-02: No Text Scaling Support
| Severity | MEDIUM | File | All screens with hardcoded `fontSize` |
|----------|--------|------|---------------------------------------|

No `MediaQuery.textScaleFactorOf(context)` usage and no `TextScaler` consideration. Users with large system font sizes will see overflowing or clipped text.

**Remediation:** Avoid hardcoded font sizes; use `Theme.of(context).textTheme` text styles which respect system font scaling.

---

#### A11Y-03: Chart Widgets Lack Semantic Descriptions
| Severity | LOW | File | `lib/features/analytics/`, `lib/features/subscription_tracker/`, `lib/features/shopping/` |
|----------|-----|------|-------------------------------------------------------------------------------------------|

`fl_chart` charts render as unlabeled graphics to screen readers.

**Remediation:** Wrap each chart in `Semantics(label: 'Chart description: ...', child: ...)` with a meaningful text summary of the data.

---

#### A11Y-04: Scanner Feature Has No Accessibility Fallback
| Severity | LOW | File | `lib/features/scanner/` |
|----------|-----|------|-------------------------|

Barcode scanning feature has no manual entry fallback for users who cannot use the camera.

**Remediation:** Ensure manual barcode/ISBN entry is always available alongside the scanner.

---

## 8. Missing Production Features

#### PROD-01: No Crash Reporting
| Field | Value |
|-------|-------|
| **Severity** | CRITICAL (for launch) |
| **File** | `lib/core/env.dart:45` (`ENABLE_CRASH_REPORTING: false`) |
| **Impact** | Production crashes are invisible; bugs discovered only by user complaints |

The feature flag exists but no crash SDK (Sentry, Crashlytics, Datadog) is installed.

**Remediation:**
1. Add `sentry_flutter: ^8.x` to `pubspec.yaml`
2. Wrap `runApp` in `SentryFlutter.init(...)`
3. Add `SentryNavigatorObserver` to GoRouter observers
4. Set `ENABLE_CRASH_REPORTING: true` for release

---

#### PROD-02: No Analytics
| Severity | HIGH | File | `lib/core/env.dart:44` (`ENABLE_ANALYTICS: false`) |
|----------|------|------|---------------------------------------------------|

No Firebase Analytics, Mixpanel, Amplitude, or equivalent. User behavior, feature adoption, and funnel data are completely dark.

**Remediation:** Integrate `firebase_analytics` or a privacy-respecting alternative. Wrap behind the existing `ENABLE_ANALYTICS` flag. Track: screen views, key actions (item create, scan, share), subscription events.

---

#### PROD-03: No Push Notifications
| Severity | HIGH | File | (missing) |
|----------|------|------|-----------|

Notification bell UI exists and preferences are stored, but the app only polls the backend for notifications via API. No `firebase_messaging` or `flutter_local_notifications` integration.

**Remediation:**
1. Add `firebase_messaging: ^15.x` and `flutter_local_notifications: ^18.x`
2. Request notification permissions on first launch
3. Handle foreground/background/terminated message cases
4. Register FCM token with backend on login

---

#### PROD-04: No CI/CD Pipeline
| Severity | HIGH | File | (missing) |
|----------|------|------|-----------|

No automated build, test, or distribution pipeline. See TEST-02.

---

#### PROD-05: No Environment Configuration System
| Severity | HIGH | File | `lib/core/env.dart`, `android/app/build.gradle.kts` |
|----------|------|------|-----------------------------------------------------|

Single `env.dart` with one `--dart-define` override. No dev/staging/prod separation, no `.env` files, no build flavors/schemes.

**Remediation:** Create Android product flavors (`dev`, `staging`, `prod`) with corresponding `--dart-define` preset scripts:
```bash
# scripts/run-dev.sh
flutter run --dart-define=DEFAULT_BASE_URL=https://dev.api.hoomi.app --dart-define=FLAVOR=dev
```

---

#### PROD-06: No Force Update / Minimum Version Check
| Severity | MEDIUM | File | `lib/core/env.dart` (`APP_VERSION: '1.0.0'` hardcoded, not from `package_info_plus`) |
|----------|--------|------|--------------------------------------------------------------------------------------|

`APP_VERSION` is a hardcoded string, not read from `pubspec.yaml`. No `package_info_plus` dependency. No mechanism to force outdated clients to update.

**Remediation:**
1. Add `package_info_plus` to `pubspec.yaml`
2. Read version from `PackageInfo.fromPlatform()`
3. Add a `/api/v1/app/min-version` endpoint check on startup; redirect to store if below minimum

---

#### PROD-07: No Background Task Scheduling
| Severity | MEDIUM | File | (missing) |
|----------|--------|------|-----------|

No background sync, no scheduled reminder delivery, no background notification polling. `workmanager` or `background_fetch` not present.

**Remediation:** For pantry expiry reminders and subscription due-date alerts: integrate `workmanager` for periodic background checks.

---

#### PROD-08: No Offline / Caching Strategy
| Severity | MEDIUM | File | `pubspec.yaml` (`connectivity_plus` present but unused) |
|----------|--------|------|----------------------------------------------------------|

All data is network-only. `connectivity_plus` is in pubspec but never imported. The app shows no "no internet" state — network errors just appear as generic failure states.

**Remediation:**
1. Use `connectivity_plus` to detect connectivity and show a persistent banner
2. Add `dio_cache_interceptor` for GET request caching with `CachePolicy.forceCache` on connectivity loss
3. Or implement Drift-backed local cache (the dependency is already in pubspec)

---

#### PROD-09: Deep Links Only for Subscription Confirm
| Severity | LOW | File | `android/app/src/main/AndroidManifest.xml`, `lib/core/app.dart:61` |
|----------|-----|------|-------------------------------------------------------------------|

Only `hoomi://subscription/confirm` is handled. No deep links for items, locations, recipes, or shared content.

**Remediation:** Define deep link scheme for major content types: `hoomi://items/{id}`, `hoomi://locations/{id}`, `hoomi://shared/{token}`. Implement Universal Links (iOS) / App Links (Android) for HTTPS-based deep linking.

---

## 9. Production Readiness

#### OPS-01: No Global Flutter Error Handler
| Field | Value |
|-------|-------|
| **Severity** | HIGH |
| **File** | `lib/main.dart:6-9` |
| **Impact** | Unhandled async exceptions and Flutter rendering errors crash silently with no logging |

`main.dart` calls bare `runApp(...)` with no `runZonedGuarded`, no `FlutterError.onError`, no `PlatformDispatcher.instance.onError`.

**Remediation:**
```dart
void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      FlutterError.onError = (details) {
        // Forward to crash reporter
        Sentry.captureException(details.exception, stackTrace: details.stack);
      };
      PlatformDispatcher.instance.onError = (error, stack) {
        Sentry.captureException(error, stackTrace: stack);
        return true;
      };
      runApp(const ProviderScope(child: HoomiApp()));
    },
    (error, stack) => Sentry.captureException(error, stackTrace: stack),
  );
}
```

---

#### OPS-02: No Dio Request Cancellation
| Severity | HIGH | File | `lib/core/api/` — no `CancelToken` usage anywhere |
|----------|------|------|---------------------------------------------------|

Navigating away from a screen does not cancel in-flight API requests. Slow searches trigger multiple concurrent requests that complete after navigation.

**Remediation:** Pass `CancelToken` to all Dio calls; cancel in `dispose()` / `ref.onDispose()` of each controller.

---

#### OPS-03: `connectivity_plus` Declared but Never Used
| Severity | MEDIUM | File | `pubspec.yaml:54` |
|----------|--------|------|-------------------|

The package is installed but has zero imports anywhere in `lib/`. No offline detection, no "no internet" banner.

**Remediation:** Implement connectivity monitoring (see PROD-08) or remove the dependency.

---

#### OPS-04: App Store URLs Are Placeholder
| Severity | MEDIUM | File | `lib/core/env.dart:23` |
|----------|--------|------|------------------------|

`APP_STORE_URL: 'https://apps.apple.com/app/id000000000'` — `id000000000` is a placeholder App Store ID. This will produce a broken link when displayed to users.

**Remediation:** Replace with actual App Store / Play Store URLs before release.

---

## 10. Prioritized Action Plan

### Phase 0 — Immediate / CRITICAL (Week 1)
Release blockers. Ship nothing until these are done.

| # | ID | Task |
|---|-----|------|
| 1 | SEC-01 | Move WebSocket auth token from query param to protocol header or first-message auth |
| 2 | SEC-02 | Configure Android release signing with production keystore |
| 3 | SEC-04 | Change default base URL from `http://192.168.8.221:7745` to `https://hoomi-backend.kinan.me` |
| 4 | OPS-01 | Add `runZonedGuarded` + `FlutterError.onError` + `PlatformDispatcher.onError` in `main.dart` |
| 5 | PROD-01 | Integrate Sentry (or Crashlytics); wire to global error handler |

---

### Phase 1 — Short-Term / HIGH (Weeks 2-3)

| # | ID | Task |
|---|-----|------|
| 6 | SEC-05 | Sanitize WebSocket URI before logging (strip query params) |
| 7 | SEC-06 | Add `encryptedSharedPreferences: true` to `AndroidOptions` |
| 8 | SEC-07 | Create `network_security_config.xml`; add to Android manifest |
| 9 | SEC-08 | Enable R8 minification + ProGuard rules in release build |
| 10 | SEC-03 | Implement token refresh interceptor |
| 11 | ARCH-01 | Extract WebSocket event bus interface; decouple `websocket_provider.dart` from feature controllers |
| 12 | ARCH-02 | Add `.autoDispose` to all 18 family providers |
| 13 | PERF-01 | Replace all 10 `Image.network()` calls with `CachedNetworkImage` |
| 14 | BUG-01 | Fix WebSocket `connected` state race condition |
| 15 | BUG-02 | Fix static `StreamSubscription` lifecycle in `PaymentRepository` |
| 16 | BUG-03 | Add global 401 Dio interceptor with auto-logout |
| 17 | TEST-01 | Add controller + repository tests for food, shopping, recipes, supplies, subscription_tracker |
| 18 | TEST-02 | Set up GitHub Actions CI (analyze + test on every push/PR) |
| 19 | OPS-02 | Add `CancelToken` to all Dio calls; cancel in controller dispose |
| 20 | PROD-04 | CI/CD pipeline for release builds (see TEST-02) |
| 21 | PROD-05 | Create dev/staging/prod flavor setup with per-environment `--dart-define` presets |

---

### Phase 2 — Medium-Term (Weeks 4-6)

| # | ID | Task |
|---|-----|------|
| 22 | SEC-09 | Add `Bearer ` prefix to Authorization header (confirm with backend) |
| 23 | SEC-10 | Implement certificate pinning for production API |
| 24 | SEC-11 | Add `android:allowBackup="false"` to manifest |
| 25 | SEC-12 | Narrow deep link intent filter host to `subscription` |
| 26 | SEC-13 | Add password length/complexity validation |
| 27 | SEC-14 | Improve email validation regex |
| 28 | SEC-15 | Add file size/type validation to attachment and CSV upload |
| 29 | BUG-04 | Fix all forced unwraps on nullable state |
| 30 | CQ-01 | Move all 50+ hardcoded UI strings to `app_en.arb` + `app_ar.arb` |
| 31 | CQ-02 | Extract magic numbers to `HoomiColors`/`AppTheme` text styles |
| 32 | CQ-03 | Remove unused deps: `drift`, `shimmer`, `connectivity_plus` (if PROD-08 not yet started) |
| 33 | PERF-02 | Convert dashboard `SliverChildListDelegate` to lazy builder |
| 34 | ARCH-03 | Make Dio provider rebuild on server URL change |
| 35 | TEST-03 | Add integration tests for auth flow and items CRUD |
| 36 | A11Y-01 | Semantics pass on food, shopping, recipes, supplies, subscription tracker screens |
| 37 | A11Y-02 | Replace hardcoded `fontSize` with `TextTheme` styles |
| 38 | PROD-02 | Integrate analytics SDK; track screen views and key actions |
| 39 | PROD-03 | Integrate `firebase_messaging` + `flutter_local_notifications` |
| 40 | PROD-06 | Add `package_info_plus`; implement force-update check |
| 41 | PROD-08 | Implement offline detection banner + basic HTTP response caching |
| 42 | OPS-03 | Use `connectivity_plus` for offline banner or remove it |
| 43 | OPS-04 | Replace placeholder App Store URLs |

---

### Phase 3 — Long-Term (Weeks 7+)

| # | ID | Task |
|---|-----|------|
| 44 | SEC-16 | Implement session inactivity timeout |
| 45 | SEC-17 | Add biometric app lock via `local_auth` |
| 46 | SEC-18 | Plan SQLite encryption if local cache is implemented |
| 47 | SEC-19 | Add client-side login rate limiting |
| 48 | CQ-04 | Convert `env.dart` to typed `Env` class |
| 49 | CQ-05 | Fix blank `/tags` route (implement or redirect) |
| 50 | A11Y-03 | Add semantic descriptions to all charts |
| 51 | A11Y-04 | Add manual barcode entry fallback in scanner feature |
| 52 | PROD-07 | Integrate `workmanager` for background pantry/subscription alerts |
| 53 | PROD-09 | Expand deep links to items, locations, recipes, shared content |
| 54 | TEST-03 | Expand integration test coverage to all major user journeys |
| 55 | ARCH-04 | Refactor WebSocket event bus to full abstract interface |
| 56 | ARCH-05 | Replace `ProviderScope.containerOf` with `RouterNotifier` pattern |

---

## 11. Summary Matrix

| ID | Severity | Section | Title | File | Phase |
|----|----------|---------|-------|------|-------|
| SEC-01 | CRITICAL | Security | Token in WebSocket query param | `websocket_service.dart:79` | 0 |
| SEC-02 | CRITICAL | Security | Release signed with debug keys | `build.gradle.kts:37` | 0 |
| PROD-01 | CRITICAL | Missing Features | No crash reporting | `env.dart:45` | 0 |
| SEC-03 | HIGH | Security | No token refresh mechanism | `auth_controller.dart` | 1 |
| SEC-04 | HIGH | Security | Default URL uses HTTP/LAN IP | `env.dart:10` | 0 |
| SEC-05 | HIGH | Security | Token logged in WS URL | `websocket_service.dart:82` | 1 |
| SEC-06 | HIGH | Security | AndroidOptions missing encrypted flag | `secure_storage_provider.dart:7` | 1 |
| SEC-07 | HIGH | Security | No Android network security config | `AndroidManifest.xml` | 1 |
| SEC-08 | HIGH | Security | No code obfuscation | `build.gradle.kts` | 1 |
| ARCH-01 | HIGH | Architecture | Core imports feature layer | `websocket_provider.dart:3-12` | 1 |
| ARCH-02 | HIGH | Architecture | 18 family providers without autoDispose | Multiple controllers | 1 |
| PERF-01 | HIGH | Performance | `Image.network` without caching (10 files) | Multiple | 1 |
| BUG-01 | HIGH | Bugs | WebSocket connected state race | `websocket_service.dart:90` | 1 |
| BUG-02 | HIGH | Bugs | Static IAP stream subscription | `payment_repository.dart:27` | 1 |
| BUG-03 | HIGH | Bugs | No global 401 auto-logout | `error_interceptor.dart` | 1 |
| BUG-04 | HIGH | Bugs | Forced unwraps on nullable state | `item_detail_controller.dart:251+` | 2 |
| TEST-01 | HIGH | Testing | 7 features with zero tests | food/shopping/recipes/etc. | 1 |
| PROD-02 | HIGH | Missing Features | No analytics | `env.dart:44` | 2 |
| PROD-03 | HIGH | Missing Features | No push notifications | (missing) | 2 |
| PROD-04 | HIGH | Missing Features | No CI/CD | (missing) | 1 |
| PROD-05 | HIGH | Missing Features | No env config system | `env.dart` | 1 |
| OPS-01 | HIGH | Production | No global error handler | `main.dart` | 0 |
| OPS-02 | HIGH | Production | No request cancellation | `dio_provider.dart` | 1 |
| SEC-09 | MEDIUM | Security | No Bearer prefix | `auth_interceptor.dart:24` | 2 |
| SEC-10 | MEDIUM | Security | No certificate pinning | `dio_provider.dart` | 2 |
| SEC-11 | MEDIUM | Security | Android backup not disabled | `AndroidManifest.xml` | 2 |
| SEC-12 | MEDIUM | Security | Deep link filter too broad | `AndroidManifest.xml:31` | 2 |
| SEC-13 | MEDIUM | Security | Weak password validation | `register_screen.dart:174` | 2 |
| SEC-14 | MEDIUM | Security | Weak email validation | `login_screen.dart:257` | 2 |
| SEC-15 | MEDIUM | Security | No upload size/type validation | `items_repository.dart:133` | 2 |
| ARCH-03 | MEDIUM | Architecture | Dio not rebuilt on URL change | `dio_provider.dart:15` | 2 |
| ARCH-04 | MEDIUM | Architecture | WS event routing hardcoded | `websocket_provider.dart:43` | 3 |
| PERF-02 | MEDIUM | Performance | Non-lazy dashboard list | `dashboard_screen.dart:118` | 2 |
| BUG-05 | MEDIUM | Bugs | Fixed delay retry, no backoff | `auth_controller.dart:247` | 2 |
| CQ-01 | MEDIUM | Code Quality | 50+ hardcoded UI strings | Multiple | 2 |
| CQ-02 | MEDIUM | Code Quality | Magic numbers in typography | Multiple | 2 |
| TEST-02 | MEDIUM | Testing | No CI/CD pipeline | (missing) | 1 |
| TEST-03 | MEDIUM | Testing | No integration/E2E tests | (missing) | 2 |
| A11Y-01 | MEDIUM | Accessibility | Minimal Semantics coverage | Multiple | 2 |
| A11Y-02 | MEDIUM | Accessibility | No text scaling support | Multiple | 2 |
| PROD-06 | MEDIUM | Missing Features | No force update check | `env.dart` | 2 |
| PROD-07 | MEDIUM | Missing Features | No background tasks | (missing) | 3 |
| PROD-08 | MEDIUM | Missing Features | No offline/cache strategy | (missing) | 2 |
| OPS-03 | MEDIUM | Production | `connectivity_plus` unused | `pubspec.yaml:54` | 2 |
| OPS-04 | MEDIUM | Production | Placeholder App Store URLs | `env.dart:23` | 2 |
| SEC-16 | LOW | Security | No session timeout | `auth_controller.dart` | 3 |
| SEC-17 | LOW | Security | No biometric lock | (missing) | 3 |
| SEC-18 | LOW | Security | DB unencrypted (if used) | `pubspec.yaml:28` | 3 |
| SEC-19 | LOW | Security | No client login rate limiting | `auth_controller.dart` | 3 |
| SEC-20 | LOW | Security | Deep link params not validated | `app.dart:61` | 2 |
| ARCH-05 | LOW | Architecture | `ProviderScope.containerOf` in router | `app_router.dart:306+` | 3 |
| PERF-03 | LOW | Performance | No image resize/thumbnail params | Multiple | 2 |
| PERF-04 | LOW | Performance | Search debounce ignores env constant | Multiple | 2 |
| BUG-05 | LOW | Bugs | Fixed delay retry | `auth_controller.dart:247` | 2 |
| CQ-03 | LOW | Code Quality | Unused deps (drift/shimmer/connectivity) | `pubspec.yaml` | 2 |
| CQ-04 | LOW | Code Quality | Stringly-typed env map | `env.dart` | 3 |
| CQ-05 | LOW | Code Quality | Blank `/tags` route | `app_router.dart:658` | 3 |
| CQ-06 | LOW | Code Quality | Empty catch blocks in printing | Multiple | 2 |
| A11Y-03 | LOW | Accessibility | Charts lack semantic descriptions | `analytics/`, `subscription_tracker/` | 3 |
| A11Y-04 | LOW | Accessibility | Scanner has no manual fallback | `features/scanner/` | 3 |
| PROD-09 | LOW | Missing Features | Deep links only for subscription | `AndroidManifest.xml` | 3 |

---

## 12. Appendix: Positive Security Controls

These are done well and should be preserved:

| ID | Control | File |
|----|---------|------|
| SEC-P01 | Auth token stored in `FlutterSecureStorage` (Keychain/Keystore) | `secure_storage_provider.dart` |
| SEC-P02 | Full session cleanup on logout (`_clearSession` clears memory + storage) | `auth_controller.dart` |
| SEC-P03 | TOTP-based 2FA with recovery codes | `lib/features/auth/ui/two_factor_*` |
| SEC-P04 | `SessionExpiredException` correctly mapped from 401 | `api_error_mapper.dart:66` |
| SEC-P05 | WebSocket malformed message caught gracefully | `websocket_service.dart:112-114` |
| SEC-P06 | WebSocket reconnect uses exponential backoff (capped at 30s) | `websocket_service.dart` |
| SEC-P07 | All `printLog`/`printError` guarded by `kDebugMode` | `lib/core/logs.dart:24,71` |
| SEC-P08 | `_sanitizeRestoreTarget()` validates redirect target against allowed paths | `app_router.dart:974` |
| SEC-P09 | Blocked/suspended user detection in auth flow | `auth_controller.dart` |
