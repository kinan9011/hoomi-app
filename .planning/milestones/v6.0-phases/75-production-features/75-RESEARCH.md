# Phase 75: Production Features - Research

**Researched:** 2026-06-14
**Domain:** Flutter production SDK integration — Firebase Analytics, FCM push notifications, offline detection, force-update gate, Dio CancelToken sweep, env parameterization
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Analytics (PROD-02)**
- D-01: `firebase_analytics` wrapped behind `AnalyticsService` abstraction at `lib/core/analytics/analytics_service.dart`
- D-02: Guard init with `Env.enableAnalytics`; add `String.fromEnvironment('ENABLE_ANALYTICS', defaultValue: 'false')`
- D-03: Track screen views (NavigatorObserver / GoRouter listener), login, item_create, scan
- D-04: Must compile and run without `google-services.json` / `GoogleService-Info.plist` when `ENABLE_ANALYTICS=false`

**Push Notifications (PROD-03)**
- D-05: `firebase_messaging` + `flutter_local_notifications`; full three-state handling
- D-06: `NotificationService` at `lib/core/notifications/notification_service.dart`; init in `main.dart`
- D-07: FCM token registered after login via `AuthController` → POST `/api/v1/devices/register`
- D-08: Permission request on first launch only; `shared_preferences` for flag
- D-09: Must compile without Firebase config files when feature ungated

**Offline Detection + GET Caching (PROD-08 / OPS-03)**
- D-10: Re-add `connectivity_plus` to pubspec
- D-11: Add `dio_cache_interceptor` for GET caching
- D-12: `ConnectivityService` at `lib/core/network/connectivity_service.dart`; exposes `Stream<bool> isOnline`
- D-13: `NetworkBanner` wraps root scaffold in `lib/app.dart`; banner below AppBar

**Force-Update Gate (PROD-06)**
- D-14: `package_info_plus`; replace static `Env.appVersion` with runtime `PackageInfo.fromPlatform().version`
- D-15: On startup call `GET /api/v1/app/min-version`; compare semver; block if current < min
- D-16: `ForceUpdateDialog` non-dismissable; shows App Store + Play Store buttons
- D-17: Wrap version check in try/catch — network failure must NOT block launch

**Cancel Token Sweep (OPS-02)**
- D-18: Every controller that makes HTTP calls gets `_cancelToken = CancelToken()` cancelled in `ref.onDispose()`
- D-19: All Dio calls pass `cancelToken: _cancelToken`; token threaded through to repository method signatures
- D-20: Scope: HTTP-making controllers only; pure-state holders excluded

**App Store URL Parameterization (OPS-04)**
- D-21: `Env.appStoreUrlIos` → `String.fromEnvironment('APP_STORE_ID_IOS', defaultValue: 'id000000000')` embedded in URL
- D-22: Android Play Store URL unchanged

### Claude's Discretion
- Firebase package versions: latest stable at time of implementation
- `dio_cache_interceptor` cache store: `MemCacheStore` (in-memory only)
- Notification Android channel ID: `'hoomi_general'`
- Version comparison: simple semver (split on `.`, compare numeric segments) — no semver package

### Deferred Ideas (OUT OF SCOPE)
- `workmanager` background tasks for pantry expiry / subscription alerts → Phase 77 (PROD-07)
- Deep link expansion for items/locations/shared tokens → Phase 77 (PROD-09)
- Firebase Remote Config for feature flags → out of scope
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| PROD-02 | Analytics SDK (`firebase_analytics`) behind `ENABLE_ANALYTICS` flag; track screen views, login, item create, scan | `firebase_analytics ^12.4.2`; `AnalyticsService` abstraction; GoRouter observer pattern documented below |
| PROD-03 | Push notifications; FCM permission on first launch; token registered with backend; foreground/background/terminated handling | `firebase_messaging ^16.3.0` + `flutter_local_notifications ^22.0.0`; three-state patterns documented below |
| PROD-06 | `package_info_plus`; force-update check against `/api/v1/app/min-version`; blocking dialog if stale | `package_info_plus ^10.1.0`; async init pattern documented |
| PROD-08 | Offline detection with `connectivity_plus` + `dio_cache_interceptor` for GET caching; persistent banner | Both packages verified on pub.dev; `MemCacheStore` + `hitCacheOnNetworkFailure: true` pattern |
| OPS-02 | `CancelToken` added to all Dio calls; cancelled in `ref.onDispose()` | 23 repositories × ~370 methods; token-threading pattern documented |
| OPS-03 | `connectivity_plus` actively used | Satisfied by PROD-08 re-add |
| OPS-04 | Replace `Env.appStoreUrlIos` placeholder with `String.fromEnvironment('APP_STORE_ID_IOS')` | Single-line change in `lib/core/env.dart` |
</phase_requirements>

---

## Summary

Phase 75 integrates five production-grade SDK / operational capabilities into the existing Riverpod + GoRouter + Dio codebase. The largest surface area is the CancelToken sweep (23 repositories, ~370 Dio method calls), followed by Firebase push notification setup (three-state handler, Android channel creation, platform initialization guard). Analytics and offline detection are medium-complexity additions that slot into existing infrastructure patterns.

The dominant risk is **Firebase configuration file dependency**: `firebase_analytics`, `firebase_messaging`, and `firebase_core` all require `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) to be present at build time. The correct mitigation is conditional initialization behind the `ENABLE_ANALYTICS` / `Env.enableAnalytics` flag — if the flag is false, `Firebase.initializeApp()` is never called and the build succeeds without the config files. However, on Android the `google-services` Gradle plugin will still fail if the file is absent regardless of Dart-level guards. The implementation must use a **dummy `google-services.json`** checked into the repo for dev/CI builds, containing a placeholder project ID.

**Primary recommendation:** Follow the Sentry pattern already in `main.dart` (DSN-empty = disabled) for Firebase: add dummy config files to Android/iOS, guard `Firebase.initializeApp()` behind the env flag, and never call Firebase APIs without checking `Env.enableAnalytics` first.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Analytics event logging | API / Backend call + Client SDK | — | Events fire on user actions in controllers/screens; SDK batches to Firebase |
| Push notification receipt (background/terminated) | OS / FCM | Flutter isolate | Background handler runs in separate isolate, cannot touch UI |
| Push notification display (foreground) | Client (flutter_local_notifications) | — | FCM foreground messages are silent; local plugin shows the banner |
| FCM token registration | API / Backend | Auth controller | Token POSTed to backend after login; auth controller is integration point |
| Offline detection | Client (connectivity_plus) | — | Device-side; no server involvement |
| GET response caching | HTTP interceptor (Dio) | — | DioCacheInterceptor sits in Dio stack; transparent to controllers |
| Force-update check | API / Backend + Client | App startup | Startup GET to `/api/v1/app/min-version`; blocking dialog in `main.dart` before routing |
| CancelToken lifecycle | Client (Riverpod controller) | Dio | `ref.onDispose()` in controller cancels in-flight requests via Dio |

---

## Standard Stack

### Core (new additions)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `firebase_core` | `^4.10.0` | Firebase SDK bootstrap; required by all Firebase packages | Official Google/Firebase; required peer dep [VERIFIED: pub.dev] |
| `firebase_analytics` | `^12.4.2` | Google Analytics event logging | Official FlutterFire package; flutter.dev favorite [VERIFIED: pub.dev] |
| `firebase_messaging` | `^16.3.0` | FCM push notification receipt | Official FlutterFire package; flutter.dev favorite [VERIFIED: pub.dev] |
| `flutter_local_notifications` | `^22.0.0` | Show local notifications while app in foreground | De-facto standard; required to display FCM foreground messages [VERIFIED: pub.dev] |
| `package_info_plus` | `^10.1.0` | Runtime app version/build number | Official fluttercommunity plus_plugins [VERIFIED: pub.dev] |
| `connectivity_plus` | `^7.1.1` | Network connectivity stream | Official fluttercommunity plus_plugins; previously used in project [VERIFIED: pub.dev] |
| `dio_cache_interceptor` | `^4.0.6` | GET response caching with offline fallback | Maintained lib; integrates directly with existing Dio setup [VERIFIED: pub.dev] |

### Already in pubspec (no change needed)
| Library | Purpose | Note |
|---------|---------|------|
| `shared_preferences` | FCM permission-asked flag | Already present |
| `dio` | HTTP client | CancelToken built-in |
| `url_launcher` | Open App Store / Play Store from ForceUpdateDialog | Already present |

### Installation
```yaml
# Add to pubspec.yaml dependencies:
firebase_core: ^4.10.0
firebase_analytics: ^12.4.2
firebase_messaging: ^16.3.0
flutter_local_notifications: ^22.0.0
package_info_plus: ^10.1.0
connectivity_plus: ^7.1.1
dio_cache_interceptor: ^4.0.6
```

**Version verification:** All versions confirmed against pub.dev API on 2026-06-14. firebase_* packages published 2026-06-01; flutter_local_notifications published 2026-06-07; others published 2026-03-20 to 2026-04-21.

---

## Package Legitimacy Audit

> slopcheck rated all Flutter/Dart packages as [SLOP] because it queries PyPI (Python), not pub.dev (Dart). This is a known ecosystem confusion vector. All packages were independently verified on pub.dev by direct API call.

| Package | Registry | Age | Publisher / Repo | slopcheck | Pub.dev verified | Disposition |
|---------|----------|-----|------------------|-----------|-----------------|-------------|
| `firebase_core` | pub.dev | 7+ yrs | firebase.google.com | PyPI-SLOP (false positive) | ✓ v4.10.0 | Approved |
| `firebase_analytics` | pub.dev | 7+ yrs | firebase.google.com | PyPI-SLOP (false positive) | ✓ v12.4.2 | Approved |
| `firebase_messaging` | pub.dev | 7+ yrs | firebase.google.com | PyPI-SLOP (false positive) | ✓ v16.3.0 | Approved |
| `flutter_local_notifications` | pub.dev | 6+ yrs | github.com/MaikuB/flutter_local_notifications | PyPI-SLOP (false positive) | ✓ v22.0.0 | Approved |
| `package_info_plus` | pub.dev | 5+ yrs | github.com/fluttercommunity/plus_plugins | PyPI-SLOP (false positive) | ✓ v10.1.0 | Approved |
| `connectivity_plus` | pub.dev | 5+ yrs | github.com/fluttercommunity/plus_plugins | PyPI-SLOP (false positive) | ✓ v7.1.1 | Approved |
| `dio_cache_interceptor` | pub.dev | 4+ yrs | github.com/llfbandit/dart_http_cache | PyPI-SLOP (false positive) | ✓ v4.0.6 | Approved |

**Packages removed due to [SLOP]:** none  
**Packages flagged as suspicious:** none  
**Note:** slopcheck v0.6.1 does not support pub.dev ecosystem. All packages verified via `https://pub.dev/api/packages/<name>` with official repository links confirmed. [VERIFIED: pub.dev]

---

## Architecture Patterns

### System Architecture Diagram

```
User Action (login / item_create / scan)
        │
        ▼
   Controller ──────────────────────────────────→ AnalyticsService
   (StateNotifier)                                   │  (if Env.enableAnalytics)
        │                                            ▼
        │  CancelToken passed to                FirebaseAnalytics.logEvent()
        ▼
   Repository._dio.method(cancelToken: token)
        │
        ├──→ [online] ──→ Backend API response ──→ DioCacheInterceptor (writes cache)
        │
        └──→ [offline] → DioCacheInterceptor (hitCacheOnNetworkFailure: true) → cached response
                                │
                         ConnectivityService.isOnline=false
                                │
                         NetworkBanner visible in lib/app.dart

App Launch (main.dart)
        │
        ├──→ Firebase.initializeApp() [only if Env.enableAnalytics]
        ├──→ NotificationService.init() [always — guards internally]
        ├──→ PackageInfo.fromPlatform() ──→ version check GET /api/v1/app/min-version
        │         │
        │    current < min ──→ ForceUpdateDialog (non-dismissable)
        │    current >= min ──→ proceed to routing
        │
        └──→ runApp(ProviderScope(child: HoomiApp()))
                              │
                    lib/app.dart wraps with NetworkBanner
                    GoRouter has AnalyticsNavigatorObserver

FCM Message States:
  Foreground ──→ FirebaseMessaging.onMessage ──→ flutter_local_notifications.show()
  Background ──→ @pragma('vm:entry-point') _bgHandler() [top-level, separate isolate]
  Terminated ──→ FirebaseMessaging.getInitialMessage() ──→ route to deep-linked screen
```

### Recommended Project Structure (new files only)
```
lib/
├── core/
│   ├── analytics/
│   │   └── analytics_service.dart        # AnalyticsService + provider
│   ├── notifications/
│   │   └── notification_service.dart     # NotificationService + provider
│   └── network/
│       ├── connectivity_service.dart     # ConnectivityService (Stream<bool>)
│       └── network_banner.dart           # NetworkBanner widget
android/app/
└── google-services.json                  # Dummy file for dev builds (placeholder project ID)
ios/Runner/
└── GoogleService-Info.plist              # Dummy file for dev builds
```

### Pattern 1: Firebase Conditional Initialization
**What:** Guard `Firebase.initializeApp()` behind `Env.enableAnalytics`. Dummy config files satisfy the Gradle plugin; Dart code never calls Firebase unless the flag is true.
**When to use:** `main.dart` startup sequence, before any Firebase SDK usage

```dart
// Source: Sentry pattern in lib/main.dart (existing) + D-02 decision
// Dummy google-services.json must be present in android/app/ for Gradle.
// Dart guard prevents actual SDK calls in dev/test.

if (Env.enableAnalytics) {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // from firebase_options.dart
  );
}
```

**Dummy google-services.json** (checked into android/app/, safe to commit — no real keys):
```json
{
  "project_info": { "project_id": "hoomi-dev-placeholder" },
  "client": [{
    "client_info": { "android_client_info": { "package_name": "com.swovo.hoomi" } },
    "api_key": [{ "current_key": "placeholder" }]
  }],
  "configuration_version": "1"
}
```

### Pattern 2: FCM Background Handler (isolate requirement)
**What:** Background and terminated FCM messages run in a separate Dart isolate. Handler MUST be a top-level function (not a class method) and MUST be annotated `@pragma('vm:entry-point')` to prevent tree-shaking in release builds.
**When to use:** Only once, registered via `FirebaseMessaging.onBackgroundMessage()`

```dart
// Source: [CITED: firebase.google.com/docs/cloud-messaging/receive-messages]
// MUST be top-level (not inside a class), MUST have @pragma annotation

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Firebase may not be initialized yet in a fresh isolate
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Do NOT show local notifications here — no UI context available
  // Log or update badges only
}

// Register in main() BEFORE runApp:
FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
```

**Critical:** The `@pragma('vm:entry-point')` is mandatory for Flutter ≥ 3.3.0. Without it, tree-shaking removes the function in release mode, silently breaking background notifications. [CITED: firebase.google.com/docs/cloud-messaging]

### Pattern 3: flutter_local_notifications Setup (v22.0.0)
**What:** Initialize with Android channel and Darwin (iOS/macOS) settings. Display foreground FCM messages as local notifications.
**When to use:** `NotificationService.init()` called once in `main.dart`

```dart
// Source: [CITED: pub.dev/packages/flutter_local_notifications]
final FlutterLocalNotificationsPlugin _localNotifications =
    FlutterLocalNotificationsPlugin();

Future<void> _initLocalNotifications() async {
  const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
  const darwinSettings = DarwinInitializationSettings(
    requestAlertPermission: false, // handled separately via FCM permission
    requestBadgePermission: false,
    requestSoundPermission: false,
  );
  const initSettings = InitializationSettings(
    android: androidSettings,
    iOS: darwinSettings,
  );
  await _localNotifications.initialize(initSettings);
}

// Android channel (must match channel ID in AndroidNotificationDetails)
const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'hoomi_general',                      // id — matches D-09 decision
  'Hoomi Notifications',                // name
  description: 'General app alerts',
  importance: Importance.high,
);

// Create channel on Android 8.0+
await _localNotifications
    .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
    ?.createNotificationChannel(channel);
```

### Pattern 4: connectivity_plus v7 Stream API
**What:** `onConnectivityChanged` returns `Stream<List<ConnectivityResult>>` (plural) in v6+/v7. Check for `ConnectivityResult.none` to determine offline.
**When to use:** `ConnectivityService` wraps this stream and maps to `Stream<bool>`

```dart
// Source: [CITED: pub.dev/packages/connectivity_plus — changelog v6.1.5]
// v7 API: returns List<ConnectivityResult>, not single value
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final _connectivity = Connectivity();

  Stream<bool> get isOnline => _connectivity.onConnectivityChanged.map(
    (results) => results.any((r) => r != ConnectivityResult.none),
  );

  Future<bool> checkOnline() async {
    final results = await _connectivity.checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }
}
```

**Pitfall:** `onConnectivityChanged` does NOT deduplicate — same connectivity state may fire multiple times. Use `distinct()` on the stream to avoid redundant banner show/hide.

### Pattern 5: dio_cache_interceptor v4 MemCacheStore
**What:** Adds caching to existing Dio instance in `dio_provider.dart`. `hitCacheOnNetworkFailure: true` serves stale cache when offline.
**When to use:** Added to Dio interceptor chain in `lib/core/api/dio_provider.dart`

```dart
// Source: [VERIFIED: pub.dev — dio_cache_interceptor/example/lib/main.dart]
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';

final cacheStore = MemCacheStore(maxSize: 10485760, maxEntrySize: 1048576);
final cacheOptions = CacheOptions(
  store: cacheStore,
  hitCacheOnNetworkFailure: true,   // serve stale when offline
  policy: CachePolicy.request,      // respect HTTP cache headers normally
);

// In dioProvider, add after existing interceptors:
dio.interceptors.add(DioCacheInterceptor(options: cacheOptions));
```

**Important:** `DioCacheInterceptor` only caches GET requests by default. POST/PUT/PATCH/DELETE calls are unaffected. Cache store lifecycle must be tied to provider scope (close in `ref.onDispose`).

### Pattern 6: CancelToken in Repository + Controller (OPS-02)
**What:** Controller holds single `CancelToken`, cancelled in `ref.onDispose()`. Token passes through to repository method.
**When to use:** Every controller that owns HTTP-making repository calls

```dart
// Source: existing ref.onDispose pattern in lib/core/routing/app_router.dart:122
// + dio CancelToken API [ASSUMED - training knowledge, standard Dio pattern]

// In provider registration (the ref.onDispose location):
final myControllerProvider = StateNotifierProvider<MyController, MyState>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);                  // cancel on provider dispose
  return MyController(
    repository: ref.read(myRepositoryProvider),
    cancelToken: cancelToken,
  );
});

// In controller:
class MyController extends StateNotifier<MyState> {
  MyController({required this._repo, required this._cancelToken}) : super(...);
  final MyRepository _repo;
  final CancelToken _cancelToken;

  Future<void> load() async {
    final result = await _repo.fetchItems(_cancelToken);
  }
}

// In repository method signature:
Future<ItemsPage> fetchItems(CancelToken? cancelToken) async {
  final response = await _guard(() => _dio.get(
    '/api/v1/items',
    cancelToken: cancelToken,
  ));
  return ItemsPage.fromJson(response.data ?? const {});
}
```

**Scope of sweep:** 23 repository files × ~370 total `Future<>` methods. The `_guard()` wrapper used in `items_repository.dart` (and likely all repositories) must catch `DioException` with type `DioExceptionType.cancel` and rethrow silently (cancelled requests should not surface as errors).

### Pattern 7: GoRouter Analytics Observer
**What:** GoRouter's `observers` parameter accepts `NavigatorObserver` instances. Pass a custom observer that calls `AnalyticsService.logScreenView()`. Shell route navigation (tab switches) does NOT trigger `didPush` — a supplementary listener on `router.routeInformationProvider` is needed.
**When to use:** Wire in `goRouterProvider` in `lib/core/routing/app_router.dart`

```dart
// Source: [CITED: go_router & firebase analytics discussion #8297 github.com/firebase/flutterfire]
// FirebaseAnalyticsObserver works for push/pop; tab switches need separate listener

class AnalyticsNavigatorObserver extends NavigatorObserver {
  AnalyticsNavigatorObserver(this._analytics);
  final AnalyticsService _analytics;

  @override
  void didPush(Route route, Route? previousRoute) {
    final name = route.settings.name;
    if (name != null) _analytics.logScreenView(screenName: name);
  }
  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    final name = newRoute?.settings.name;
    if (name != null) _analytics.logScreenView(screenName: name);
  }
}

// In goRouterProvider:
final router = GoRouter(
  observers: [if (Env.enableAnalytics) AnalyticsNavigatorObserver(analyticsService)],
  ...
);
```

**Known limitation:** `NavigatorObserver.didPush` is not called when switching between `ShellRoute` tabs (bottom nav). For shell tab switches, a `GoRouter.routerDelegate.addListener()` is required or accept that tab-level screen views are not tracked (acceptable for MVP). [CITED: github.com/flutter/flutter/issues/107879]

### Pattern 8: package_info_plus Async Init
**What:** `PackageInfo.fromPlatform()` requires `WidgetsFlutterBinding.ensureInitialized()` before calling. Safe to call before `runApp()` in async main. [CITED: pub.dev/packages/package_info_plus]

```dart
// Already present in main.dart: WidgetsFlutterBinding.ensureInitialized()
// Add before SentryFlutter.init / runApp:

final packageInfo = await PackageInfo.fromPlatform();
final currentVersion = packageInfo.version; // e.g. "1.0.0"

// Then perform min-version check:
try {
  final minVersion = await _fetchMinVersion(dio);
  if (_isVersionLessThan(currentVersion, minVersion)) {
    // Show ForceUpdateDialog — never call runApp yet
    runApp(ProviderScope(child: ForceUpdateGate(minVersion: minVersion)));
    return;
  }
} catch (_) {
  // Network error → do NOT block, proceed normally
}
```

### Anti-Patterns to Avoid

- **Calling Firebase APIs when `enableAnalytics=false`:** Will crash at runtime if `Firebase.initializeApp()` was skipped. Always check the flag before any Firebase call.
- **Background handler inside a class:** FCM background handler MUST be a top-level function. Class method handlers fail silently on some Android versions.
- **Missing `@pragma('vm:entry-point')`:** Release builds tree-shake uncalled functions. Background handler will disappear in production without this annotation.
- **Single `ConnectivityResult` assumption:** v6+ returns `List<ConnectivityResult>`. Code that destructures a single value will fail at runtime.
- **Not catching `DioExceptionType.cancel`:** Cancelled requests throw `DioException`. Without explicit catch, controller state transitions to error on dispose.
- **CancelToken reuse after cancel:** A cancelled `CancelToken` cannot be reused. Each provider instantiation creates a fresh token.
- **DioCacheInterceptor before AuthInterceptor:** Cache interceptor must be added AFTER auth interceptor so auth headers are present when cache keys are computed (or use custom key builder that excludes auth headers).

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| FCM background message receipt | Custom platform channel | `firebase_messaging` | Handles APN/FCM differences, Doze mode, notification priority |
| Local notification display | Custom Android notification | `flutter_local_notifications` | Android channel compatibility matrix, iOS foreground permissions |
| GET response caching | Manual `Map<String, Response>` | `dio_cache_interceptor` | HTTP cache headers, ETag, LRU eviction, TTL |
| Network status | `http.get` polling | `connectivity_plus` | OS network change events, Wi-Fi vs mobile vs none distinction |
| App version | Parse `pubspec.yaml` at runtime | `package_info_plus` | `pubspec.yaml` not bundled in release builds |
| Analytics event batching | Manual HTTP POST | `firebase_analytics` | Batching, retry, consent, GDPR compliance |

---

## Common Pitfalls

### Pitfall 1: Firebase Gradle Plugin Without Config File
**What goes wrong:** Android build fails with "File google-services.json is missing" even if `Firebase.initializeApp()` is never called.
**Why it happens:** The `google-services` Gradle plugin runs at build time, before any Dart code executes. It reads the config file unconditionally.
**How to avoid:** Commit a **dummy** `google-services.json` in `android/app/` with placeholder values (non-functional project ID). The build succeeds; Dart guards prevent actual Firebase connection.
**Warning signs:** `BUILD FAILED` in Android gradle task `:app:processDebugGoogleServices`

### Pitfall 2: FCM Background Handler Tree-Shaking
**What goes wrong:** Push notifications work in debug but silently fail in release builds.
**Why it happens:** Release mode tree-shaking removes the background handler function because it's never called from Dart code directly (only called by native code).
**How to avoid:** Always annotate: `@pragma('vm:entry-point')` immediately above the handler function declaration.
**Warning signs:** Background notifications work on debug device, silent on TestFlight/Play Store release.

### Pitfall 3: connectivity_plus v7 Breaking API Change
**What goes wrong:** `type 'ConnectivityResult' is not a subtype of type 'List<ConnectivityResult>'` runtime crash.
**Why it happens:** v6+ changed `onConnectivityChanged` from `Stream<ConnectivityResult>` to `Stream<List<ConnectivityResult>>`. Old v5 usage code breaks silently or crashes.
**How to avoid:** Use `.any((r) => r != ConnectivityResult.none)` pattern.
**Warning signs:** Compile error if using typed stream variable; runtime error if using dynamic.

### Pitfall 4: DioException.cancel Not Caught
**What goes wrong:** Screen flashes error state briefly when navigating away mid-load.
**Why it happens:** `CancelToken.cancel()` causes Dio to throw `DioException(type: DioExceptionType.cancel)`. Without explicit guard, this propagates as a real error.
**How to avoid:** The existing `_guard()` wrapper in repositories must be updated to catch and rethrow `DioExceptionType.cancel` as a sentinel (or simply ignore it). Pattern:
```dart
} on DioException catch (e) {
  if (e.type == DioExceptionType.cancel) rethrow; // let controller ignore it
  // ... normal error mapping
}
```
And in controller: `} on DioException catch (e) { if (e.type == DioExceptionType.cancel) return; ... }`
**Warning signs:** Error state visible briefly during screen transitions.

### Pitfall 5: ForceUpdateDialog Platform Detection
**What goes wrong:** Both App Store and Play Store buttons shown on platforms where only one is relevant.
**Why it happens:** `Platform.isIOS` requires import of `dart:io` which is not available on web.
**How to avoid:** Use `defaultTargetPlatform` from `flutter/foundation.dart` (works on all platforms): `defaultTargetPlatform == TargetPlatform.iOS`.

### Pitfall 6: DioCacheInterceptor Position in Chain
**What goes wrong:** Cache keys do not include auth token → user A sees user B's cached responses after login switch.
**Why it happens:** If cache interceptor runs before the auth interceptor adds the `Authorization` header, requests without auth are cached with the same key as authed requests.
**How to avoid:** Add `DioCacheInterceptor` LAST in the interceptor chain (after `AuthInterceptor`, `GroupHeaderInterceptor`), or use a custom `CacheOptions.keyBuilder` that incorporates the group ID.

---

## Code Examples

### AnalyticsService abstraction
```dart
// lib/core/analytics/analytics_service.dart
// Source: D-01 decision + firebase_analytics API [ASSUMED - training knowledge]
import 'package:firebase_analytics/firebase_analytics.dart';
import '../env.dart';

class AnalyticsService {
  AnalyticsService._();
  static final AnalyticsService instance = AnalyticsService._();

  FirebaseAnalytics? _analytics;

  void init() {
    if (!Env.enableAnalytics) return;
    _analytics = FirebaseAnalytics.instance;
  }

  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    if (_analytics == null) return;
    await _analytics!.logEvent(name: name, parameters: parameters);
  }

  Future<void> logScreenView({required String screenName}) async {
    if (_analytics == null) return;
    await _analytics!.logScreenView(screenName: screenName);
  }
}
```

### ForceUpdateDialog semver comparison (no package needed)
```dart
// Source: D-17 decision — simple semver, no external package
bool _isVersionLessThan(String current, String min) {
  final c = current.split('.').map(int.tryParse).toList();
  final m = min.split('.').map(int.tryParse).toList();
  for (var i = 0; i < 3; i++) {
    final cv = (i < c.length ? c[i] : null) ?? 0;
    final mv = (i < m.length ? m[i] : null) ?? 0;
    if (cv < mv) return true;
    if (cv > mv) return false;
  }
  return false;
}
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `connectivity_plus` returns `ConnectivityResult` | Returns `List<ConnectivityResult>` | v6.0 (2024) | Code using single value crashes |
| FCM background handler without pragma | Requires `@pragma('vm:entry-point')` | Flutter 3.3 (2022) | Release builds silently broken without it |
| `FirebaseMessaging.configure()` | `FirebaseMessaging.onMessage`, `.onBackgroundMessage()` | FCM v9 migration | Old API removed |
| `flutter_local_notifications` Android channel in manifest | Create channel programmatically | Android 8.0+ | Manifest-only approach deprecated |

**Deprecated/outdated:**
- `FirebaseMessaging.configure()`: removed; use stream-based API
- `connectivity` (original package): replaced by `connectivity_plus`
- `PackageInfo.fromPlatform()` before `WidgetsFlutterBinding.ensureInitialized()`: will throw on older Flutter; already safe in this project since `main.dart` already calls `ensureInitialized()`

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `_guard()` wrapper exists in all 23 repositories (verified only in `items_repository.dart`) | CancelToken pattern / Pitfall 4 | Some repos may not use `_guard()`; CancelToken catch pattern would need custom insertion |
| A2 | CancelToken is created in provider factory and passed to controller constructor (not created in controller body) | Pattern 6 | If created in constructor, `ref.onDispose` has no reference to cancel it |
| A3 | Backend endpoint `/api/v1/devices/register` accepts `{fcm_token, device_id, platform}` (from CONTEXT.md D-07 specifics) | Push notification FCM registration | If backend endpoint differs, AuthController integration call will 404 |
| A4 | `DefaultFirebaseOptions.currentPlatform` is generated by `flutterfire configure` CLI and committed to repo | Firebase init pattern | If not present, `Firebase.initializeApp()` will need manual `FirebaseOptions` |

---

## Open Questions

1. **Dummy Firebase config files: generate or hand-craft?**
   - What we know: `google-services.json` and `GoogleService-Info.plist` must exist at build time for Gradle/Xcode to succeed even with `enableAnalytics=false`
   - What's unclear: Whether `flutterfire_cli` should generate them (requires Firebase project) or hand-crafted dummies are sufficient
   - Recommendation: Hand-craft minimal dummy files (shown in Pattern 1 above). The Gradle plugin only validates structure, not connectivity.

2. **CancelToken scope — controller vs provider factory?**
   - What we know: `ref.onDispose` in provider factory pattern is documented (see `app_router.dart:122`); `StateNotifier.dispose()` is alternative
   - What's unclear: Whether tokens created in provider factory can be reliably cancelled (provider may be re-created)
   - Recommendation: Create `CancelToken` in the provider factory closure (same pattern as `refresh.dispose` in `goRouterProvider`), not inside the controller. This ensures `ref.onDispose` fires at provider deactivation.

3. **CancelToken threading — pass to every repository method or store in repository?**
   - What we know: D-19 says "pass through to repository method signature"; 370 methods need updating
   - What's unclear: Optional vs required parameter — making it `CancelToken?` (nullable) simplifies migration (existing callers unaffected)
   - Recommendation: Make `cancelToken` an **optional named parameter** on all repository methods. Default `null` means no cancellation. Controllers pass their token; other callers (tests) pass nothing.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | All | ✓ | 3.x (from pubspec env `^3.11.3`) | — |
| `flutter pub get` | Package install | ✓ | — | — |
| Firebase project (google-services.json) | PROD-02, PROD-03 | ✗ (not in repo) | — | Dummy file checked in; real file injected at CI/release |
| Android SDK (for Gradle build) | Firebase Gradle plugin | ✓ (assumed) | — | — |

**Missing dependencies with no fallback:**
- Real Firebase project credentials — must be injected via CI secret for production builds. Dev builds use dummy placeholder.

**Missing dependencies with fallback:**
- `google-services.json` for dev: dummy file satisfies Gradle build; Firebase SDK never called when `enableAnalytics=false`

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) + mocktail ^1.0.5 |
| Config file | none (default flutter test runner) |
| Quick run command | `flutter test test/app_smoke_test.dart` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| PROD-02 | `AnalyticsService` returns early when `enableAnalytics=false` | unit | `flutter test test/core/analytics/analytics_service_test.dart -x` | ❌ Wave 0 |
| PROD-02 | `AnalyticsService.logEvent` calls `FirebaseAnalytics.logEvent` when enabled | unit (mock) | `flutter test test/core/analytics/analytics_service_test.dart -x` | ❌ Wave 0 |
| PROD-03 | `NotificationService.init` is idempotent | unit | `flutter test test/core/notifications/notification_service_test.dart -x` | ❌ Wave 0 |
| PROD-03 | Permission flag written to SharedPreferences on first request | unit | `flutter test test/core/notifications/notification_service_test.dart -x` | ❌ Wave 0 |
| PROD-06 | `_isVersionLessThan("1.0.0", "1.0.1")` returns true | unit | `flutter test test/core/force_update_test.dart -x` | ❌ Wave 0 |
| PROD-06 | `_isVersionLessThan("1.0.1", "1.0.0")` returns false | unit | `flutter test test/core/force_update_test.dart -x` | ❌ Wave 0 |
| PROD-06 | Network error in min-version fetch → launch proceeds (no blocking) | unit | `flutter test test/core/force_update_test.dart -x` | ❌ Wave 0 |
| PROD-08 | `ConnectivityService.isOnline` maps `[ConnectivityResult.none]` to `false` | unit | `flutter test test/core/network/connectivity_service_test.dart -x` | ❌ Wave 0 |
| PROD-08 | `ConnectivityService.isOnline` maps `[ConnectivityResult.wifi]` to `true` | unit | `flutter test test/core/network/connectivity_service_test.dart -x` | ❌ Wave 0 |
| OPS-02 | `CancelToken.cancel()` called on controller provider dispose | unit | `flutter test test/core/cancel_token_test.dart -x` | ❌ Wave 0 |
| OPS-04 | `Env.appStoreUrlIos` contains `'id000000000'` by default | unit | `flutter test test/core/env_test.dart -x` | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/app_smoke_test.dart`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `test/core/analytics/analytics_service_test.dart` — covers PROD-02 (unit mock of FirebaseAnalytics)
- [ ] `test/core/notifications/notification_service_test.dart` — covers PROD-03
- [ ] `test/core/force_update_test.dart` — covers PROD-06 semver logic and network-fail path
- [ ] `test/core/network/connectivity_service_test.dart` — covers PROD-08 stream mapping
- [ ] `test/core/cancel_token_test.dart` — covers OPS-02 dispose lifecycle

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no (FCM token is device credential, not user auth) | — |
| V3 Session Management | no | — |
| V4 Access Control | no | — |
| V5 Input Validation | yes — `min_version` field from API | Validate response shape before semver parse; fail-open on malformed response |
| V6 Cryptography | no | — |
| V9 Communications | yes — FCM token POSTed to backend | Existing Dio AuthInterceptor covers auth; HTTPS enforced via `assertHttpsInRelease()` |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Malformed `min_version` response causing crash | Tampering | try/catch around parse; treat parse failure as non-blocking |
| FCM token exfiltration | Info Disclosure | Token sent only over authenticated HTTPS endpoint; existing auth interceptor covers this |
| Force-update bypass (user kills dialog) | Tampering | Dialog set non-dismissable (`WillPopScope(onWillPop: () async => false)` + `barrierDismissible: false`) |
| Analytics data leakage in dev builds | Info Disclosure | `enableAnalytics=false` by default; Firebase not initialized; no data leaves device |

---

## Sources

### Primary (HIGH confidence)
- [pub.dev/api/packages/*] — version, publish date, repository verified for all 7 packages via direct API call
- [VERIFIED: pub.dev — dio_cache_interceptor example] — `MemCacheStore`, `CacheOptions`, `hitCacheOnNetworkFailure` API confirmed from GitHub raw source
- [CITED: firebase.google.com/docs/cloud-messaging/receive-messages] — `@pragma('vm:entry-point')` background handler requirement
- [CITED: pub.dev/packages/connectivity_plus changelog] — v6+ returns `List<ConnectivityResult>`
- [CITED: pub.dev/packages/flutter_local_notifications] — v22.0.0 channel setup API

### Secondary (MEDIUM confidence)
- [CITED: github.com/firebase/flutterfire discussions #8297] — GoRouter + FirebaseAnalyticsObserver ShellRoute limitation
- [CITED: github.com/flutter/flutter/issues/107879] — NavigatorObserver not triggered on ShellRoute tab switches
- [CITED: pub.dev/packages/package_info_plus issues #309] — safe to call `fromPlatform()` before `runApp()` in Flutter ≥ 3.3

### Tertiary (LOW confidence — [ASSUMED])
- Training knowledge: `CancelToken` API in Dio (constructor, `cancel()`, `isCancelled`, `DioExceptionType.cancel`)
- Training knowledge: `AnalyticsService` abstraction class structure

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all 7 packages verified on pub.dev with exact versions and publish dates
- Architecture: HIGH — patterns verified against official docs and existing codebase patterns
- Pitfalls: HIGH — Firebase config pitfall and connectivity_plus API change confirmed from official sources
- CancelToken sweep scope: HIGH — 23 repositories enumerated from codebase, 370 methods counted

**Research date:** 2026-06-14
**Valid until:** 2026-07-14 (stable packages; Firebase packages release frequently — verify versions at implementation time)
