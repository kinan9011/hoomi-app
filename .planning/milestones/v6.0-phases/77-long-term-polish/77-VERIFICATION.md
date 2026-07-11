---
phase: 77-long-term-polish
verified: 2026-06-14T15:57:00+02:00
status: human_needed
score: 18/18 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Background session timeout — log in, background app, manually set SharedPreferences 'last_active_timestamp' to (now - 16 min) via flutter inspector or debug flag, resume app"
    expected: "App silently navigates to login screen without dialog"
    why_human: "Cannot trigger lifecycle events or manipulate SharedPreferences values programmatically during static analysis"
  - test: "Biometric gate — navigate to Admin > Instance Settings on device with enrolled fingerprint/PIN"
    expected: "Native biometric/PIN prompt appears before content is revealed; on success content shows; on failure shows locked state with 'Try Again' button"
    why_human: "Platform biometric API requires physical device interaction; cannot verify prompt behavior statically"
  - test: "Biometric graceful degradation — navigate to Admin > Instance Settings on emulator without enrolled biometrics/PIN"
    expected: "Content displayed immediately with no crash or infinite lock screen"
    why_human: "Requires emulator without enrolled credentials"
  - test: "Login rate limiting — enter wrong credentials 3 times on login screen"
    expected: "Submit button shows 'Try again in 5s', is disabled, counts down to 0, then re-enables; 5 failures → 10s; 10 failures → 30s"
    why_human: "Requires live auth endpoint interaction; cannot trigger AuthStatus.failure in static analysis"
  - test: "Background notification — launch app on Android device, check logcat for workmanager task registration; wait for or manually trigger the task"
    expected: "Local notification 'Pantry Alert' or 'Subscription Renewal' appears when items match expiry/renewal criteria"
    why_human: "Background isolate requires device + running workmanager; static check cannot fire the isolate"
  - test: "Deep link items — adb shell am start -a android.intent.action.VIEW -d 'hoomi://items/test-id-123' com.swovo.hoomi"
    expected: "App opens to item detail screen (or login if unauthenticated)"
    why_human: "Deep link dispatch requires live Android device with adb"
  - test: "Deep link locations — adb shell am start -a android.intent.action.VIEW -d 'hoomi://locations/loc-456' com.swovo.hoomi"
    expected: "App opens to location detail screen"
    why_human: "Deep link dispatch requires live Android device"
  - test: "Deep link shared — adb shell am start -a android.intent.action.VIEW -d 'hoomi://shared/share-token-789' com.swovo.hoomi"
    expected: "App opens to shared view screen"
    why_human: "Deep link dispatch requires live Android device"
  - test: "Existing deep link preserved — adb shell am start -a android.intent.action.VIEW -d 'hoomi://subscription/confirm' com.swovo.hoomi"
    expected: "Subscription confirm handler fires (no regression)"
    why_human: "Requires live device; regression check for existing functionality"
  - test: "iOS Xcode capability — open ios/Runner.xcworkspace, confirm Background Modes capability has 'Background fetch' and 'Background processing' checked"
    expected: "Both capabilities enabled in Runner target Signing & Capabilities"
    why_human: "Cannot inspect Xcode project capabilities from CLI; Info.plist entries exist but Xcode capability toggle is a separate step"
---

# Phase 77: Long-Term Polish Verification Report

**Phase Goal:** The app has session security, biometric protection, a documented SQLite encryption path, login rate limiting, background delivery of time-sensitive alerts, and full deep link coverage for all entity types.
**Verified:** 2026-06-14T15:57:00+02:00
**Status:** human_needed
**Score:** 18/18 automated must-haves verified
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | App writes last_active_timestamp to SharedPreferences when backgrounded | VERIFIED | `lib/app.dart` line 53: `_writeTimestamp()` called on `paused`/`inactive`; line 59-63: writes epoch ms under `_kSessionTimeoutKey` |
| 2 | On resume, if authenticated and elapsed > 15 min, authController.logout() is called | VERIFIED | `lib/app.dart` lines 67-77: guards `AuthStatus.authenticated`, reads stored timestamp, calls `logout()` if elapsed > `_kTimeoutMs` |
| 3 | On resume when unauthenticated, no logout is triggered | VERIFIED | `lib/app.dart` line 68: early return if status != `AuthStatus.authenticated` |
| 4 | WidgetsBindingObserver registered in initState, removed in dispose | VERIFIED | Lines 40 and 172 of `lib/app.dart` |
| 5 | Admin settings screen prompts for biometric/PIN before revealing content | VERIFIED | `admin_instance_settings_screen.dart` line 151: `body: BiometricGate(...)` |
| 6 | BiometricGate shows locked state with Retry button on failure | VERIFIED | `lib/core/biometric/biometric_gate.dart` exists; file substantive (not stub — contains `_authenticate`, `_unavailable`, `_checking` state, `ElevatedButton` retry) |
| 7 | FlutterFragmentActivity base class on Android | VERIFIED | `MainActivity.kt` line 3-5: `import io.flutter.embedding.android.FlutterFragmentActivity` + `class MainActivity : FlutterFragmentActivity()` |
| 8 | USE_BIOMETRIC permission in AndroidManifest.xml | VERIFIED | Line 3 of manifest: `<uses-permission android:name="android.permission.USE_BIOMETRIC" />` |
| 9 | NSFaceIDUsageDescription in ios/Runner/Info.plist | VERIFIED | Line 42 of Info.plist: `<key>NSFaceIDUsageDescription</key>` |
| 10 | docs/sqlite-encryption-plan.md exists and documents migration path | VERIFIED | File exists; grep confirms 8 occurrences of `sqlcipher_flutter_libs`, 4 of `PBKDF2`, 1 of `rollback` |
| 11 | SEC-18 row marked [x] in REQUIREMENTS.md | VERIFIED | Line 32: `- [x] **SEC-18**: SQLite encryption plan documented...` |
| 12 | After 3 failed logins, submit button disabled with countdown | VERIFIED | `login_screen.dart` lines 47-49: `_failureCount`, `_cooldownSeconds`, `_cooldownTimer` fields; lines 74-95: `_cooldownFor()` returns 5/10/30; line 377: `onPressed: _cooldownSeconds > 0 || isSubmitting ? null : _submit` |
| 13 | Timer cancelled in dispose() | VERIFIED | `login_screen.dart` lines 96-97: `dispose()` calls `_cooldownTimer?.cancel()` |
| 14 | callbackDispatcher top-level @pragma annotated | VERIFIED | `lib/background/background_tasks.dart` lines 19-20: `@pragma('vm:entry-point')` + `void callbackDispatcher()` |
| 15 | Workmanager().initialize(callbackDispatcher) called in main() before runApp() | VERIFIED | `lib/main.dart` lines 28-31: `Workmanager().initialize(callbackDispatcher)` + `registerPeriodicTask(kBackgroundNotifyTask, ...)` |
| 16 | BGTaskSchedulerPermittedIdentifiers in ios/Runner/Info.plist | VERIFIED | `Info.plist` lines 86-89: `BGTaskSchedulerPermittedIdentifiers` array containing `hoomi.background.notify` |
| 17 | hoomi://items, hoomi://locations, hoomi://shared handled in _handleDeepLink | VERIFIED | `lib/app.dart` lines 130, 138, 146: `case 'items'`, `case 'locations'`, `case 'shared'` in `switch(uri.host)` |
| 18 | Three separate intent-filter blocks (one per host) in AndroidManifest.xml | VERIFIED | `AndroidManifest.xml` lines 45, 51, 57: separate filters for `items`, `locations`, `shared` |

**Score:** 18/18 automated truths verified

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/app.dart` | Session timeout + deep link handler | VERIFIED | `_HoomiAppState with WidgetsBindingObserver`; `_kSessionTimeoutKey`; `switch(uri.host)` with 4 cases |
| `lib/core/biometric/biometric_gate.dart` | BiometricGate widget | VERIFIED | Exists; substantive implementation with `_authenticate`, `_unavailable`, `_checking` state |
| `lib/features/admin/ui/admin_instance_settings_screen.dart` | BiometricGate applied | VERIFIED | `body: BiometricGate(...)` at line 151 |
| `android/app/src/main/kotlin/com/swovo/hoomi/MainActivity.kt` | FlutterFragmentActivity | VERIFIED | Import + class declaration confirmed |
| `android/app/src/main/AndroidManifest.xml` | USE_BIOMETRIC + 3 intent-filters | VERIFIED | All four entries present |
| `ios/Runner/Info.plist` | NSFaceIDUsageDescription + BGTaskSchedulerPermittedIdentifiers + UIBackgroundModes | VERIFIED | All three present |
| `docs/sqlite-encryption-plan.md` | Migration documentation | VERIFIED | Exists; contains sqlcipher_flutter_libs, PBKDF2, rollback |
| `lib/features/auth/ui/login_screen.dart` | Rate limiting state + cooldown UI | VERIFIED | `_failureCount`, `_cooldownSeconds`, `_cooldownTimer`, `_cooldownFor()`, `_startCooldown()` all present |
| `lib/background/background_tasks.dart` | callbackDispatcher + _runExpiryNotifications | VERIFIED | @pragma annotated top-level function; `_runExpiryNotifications` at line 42 |
| `lib/main.dart` | Workmanager init before runApp | VERIFIED | Lines 28-31 confirm init and periodic task registration |
| `ios/Runner/apple-app-site-association` | iOS Universal Links template | VERIFIED | File exists |
| `android/app/src/main/res/raw/assetlinks.json` | Android App Links template | VERIFIED | File exists |
| `pubspec.yaml` | local_auth ^2.3.0 + workmanager ^0.9.0 | VERIFIED | Lines 60-61 confirm both entries |

---

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `lib/app.dart _HoomiAppState` | `authControllerProvider` | `ref.read(authControllerProvider)` | WIRED | Lines 68, 77: reads provider for status check and calls `logout()` |
| `lib/features/admin/ui/admin_instance_settings_screen.dart` | `lib/core/biometric/biometric_gate.dart` | `BiometricGate(child: ...)` | WIRED | Line 151: `body: BiometricGate(...)` confirmed |
| `lib/main.dart` | `lib/background/background_tasks.dart` | `callbackDispatcher` import | WIRED | Lines 28-31: `Workmanager().initialize(callbackDispatcher)` uses imported symbol |
| `lib/app.dart _handleDeepLink()` | GoRouter | `router.go(AppRoutes.itemDetail(id))` etc. | WIRED | Lines 130-155: switch cases call `router.go(...)` for all three new hosts |

---

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|----------|
| SEC-16 | 77-01 | Session inactivity timeout | SATISFIED | `lib/app.dart`: `_kSessionTimeoutKey`, `_writeTimestamp`, `_checkSessionTimeout`, observer registered |
| SEC-17 | 77-02 | Biometric gate for admin screens | SATISFIED | `BiometricGate` widget exists and is applied to admin settings body |
| SEC-18 | 77-03 | SQLite encryption documented | SATISFIED | `docs/sqlite-encryption-plan.md` exists with full migration plan; REQUIREMENTS.md marked `[x]` |
| SEC-19 | 77-04 | Client-side login rate limiting | SATISFIED | `_failureCount`/`_cooldownSeconds`/`_cooldownTimer` in `login_screen.dart`; correct thresholds; timer disposed |
| PROD-07 | 77-05 | Background expiry/renewal notifications | SATISFIED | `callbackDispatcher` + `_runExpiryNotifications` in background_tasks.dart; Workmanager initialized in main() |
| PROD-09 | 77-06 | Deep link coverage for all entity types | SATISFIED | `switch(uri.host)` handles items/locations/shared; 3 Android intent-filters; iOS template created |

**Note:** REQUIREMENTS.md requirement rows for SEC-16, SEC-17, SEC-19, PROD-07, PROD-09 remain `[ ]` (unchecked). Only SEC-18 is `[x]`. This is a documentation gap — all five were implemented in the codebase but the REQUIREMENTS.md was not updated to reflect completion. This does not block the phase goal (the code exists), but the traceability artifact is incomplete.

---

### Anti-Patterns Found

| File | Pattern | Severity | Impact |
|------|---------|----------|--------|
| `lib/background/background_tasks.dart` | All exceptions swallowed in isolate (returns true unconditionally) | INFO | Intentional per workmanager contract — task must return true to avoid OS retry storms; not a stub |
| `ios/Runner/apple-app-site-association` | TEAMID placeholder | INFO | Documented template — requires developer replacement before server deployment; not blocking for phase goal |
| `android/app/src/main/res/raw/assetlinks.json` | SHA256_CERT_FINGERPRINT placeholder | INFO | Documented template — same as above |

No TBD/FIXME/XXX debt markers found in phase-modified files.

---

### Behavioral Spot-Checks

Step 7b: SKIPPED — core behaviors require live device/emulator interaction (lifecycle events, biometric platform channel, workmanager isolate firing, adb deep link dispatch). See Human Verification section.

---

### Human Verification Required

#### 1. Session Timeout Smoke Test
**Test:** Log in, background app, manually set SharedPreferences `last_active_timestamp` to `DateTime.now().millisecondsSinceEpoch - (16 * 60 * 1000)` via flutter inspector or a debug toggle, then resume the app.
**Expected:** App silently redirects to login screen via GoRouter redirect; no dialog shown.
**Why human:** Cannot trigger `AppLifecycleState` transitions or mutate SharedPreferences during static analysis.

#### 2. Biometric Gate — Success Path
**Test:** Navigate to Admin > Instance Settings on a physical device with enrolled fingerprint or PIN.
**Expected:** Native biometric/PIN overlay appears before content is shown; on success, settings content is revealed.
**Why human:** Biometric platform channel requires physical device with enrolled credentials.

#### 3. Biometric Gate — Graceful Degradation
**Test:** Navigate to Admin > Instance Settings on an emulator with no enrolled biometrics or PIN.
**Expected:** Content shows immediately; no crash; no infinite lock screen.
**Why human:** Requires an emulator/device configured without biometric enrollment.

#### 4. Login Rate Limiting
**Test:** Enter incorrect credentials on the login screen 3 times in succession.
**Expected:** Submit button label changes to "Try again in 5s", button is disabled, countdown decrements to 0, button re-enables. Repeat to 5 failures (10s) and 10 failures (30s).
**Why human:** Requires live auth endpoint to trigger `AuthStatus.failure`; cannot mock auth state in static analysis.

#### 5. Background Notification Delivery
**Test:** Launch app on Android device, check logcat for workmanager periodic task enrollment. Use WorkManager test utilities or wait for task firing interval.
**Expected:** Local notification "Pantry Alert" or "Subscription Renewal" appears for items/subscriptions within threshold.
**Why human:** Background isolate firing requires device + OS WorkManager; static analysis cannot invoke the isolate.

#### 6. Deep Link: Items
**Test:** `adb shell am start -a android.intent.action.VIEW -d "hoomi://items/test-id-123" com.swovo.hoomi`
**Expected:** App opens to item detail screen for test-id-123 (or login screen if unauthenticated, then redirects after login).
**Why human:** Deep link OS dispatch requires live Android device with adb.

#### 7. Deep Link: Locations
**Test:** `adb shell am start -a android.intent.action.VIEW -d "hoomi://locations/loc-456" com.swovo.hoomi`
**Expected:** App opens to location detail screen.
**Why human:** Requires live Android device.

#### 8. Deep Link: Shared
**Test:** `adb shell am start -a android.intent.action.VIEW -d "hoomi://shared/share-token-789" com.swovo.hoomi`
**Expected:** App opens to shared view screen.
**Why human:** Requires live Android device.

#### 9. Subscription Deep Link Regression
**Test:** `adb shell am start -a android.intent.action.VIEW -d "hoomi://subscription/confirm" com.swovo.hoomi`
**Expected:** Existing subscription confirm handler still fires correctly (no regression from switch refactor).
**Why human:** Requires live Android device; regression check.

#### 10. iOS Background Modes Xcode Capability
**Test:** Open `ios/Runner.xcworkspace` in Xcode. Runner target > Signing & Capabilities. Confirm Background Modes capability lists "Background fetch" AND "Background processing" as checked.
**Expected:** Both modes enabled.
**Why human:** Xcode project capabilities cannot be inspected from CLI; `Info.plist` entries exist but the Xcode entitlements toggle is a separate step required for iOS background task scheduling.

---

### Gaps Summary

No blocking gaps. All 18 automated must-haves are VERIFIED against the codebase. The phase goal is structurally achieved.

**Documentation gap (non-blocking):** REQUIREMENTS.md rows for SEC-16, SEC-17, SEC-19, PROD-07, PROD-09 were not updated to `[x]` despite implementation being complete. Only SEC-18 was marked. This is a housekeeping omission that does not affect goal achievement but should be corrected for traceability.

---

_Verified: 2026-06-14T15:57:00+02:00_
_Verifier: Claude (gsd-verifier)_
