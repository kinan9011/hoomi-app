# Phase 77: Long-Term Polish - Research

**Researched:** 2026-06-14
**Domain:** Flutter security hardening, background tasks, deep links, biometric auth
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Session Timeout (SEC-16)**
- Track last-active timestamp via `AppLifecycleState` listener in `app.dart` or a root widget
- Store timestamp in `SharedPreferences` (key: `last_active_timestamp`)
- On app resume: if elapsed > 15 minutes AND user is authenticated, push `/login` and clear auth state
- No dialog — silently redirect to login

**Biometric Guard (SEC-17)**
- Add `local_auth` package to `pubspec.yaml`
- Create a `BiometricGate` widget that calls `LocalAuthentication.authenticate()` on init
- Apply to: `admin_instance_settings_screen.dart` and any API key / credentials screen
- Fallback: biometric unavailable → prompt device PIN (`biometricOnly: false`)
- If neither available: allow access (graceful degradation)

**SQLite Encryption Plan (SEC-18)**
- Create `docs/sqlite-encryption-plan.md` documenting migration from `sqlite3_flutter_libs` to `sqlcipher_flutter_libs`
- Include: key derivation (PBKDF2), migration strategy, risks, rollback plan
- Documentation only — no code changes

**Login Rate Limiting (SEC-19)**
- Track failure count + last-failure-timestamp in `LoginScreen` state (not persisted)
- Thresholds: 3 failures → 5 s, 5 failures → 10 s, 10 failures → 30 s
- Disable submit button during countdown; show "Try again in Xs" countdown text
- Use `Timer.periodic` for countdown; auto-re-enable on expiry

**Background Notifications (PROD-07)**
- Add `workmanager` package to `pubspec.yaml`
- Register daily periodic task (`hoomi.background.notify`) in `main()` after app init
- Task callback: query Drift DB for pantry items expiring ≤ 3 days + subscriptions renewing ≤ 7 days
- Fire `flutter_local_notifications` (already integrated Phase 75) for each match
- Task registered in `callbackDispatcher` top-level function

**Deep Links (PROD-09)**
- `app_links` package already in `pubspec.yaml` at `^7.0.0` — no new package needed
- Handle in `app.dart` or a `DeepLinkService`: `hoomi://items/{id}`, `hoomi://locations/{id}`, `hoomi://shared/{token}`
- Android: update `AndroidManifest.xml` intent-filter (extend existing `hoomi://subscription` filter to cover new hosts)
- iOS: create `ios/Runner/apple-app-site-association` template JSON
- GoRouter handles navigation once scheme is received

### Claude's Discretion
- Exact location in widget tree for `AppLifecycleState` listener (`app.dart` or dedicated `SessionGuard` widget)
- `BiometricGate` placement (overlay vs route guard)
- `workmanager` task ID and exact Drift query for pantry expiry
- `app_links` initialization pattern (stream subscription in main or provider)

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SEC-16 | Session inactivity timeout (15 min background) requiring re-auth | `AdaptiveShell` already has `WidgetsBindingObserver`; `app.dart` is better anchor; `SharedPreferences` already used; `AuthController.logout()` / `checkSession()` exist |
| SEC-17 | Biometric app lock via `local_auth` for admin/API key screens | `local_auth ^2.3.x` needed; `BiometricGate` widget pattern; `FlutterFragmentActivity` required on Android |
| SEC-18 | SQLite encryption plan documented (`sqlcipher_flutter_libs`) | Documentation-only; `sqlite3_flutter_libs` not in current `pubspec.yaml` (already removed CQ-03); document for future Drift activation |
| SEC-19 | Client-side login rate limiting with exponential delay | `_submit()` at line 484 of `login_screen.dart`; `Timer.periodic` + `setState` pattern; no persistence needed |
| PROD-07 | `workmanager` background task: pantry expiry + subscription renewal alerts | `workmanager ^0.9.0+2`; `flutter_local_notifications` already integrated; food API has `expiringSoon` filter; `callbackDispatcher` must be top-level `@pragma('vm:entry-point')` |
| PROD-09 | Deep links: `hoomi://items/{id}`, `hoomi://locations/{id}`, `hoomi://shared/{token}` | `app_links ^7.0.0` already in pubspec; `_handleDeepLink` in `app.dart` only handles `hoomi://subscription/confirm`; routes `/items/:id`, `/locations/:id`, `/shared/:token` already exist in `AppRoutes` |
</phase_requirements>

---

## Summary

Phase 77 closes six remaining production-hardening requirements. The codebase is in an excellent state for this phase: `app_links` is already integrated (only `_handleDeepLink` needs expansion), `flutter_local_notifications` is fully operational from Phase 75, `AppLifecycleState` observer pattern already exists in `AdaptiveShell`, GoRouter routes for items/locations/shared already exist, and `SharedPreferences` is used throughout. The two new packages needed are `local_auth` (biometrics) and `workmanager` (background tasks).

The most architecturally sensitive task is session timeout (SEC-16): the observer must live in `_HoomiAppState` (root widget) to cover all app states, not in `AdaptiveShell` which only activates after auth. The `BiometricGate` widget (SEC-17) must use `FlutterFragmentActivity` on Android — this requires changing `MainActivity.kt/java`. The `workmanager` callback (PROD-07) runs in an isolate so it cannot use Riverpod providers; it must directly instantiate `flutter_local_notifications` and make raw HTTP or Drift queries.

SEC-18 is documentation-only. The `sqlite3_flutter_libs` package was already removed in Phase 74 (CQ-03), so the encryption plan document should note that Drift is not yet active and the plan applies to future DB activation.

**Primary recommendation:** Build in wave order — SEC-19 (pure UI, no new packages) → SEC-16 (lifecycle, SharedPreferences) → SEC-17 (new package, Android setup) → PROD-09 (extend existing deep link handler) → PROD-07 (new package, isolate setup) → SEC-18 (docs only).

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Session timeout tracking | Frontend (Widget layer) | Persistent store (SharedPreferences) | App lifecycle events are a Flutter widget concern; SharedPreferences holds the timestamp across cold restarts |
| Biometric authentication | Frontend (Widget layer) | OS / Platform | `local_auth` is a platform channel to device biometric hardware; logic stays in a widget guard |
| Login rate limiting | Frontend (Widget layer) | — | Pure UI state machine; timer lives in `_LoginScreenState`; no backend involvement |
| SQLite encryption plan | Documentation | — | No active DB layer; purely a migration design document |
| Background notifications | Background isolate | API / Backend | `workmanager` callbackDispatcher runs in a separate Dart isolate; it calls the backend REST API (food/subscriptions) and fires local notifications |
| Deep link routing | Frontend (app.dart) | Router (GoRouter) | `app_links` delivers URI events to `_HoomiAppState`; GoRouter executes the navigation |

---

## Standard Stack

### Core — New Packages

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `local_auth` | `^2.3.0` | Biometric / device PIN authentication | Official Flutter team package; federated architecture (Android + iOS); only option with `USE_BIOMETRIC` permission handling [CITED: pub.dev/packages/local_auth] |
| `workmanager` | `^0.9.0` | Background periodic task scheduling | FlutterCommunity maintained; wraps Android WorkManager + iOS BGTaskScheduler; only Flutter plugin providing unified cross-platform background execution [CITED: pub.dev/packages/workmanager] |

### Already Present — No New Package

| Library | Version | Phase | Notes |
|---------|---------|-------|-------|
| `app_links` | `^7.0.0` | Phase (pre-existing) | Already initialized in `app.dart`; only handler extension needed |
| `flutter_local_notifications` | `^22.0.0` | Phase 75 | Already configured with Android channel `hoomi_general` |
| `shared_preferences` | `^2.3.5` | Pre-existing | Used for `last_active_timestamp` key |

**Installation (new packages only):**
```bash
flutter pub add local_auth workmanager
flutter pub get
```

**Version verification:** Both confirmed on pub.dev — `workmanager` latest is `0.9.0+2`, `local_auth` latest is `2.3.x` [CITED: pub.dev/packages/workmanager/versions/0.9.0+2/changelog, pub.dev/packages/local_auth/versions].

---

## Package Legitimacy Audit

> slopcheck was run but checks PyPI only — these are Dart/Flutter packages on pub.dev. PyPI "not found" results are false positives. Verification done via pub.dev search and official Flutter team attribution.

| Package | Registry | Age | Source Repo | slopcheck | Disposition |
|---------|----------|-----|-------------|-----------|-------------|
| `local_auth` | pub.dev | ~8 yrs | github.com/flutter/packages | N/A (PyPI false positive) | Approved — official Flutter team package [CITED: pub.dev/packages/local_auth] |
| `workmanager` | pub.dev | ~5 yrs | github.com/fluttercommunity/flutter_workmanager | N/A (PyPI false positive) | Approved — FlutterCommunity maintained, 0.9.0+2 [CITED: pub.dev/packages/workmanager] |
| `app_links` | pub.dev | ~4 yrs | Already in pubspec at ^7.0.0 | N/A | Already approved |

**Packages removed due to slopcheck [SLOP] verdict:** none (slopcheck checked wrong registry — PyPI vs pub.dev)
**Packages flagged as suspicious [SUS]:** none

---

## Architecture Patterns

### System Architecture Diagram

```
App Launch (main.dart)
  │
  ├─► Workmanager.initialize(callbackDispatcher)   [PROD-07]
  │     └─► Daily periodic task registered
  │
  └─► runApp(ProviderScope → HoomiApp))
        │
        └─► _HoomiAppState (WidgetsBindingObserver)  [SEC-16]
              ├─► initState: restore last_active_timestamp
              ├─► didChangeAppLifecycleState(paused) → write timestamp
              ├─► didChangeAppLifecycleState(resumed) → check elapsed
              │     └─► elapsed > 15 min AND authenticated → authController.logout()
              └─► _initializeDeepLinks()             [PROD-09]
                    └─► app_links stream → _handleDeepLink(uri)
                          ├─► hoomi://subscription/confirm → existing handler
                          ├─► hoomi://items/{id}   → router.go('/items/$id')
                          ├─► hoomi://locations/{id} → router.go('/locations/$id')
                          └─► hoomi://shared/{token} → router.go('/shared/$token')

LoginScreen (_submit())                             [SEC-19]
  └─► failure count tracking
        ├─► 3 failures → Timer 5s countdown
        ├─► 5 failures → Timer 10s countdown
        └─► 10 failures → Timer 30s countdown

AdminInstanceSettingsScreen / ApiKeysScreen        [SEC-17]
  └─► BiometricGate widget (wraps screen body)
        └─► LocalAuthentication.authenticate(biometricOnly: false)
              ├─► success → show content
              ├─► fail/cancel → show locked state
              └─► unavailable → show content (graceful degradation)

callbackDispatcher() [isolate]                     [PROD-07]
  └─► Workmanager().executeTask(...)
        ├─► HTTP GET /api/v1/food?expiringSoon=true
        ├─► HTTP GET /api/v1/subscriptions?renewingWithin=7days
        └─► FlutterLocalNotificationsPlugin.show(...)
```

### Recommended Project Structure (new files only)
```
lib/
├── core/
│   ├── session/
│   │   └── session_guard.dart          # SessionTimeout logic (SEC-16)
│   └── biometric/
│       └── biometric_gate.dart         # BiometricGate widget (SEC-17)
├── background/
│   └── background_tasks.dart           # callbackDispatcher + task IDs (PROD-07)
docs/
└── sqlite-encryption-plan.md           # SEC-18 documentation
```

### Pattern 1: Session Timeout via AppLifecycleState (SEC-16)

**What:** Root widget observes app lifecycle; writes timestamp on pause, checks on resume.
**When to use:** Must be anchored at `_HoomiAppState` (above auth shell) to cover all states.

**Critical constraint:** `AdaptiveShell` already has `WidgetsBindingObserver` for notification badge refresh — do NOT add session timeout there. `AdaptiveShell` is only active after authentication. Session timeout must fire even when coming back to the login screen from background.

```dart
// Source: [CITED: Flutter WidgetsBindingObserver docs]
// In _HoomiAppState (lib/app.dart):
class _HoomiAppState extends ConsumerStatefulWidget ... with WidgetsBindingObserver {
  static const _kSessionTimeoutKey = 'last_active_timestamp';
  static const _kTimeoutMinutes = 15;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // ... existing initState code
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // ... existing dispose code
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _writeTimestamp();
    } else if (state == AppLifecycleState.resumed) {
      _checkSessionTimeout();
    }
  }

  Future<void> _writeTimestamp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _kSessionTimeoutKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> _checkSessionTimeout() async {
    final authState = ref.read(authControllerProvider);
    if (authState.status != AuthStatus.authenticated) return;
    final prefs = await SharedPreferences.getInstance();
    final ts = prefs.getInt(_kSessionTimeoutKey);
    if (ts == null) return;
    final elapsed = DateTime.now().millisecondsSinceEpoch - ts;
    if (elapsed > _kTimeoutMinutes * 60 * 1000) {
      await ref.read(authControllerProvider.notifier).logout();
    }
  }
}
```

**Note:** `_HoomiAppState` is currently `ConsumerStatefulWidget` — it already extends the right base class. Adding `WidgetsBindingObserver` via `with` mixin is clean.

### Pattern 2: BiometricGate Widget (SEC-17)

**What:** Widget that blocks screen content until biometric/PIN succeeds. Shows locked UI on failure.
**When to use:** Wrap the `build()` body of `AdminInstanceSettingsScreen` and `ApiKeysScreen`.

**Android prerequisite:** `MainActivity` must extend `FlutterFragmentActivity` (not `FlutterActivity`) — required for `local_auth` biometric prompt overlay. [CITED: pub.dev/packages/local_auth]

```dart
// Source: [CITED: pub.dev/packages/local_auth README]
// lib/core/biometric/biometric_gate.dart

import 'package:local_auth/local_auth.dart';

class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key, required this.child});
  final Widget child;

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate> {
  final _auth = LocalAuthentication();
  bool _authenticated = false;
  bool _unavailable = false;

  @override
  void initState() {
    super.initState();
    _authenticate();
  }

  Future<void> _authenticate() async {
    try {
      final canCheck = await _auth.canCheckBiometrics ||
                       await _auth.isDeviceSupported();
      if (!canCheck) {
        setState(() => _unavailable = true); // graceful degradation
        return;
      }
      final result = await _auth.authenticate(
        localizedReason: 'Authenticate to access sensitive settings',
        options: const AuthenticationOptions(biometricOnly: false),
      );
      setState(() => _authenticated = result);
    } catch (_) {
      setState(() => _unavailable = true); // graceful degradation
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated || _unavailable) return widget.child;
    return _LockedScreen(onRetry: _authenticate);
  }
}
```

**Android Manifest addition required:**
```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
```

**iOS Info.plist addition required:**
```xml
<key>NSFaceIDUsageDescription</key>
<string>Authenticate to access admin settings</string>
```

### Pattern 3: Login Rate Limiting (SEC-19)

**What:** In-memory failure counter in `_LoginScreenState`. `Timer.periodic` drives countdown display.
**When to use:** Wrap `_submit()` at line 484 of `login_screen.dart`.

```dart
// Source: [ASSUMED] — standard Flutter Timer.periodic pattern
// In _LoginScreenState:
int _failureCount = 0;
int _cooldownSeconds = 0;
Timer? _cooldownTimer;

int _cooldownFor(int failures) {
  if (failures >= 10) return 30;
  if (failures >= 5) return 10;
  if (failures >= 3) return 5;
  return 0;
}

void _startCooldown(int seconds) {
  _cooldownSeconds = seconds;
  _cooldownTimer?.cancel();
  _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
    setState(() {
      _cooldownSeconds--;
      if (_cooldownSeconds <= 0) {
        t.cancel();
        _cooldownTimer = null;
      }
    });
  });
}

// In _submit():
// After auth failure from authController:
_failureCount++;
final delay = _cooldownFor(_failureCount);
if (delay > 0) _startCooldown(delay);

// Submit button enabled condition:
// enabled: _cooldownSeconds <= 0 && authState.status != AuthStatus.authenticating
```

### Pattern 4: Workmanager Background Task (PROD-07)

**What:** Top-level `callbackDispatcher` function runs in an isolate. Cannot use Riverpod. Must directly construct HTTP client and notification plugin.

**Critical constraint:** The isolate has no Flutter widget tree. `NotificationService.instance` may not be initialized. Must call `_localNotifications.initialize()` again inside the callback.

```dart
// Source: [CITED: pub.dev/packages/workmanager README]
// lib/background/background_tasks.dart

const kBackgroundNotifyTask = 'hoomi.background.notify';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName == kBackgroundNotifyTask) {
      await _runExpiryNotifications();
    }
    return true;
  });
}

Future<void> _runExpiryNotifications() async {
  // Re-initialize notifications in isolate
  final plugin = FlutterLocalNotificationsPlugin();
  await plugin.initialize(const InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    iOS: DarwinInitializationSettings(),
  ));

  // Read auth token from secure storage to make API calls
  // Use SharedPreferences for server URL, flutter_secure_storage for token
  // ... query food API with expiringSoon=true, fire notifications
}

// In main() — after WidgetsFlutterBinding.ensureInitialized():
await Workmanager().initialize(callbackDispatcher, isInDebugMode: kDebugMode);
await Workmanager().registerPeriodicTask(
  kBackgroundNotifyTask,
  kBackgroundNotifyTask,
  frequency: const Duration(hours: 24),
  existingWorkPolicy: ExistingWorkPolicy.keep,
);
```

**iOS limitation:** iOS controls when BGTaskScheduler fires — typically ~once per day based on usage patterns. Cannot guarantee exact 24h firing. [CITED: workmanager docs.page/fluttercommunity/flutter_workmanager/quickstart]

**Minimum task frequency:** 15 minutes (Android WorkManager enforced minimum). Daily tasks are safe. [CITED: workmanager changelog]

**iOS setup required:**
- Enable Background Modes capability in Xcode → "Background fetch" + "Background processing"
- Add to `Info.plist`:
```xml
<key>UIBackgroundModes</key>
<array>
  <string>fetch</string>
  <string>processing</string>
</array>
<key>BGTaskSchedulerPermittedIdentifiers</key>
<array>
  <string>hoomi.background.notify</string>
</array>
```

### Pattern 5: Deep Link Handler Extension (PROD-09)

**What:** Extend `_handleDeepLink` in `app.dart` to route `items/{id}`, `locations/{id}`, `shared/{token}`.
**When to use:** Existing `_handleDeepLink` only handles `hoomi://subscription/confirm`. Routes `/items/:id`, `/locations/:id`, `/shared/:token` already exist in `AppRoutes`.

```dart
// Extend _handleDeepLink in lib/app.dart:
Future<void> _handleDeepLink(Uri uri) async {
  printLog('[App] deep link: $uri');
  if (!mounted || uri.scheme != 'hoomi') return;

  final router = ref.read(goRouterProvider);

  switch (uri.host) {
    case 'subscription':
      // ... existing subscription handler
      break;
    case 'items':
      final id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
      if (id != null) router.go(AppRoutes.itemDetail(id));
    case 'locations':
      final id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
      if (id != null) router.go(AppRoutes.locationDetail(id));
    case 'shared':
      final token = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
      if (token != null) router.go('${AppRoutes.sharedView}/$token');
  }
}
```

**Android Manifest — extend existing intent-filter:**
```xml
<!-- Replace the existing hoomi://subscription filter with separate filters
     to avoid SEC-12 regression (narrow host per filter): -->
<intent-filter>
    <action android:name="android.intent.action.VIEW"/>
    <category android:name="android.intent.category.DEFAULT"/>
    <category android:name="android.intent.category.BROWSABLE"/>
    <data android:scheme="hoomi" android:host="items"/>
</intent-filter>
<intent-filter>
    <action android:name="android.intent.action.VIEW"/>
    <category android:name="android.intent.category.DEFAULT"/>
    <category android:name="android.intent.category.BROWSABLE"/>
    <data android:scheme="hoomi" android:host="locations"/>
</intent-filter>
<intent-filter>
    <action android:name="android.intent.action.VIEW"/>
    <category android:name="android.intent.category.DEFAULT"/>
    <category android:name="android.intent.category.BROWSABLE"/>
    <data android:scheme="hoomi" android:host="shared"/>
</intent-filter>
```

**Important:** Keep existing `hoomi://subscription` filter. Add three new filters. Do NOT merge all hosts into one filter (would violate SEC-12 — overly broad handler). [CITED: REQUIREMENTS.md SEC-12]

**iOS Universal Links:** Create `ios/Runner/apple-app-site-association` template. Apple Universal Links require HTTPS server hosting the file at `https://hoomi.app/.well-known/apple-app-site-association`. Since server configuration is out of scope, create the template file only. [ASSUMED — server hosting is a backend team concern]

### Anti-Patterns to Avoid

- **Adding lifecycle observer to `AdaptiveShell` for session timeout:** `AdaptiveShell` only renders after auth. A user backgrounding from the login screen would not trigger timeout correctly. Use `_HoomiAppState` instead.
- **Using Riverpod providers inside `callbackDispatcher`:** The workmanager isolate has no `ProviderScope`. Direct instantiation required for all services.
- **Setting `biometricOnly: true`:** Devices without enrolled biometrics would be permanently locked out of admin. Always use `biometricOnly: false` (allows PIN fallback).
- **Merging all `hoomi://` hosts into one broad intent-filter:** Violates SEC-12 (already implemented). Keep per-host filters.
- **Calling `Workmanager().registerPeriodicTask` without `ExistingWorkPolicy.keep`:** Re-launches would queue duplicate tasks. Always set `ExistingWorkPolicy.keep` or `.replace`.
- **Persisting failure count to SharedPreferences (SEC-19):** Requirement specifies in-memory only (resets on restart). Persisting would create a lockout vector.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Biometric / PIN auth | Custom platform channel | `local_auth` | Device compatibility matrix, Android API level differences, iOS Face ID/Touch ID API changes — all handled by the package |
| Background task scheduling | `Isolate.spawn` + custom timer | `workmanager` | Android Doze mode kills custom isolates; iOS requires BGTaskScheduler registration; WorkManager handles battery optimization exemptions |
| Deep link stream | Manual intent parsing | `app_links` (already present) | Already handles Android intent extras + iOS `application:openURL:options` + cold-start initial link — all edge cases covered |
| Rate-limiting countdown UI | Custom animation widget | `Timer.periodic` + `setState` | Simple enough; a countdown is pure state, not a widget library concern |

**Key insight:** Background task reliability on mobile is platform-controlled. Custom solutions are silently killed by Doze mode (Android) and App Nap (iOS). WorkManager and BGTaskScheduler are the only OS-approved paths.

---

## Common Pitfalls

### Pitfall 1: Session timeout fires when app is already unauthenticated
**What goes wrong:** `_checkSessionTimeout()` calls `logout()` even when the user is on the login screen, causing a redirect loop.
**Why it happens:** `didChangeAppLifecycleState` fires on every resume, including after a manual logout.
**How to avoid:** Guard with `if (authState.status != AuthStatus.authenticated) return;` before the timeout check.
**Warning signs:** Login screen continuously reloads on resume.

### Pitfall 2: `MainActivity` not extended from `FlutterFragmentActivity`
**What goes wrong:** `local_auth` throws `PlatformException: FragmentActivity required` on Android when showing biometric prompt.
**Why it happens:** `local_auth` requires `FragmentActivity` for the biometric dialog overlay.
**How to avoid:** Change `MainActivity` to extend `FlutterFragmentActivity` from `io.flutter.embedding.android`.
**Warning signs:** Biometric prompt crashes immediately on Android physical device.

### Pitfall 3: `callbackDispatcher` not top-level / missing `@pragma`
**What goes wrong:** Background task registered but callback never fires; silent failure.
**Why it happens:** Dart tree-shaker removes the entry point if it lacks `@pragma('vm:entry-point')`, or the function is a closure/method instead of a top-level symbol.
**How to avoid:** `callbackDispatcher` must be: (1) top-level function, (2) annotated `@pragma('vm:entry-point')`, (3) passed to `Workmanager().initialize()` before `runApp()`.
**Warning signs:** Background task registered (no error) but notifications never appear.

### Pitfall 4: Deep link received before auth → navigation to auth-guarded route
**What goes wrong:** Cold-start via `hoomi://items/123` before login navigates to items screen; GoRouter redirect kicks user to login; item id is lost.
**Why it happens:** GoRouter redirect runs on every navigation; if unauthenticated, it overrides the deep link destination.
**How to avoid:** Store pending deep link URI on cold start; after successful auth, consume and navigate. Or let GoRouter redirect to login and rely on the existing `redirect` logic returning the user to their destination — check `AppRoutes.items` is in `_authRequiredPaths` list (line ~1012 in app_router.dart already has this).
**Warning signs:** Deep link from notification opens app to dashboard/login instead of target screen.

### Pitfall 5: Workmanager isolate can't access flutter_secure_storage token
**What goes wrong:** Background task cannot retrieve auth token to make API calls; HTTP 401; no notifications fired.
**Why it happens:** `flutter_secure_storage` on Android uses `EncryptedSharedPreferences` which may require app unlock; isolate may not have access.
**How to avoid:** Consider storing server URL in plain `SharedPreferences` (not sensitive). For auth, either: (a) make the background notification check unauthenticated (if API supports it), or (b) accept that background notifications only work when the device is unlocked (post-Android 11 behavior). Document this limitation in the task implementation.
**Warning signs:** Background task completes `true` but fires no notifications; logcat shows 401 errors.

### Pitfall 6: iOS workmanager requires Xcode capability + plist BGTaskSchedulerPermittedIdentifiers
**What goes wrong:** iOS background task never fires; no error reported.
**Why it happens:** BGTaskScheduler silently ignores tasks whose identifiers are not in `BGTaskSchedulerPermittedIdentifiers` plist array.
**How to avoid:** Add both the plist entry AND enable Background Modes in Xcode capabilities. The task ID in plist must exactly match the string passed to `registerPeriodicTask`.
**Warning signs:** Works on Android, silent on iOS simulator (simulator doesn't run background tasks anyway — must test on real device).

### Pitfall 7: Multiple `hoomi://` hosts in one `<data>` tag (SEC-12 regression)
**What goes wrong:** Adding `android:host="items"` alongside existing `android:host="subscription"` in a single intent-filter creates a broad OR-match, catching any `hoomi://` URI.
**Why it happens:** Multiple `<data>` tags in one `<intent-filter>` are combined multiplicatively, not as separate matchers.
**How to avoid:** One `<intent-filter>` per host. Already established pattern in codebase per SEC-12. [CITED: REQUIREMENTS.md SEC-12]

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| `FlutterActivity` for biometric | `FlutterFragmentActivity` | Required for `local_auth` biometric prompt overlay since Android API 28+ |
| `uni_links` package | `app_links` | Already migrated (app_links already in pubspec); `uni_links` unmaintained |
| `background_fetch` | `workmanager` | `workmanager` 0.9.x uses federated architecture; cross-platform unified API |
| `workmanager` v0.5.x | `workmanager` v0.9.x | Breaking change in v0.6: federated; API mostly same but package structure changed [CITED: pub.dev/packages/workmanager/versions/0.9.0+2/changelog] |

**Deprecated/outdated:**
- `uni_links`: replaced by `app_links` (already done).
- `local_auth` v1.x: federated plugin architecture introduced in v2.x — use `^2.3.0`.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `local_auth` latest stable is `^2.3.x` | Standard Stack | Wrong version constraint may cause pub resolution failure; fix: run `flutter pub add local_auth` to get latest |
| A2 | `workmanager` latest stable is `^0.9.0` | Standard Stack | Wrong version constraint; fix: run `flutter pub add workmanager` |
| A3 | iOS apple-app-site-association is template-only (server hosting out of scope) | Architecture Patterns | If Universal Links are required to pass App Store review, server hosting must be arranged with backend team |
| A4 | Background workmanager task can access SharedPreferences for server URL but may fail to read flutter_secure_storage token | Pitfall 5 | If auth is required for expiry/renewal API calls, background notifications may silently fail; mitigation: design task to handle 401 gracefully |
| A5 | `_HoomiAppState` does not yet implement `WidgetsBindingObserver` | SEC-16 pattern | If it already does (added after codebase scout), merge the lifecycle handling rather than add a second observer |

---

## Open Questions (RESOLVED)

1. **Does the food/subscription expiry API require authentication?**
   - **RESOLVED:** Plan 77-05 reads stored token from `flutter_secure_storage` inside the workmanager isolate and falls back gracefully (skip notification) if token is unavailable. No changes required.

2. **Should `BiometricGate` re-authenticate after the screen is backgrounded?**
   - **RESOLVED:** Authenticate once per widget lifecycle (once per screen open). CONTEXT.md decision: "prompt on init". Re-auth on resume is too much friction for this use case.

3. **`MainActivity.kt` vs `MainActivity.java`**
   - **RESOLVED:** Confirmed Kotlin. File is at `android/app/src/main/kotlin/com/swovo/hoomi/MainActivity.kt`. Plan 77-02 targets this file.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | All tasks | ✓ | ^3.11.3 (pubspec) | — |
| Android SDK | SEC-17, PROD-07, PROD-09 | ✓ (AndroidManifest present) | — | — |
| iOS Xcode project | SEC-17, PROD-07, PROD-09 | ✓ (ios/Runner present) | — | — |
| `local_auth` (pub.dev) | SEC-17 | needs install | ^2.3.x | — |
| `workmanager` (pub.dev) | PROD-07 | needs install | ^0.9.0 | — |

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (SDK) + mocktail ^1.0.5 |
| Config file | none (flutter test convention) |
| Quick run command | `flutter test test/features/auth/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SEC-16 | Timeout fires after 15 min elapsed | unit | `flutter test test/core/session/session_timeout_test.dart` | ❌ Wave 0 |
| SEC-16 | No timeout if user not authenticated | unit | same file | ❌ Wave 0 |
| SEC-17 | `BiometricGate` shows child when `_unavailable=true` | widget | `flutter test test/core/biometric/biometric_gate_test.dart` | ❌ Wave 0 |
| SEC-19 | Cooldown timer fires for 3/5/10 failures | unit | `flutter test test/features/auth/login_rate_limit_test.dart` | ❌ Wave 0 |
| SEC-19 | Submit button disabled during countdown | widget | same file | ❌ Wave 0 |
| PROD-07 | `callbackDispatcher` returns `true` | unit | `flutter test test/background/background_tasks_test.dart` | ❌ Wave 0 |
| PROD-09 | `_handleDeepLink` routes `hoomi://items/123` correctly | unit | `flutter test test/core/deep_link/deep_link_handler_test.dart` | ❌ Wave 0 |
| SEC-18 | `docs/sqlite-encryption-plan.md` exists and contains required sections | manual | file existence check | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/` (relevant test file only)
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `test/core/session/session_timeout_test.dart` — SEC-16 timer logic
- [ ] `test/core/biometric/biometric_gate_test.dart` — SEC-17 graceful degradation
- [ ] `test/features/auth/login_rate_limit_test.dart` — SEC-19 thresholds + countdown
- [ ] `test/background/background_tasks_test.dart` — PROD-07 callback scaffold
- [ ] `test/core/deep_link/deep_link_handler_test.dart` — PROD-09 routing

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | `local_auth` biometric gate (SEC-17); session timeout (SEC-16); rate limiting (SEC-19) |
| V3 Session Management | yes | 15-min inactivity timeout stored in SharedPreferences |
| V4 Access Control | yes | `BiometricGate` guards admin and API key screens |
| V5 Input Validation | no | No new input surfaces in this phase |
| V6 Cryptography | partial | SEC-18 documents PBKDF2 key derivation for future SQLite encryption — not implemented |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Shoulder surfing admin credentials when phone unlocked | Spoofing | Biometric gate (SEC-17) — forces re-auth before revealing sensitive settings |
| Abandoned unlocked session (e.g. lost phone) | Elevation of Privilege | 15-min background timeout (SEC-16) — forces re-auth after inactivity |
| Brute-force login | Tampering | Exponential backoff (SEC-19) — client-side delay; complements server-side rate limiting |
| Unencrypted local DB | Information Disclosure | SEC-18 documents path to `sqlcipher_flutter_libs` — mitigates if local DB is activated |

---

## Sources

### Primary (HIGH confidence)
- [CITED: pub.dev/packages/local_auth] — version, Android/iOS setup, `authenticate()` API
- [CITED: pub.dev/packages/workmanager] — version 0.9.0+2, callbackDispatcher pattern
- [CITED: pub.dev/packages/workmanager/versions/0.9.0+2/changelog] — federated architecture, iOS BGTaskScheduler
- [CITED: docs.page/fluttercommunity/flutter_workmanager/quickstart] — iOS minimum frequency, BGTaskSchedulerPermittedIdentifiers
- [CITED: REQUIREMENTS.md SEC-12] — narrow intent-filter requirement already implemented
- Codebase read (lib/app.dart, lib/main.dart, lib/core/routing/app_router.dart, lib/features/auth/auth_controller.dart, lib/core/notifications/notification_service.dart, android/app/src/main/AndroidManifest.xml, ios/Runner/Info.plist)

### Secondary (MEDIUM confidence)
- [WebSearch: local_auth biometric Android USE_BIOMETRIC FlutterFragmentActivity] — confirms FlutterFragmentActivity requirement
- [WebSearch: workmanager Flutter callbackDispatcher @pragma top-level] — confirms entry point annotation requirement
- [WebSearch: app_links GoRouter integration pattern] — confirms stream-based integration with router.go()

### Tertiary (LOW confidence)
- None — all critical claims have primary or secondary sources.

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — confirmed on pub.dev; existing packages verified in pubspec.yaml
- Architecture: HIGH — based on direct codebase read; existing patterns (WidgetsBindingObserver, GoRouter) verified
- Pitfalls: MEDIUM-HIGH — FlutterFragmentActivity and @pragma requirements verified from official docs; isolate constraints from workmanager changelog
- SEC-18 doc content: MEDIUM — PBKDF2 key derivation is standard practice [ASSUMED] for PBKDF2 specifics

**Research date:** 2026-06-14
**Valid until:** 2026-07-14 (stable ecosystem; local_auth and workmanager APIs rarely break)
