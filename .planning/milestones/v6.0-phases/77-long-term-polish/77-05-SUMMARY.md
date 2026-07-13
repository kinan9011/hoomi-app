---
phase: 77-long-term-polish
plan: "05"
subsystem: background-tasks
tags: [workmanager, notifications, background, isolate, pantry, subscription]
dependency_graph:
  requires: ["77-02"]
  provides: [background-expiry-notifications, workmanager-isolate]
  affects: [lib/main.dart, lib/background/background_tasks.dart, ios/Runner/Info.plist]
tech_stack:
  added: [workmanager ^0.9.0]
  patterns: [background-isolate, direct-instantiation-without-riverpod, flutter_local_notifications-v22-named-params]
key_files:
  created:
    - lib/background/background_tasks.dart
  modified:
    - pubspec.yaml
    - pubspec.lock
    - lib/main.dart
    - ios/Runner/Info.plist
decisions:
  - "Used ExistingPeriodicWorkPolicy.keep (not ExistingWorkPolicy) — workmanager 0.9 uses separate enum for periodic tasks"
  - "Removed deprecated isInDebugMode param from Workmanager().initialize() — workmanager 0.9 deprecates it"
  - "flutter_local_notifications v22 uses named params: initialize(settings:), show(id:, title:, body:, notificationDetails:)"
  - "Food items fetched with expiringSoon=true query param (supported by FoodItemQuery), filtered client-side to ≤3 days"
  - "Subscription detail from /api/v1/users/self/subscription, renewsAt field, filtered client-side to ≤7 days"
  - "Auth token key 'auth_token' (Env.keyAuthToken), server URL key 'custom_server_url' (Env.keyCustomServerUrl)"
metrics:
  duration: "~15 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  tasks_total: 2
  files_created: 1
  files_modified: 4
---

# Phase 77 Plan 05: Background Notifications via Workmanager (PROD-07) Summary

**One-liner:** Daily background isolate using workmanager fires local notifications for pantry items expiring ≤3 days and subscriptions renewing ≤7 days, re-initializing flutter_local_notifications directly without Riverpod.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add workmanager to pubspec.yaml and update iOS Info.plist | 5c77dce | pubspec.yaml, pubspec.lock, ios/Runner/Info.plist |
| 2 | Create callbackDispatcher and register periodic task in main() | 3c16c1e | lib/background/background_tasks.dart, lib/main.dart |

## What Was Built

**`lib/background/background_tasks.dart`** — background isolate entry point:
- `callbackDispatcher` top-level function annotated `@pragma('vm:entry-point')` — required for tree-shaker survival
- `kBackgroundNotifyTask = 'hoomi.background.notify'` constant — matches Info.plist and main.dart registration
- `_runExpiryNotifications()` — full isolate-safe notification pipeline:
  1. Re-initializes `FlutterLocalNotificationsPlugin` directly (no Riverpod)
  2. Reads auth token from `FlutterSecureStorage(key: 'auth_token')` — returns early if null/empty
  3. Reads server URL from `SharedPreferences(key: 'custom_server_url')`, falls back to `https://hoomi-backend.kinan.me`
  4. Instantiates `Dio` directly with `Authorization: Bearer $token` header
  5. GET `/api/v1/food/items?expiringSoon=true&pageSize=50` → fires "Pantry Alert" for items expiring within 3 days
  6. GET `/api/v1/users/self/subscription` → fires "Subscription Renewal" if `renewsAt` within 7 days
  7. 401/403 caught silently; all exceptions swallowed; always `return true`

**`lib/main.dart`** — Workmanager initialization before runApp():
- `Workmanager().initialize(callbackDispatcher)` after `WidgetsFlutterBinding.ensureInitialized()`
- `registerPeriodicTask(kBackgroundNotifyTask, kBackgroundNotifyTask, frequency: Duration(hours: 24), existingWorkPolicy: ExistingPeriodicWorkPolicy.keep)`

**`ios/Runner/Info.plist`** — added:
- `BGTaskSchedulerPermittedIdentifiers` array with `hoomi.background.notify`
- `UIBackgroundModes` array with `fetch` and `processing`

## Deviations from Plan

**1. [Rule 1 - Bug] API mismatch: flutter_local_notifications v22 uses named params**
- Found during: Task 2 flutter analyze
- Issue: Plan examples used positional args (`plugin.show(id, title, body, details)`) but v22 requires named params (`show(id:, title:, body:, notificationDetails:)`) and `initialize(settings:)`
- Fix: Updated all `show()` and `initialize()` calls to named params
- Files modified: lib/background/background_tasks.dart
- Commit: 3c16c1e

**2. [Rule 1 - Bug] API mismatch: ExistingWorkPolicy vs ExistingPeriodicWorkPolicy**
- Found during: Task 2 flutter analyze
- Issue: Plan specified `ExistingWorkPolicy.keep` but workmanager 0.9 uses a separate `ExistingPeriodicWorkPolicy` enum for periodic tasks
- Fix: Changed to `ExistingPeriodicWorkPolicy.keep`
- Files modified: lib/main.dart
- Commit: 3c16c1e

**3. [Rule 1 - Bug] Deprecated isInDebugMode param removed**
- Found during: Task 2 flutter analyze
- Issue: `isInDebugMode: kDebugMode` produces deprecation warning in workmanager 0.9
- Fix: Removed the param; `Workmanager().initialize(callbackDispatcher)` only
- Files modified: lib/main.dart
- Commit: 3c16c1e

## User Setup Required

iOS background task scheduling requires Xcode capability configuration that Flutter CLI cannot do:

1. Open `ios/Runner.xcworkspace` in Xcode
2. Select Runner target → Signing & Capabilities
3. Click "+ Capability" → Background Modes
4. Check both **"Background fetch"** and **"Background processing"**

The `Info.plist` entries (`BGTaskSchedulerPermittedIdentifiers`, `UIBackgroundModes`) are already added — the Xcode capability toggle is the only remaining step.

## Threat Mitigations Applied

| Threat ID | Mitigation |
|-----------|-----------|
| T-77-05-01 | Auth token read from flutter_secure_storage; early return if null; never logged |
| T-77-05-02 | ExistingPeriodicWorkPolicy.keep prevents duplicate task registration on every restart |

## Known Stubs

None — all data sources are wired to live API endpoints.

## Threat Flags

None — no new network endpoints or trust boundaries introduced beyond the plan's threat model.

## Self-Check: PASSED

- [x] lib/background/background_tasks.dart exists
- [x] lib/main.dart contains `Workmanager().initialize(callbackDispatcher)`
- [x] ios/Runner/Info.plist contains BGTaskSchedulerPermittedIdentifiers
- [x] pubspec.yaml contains workmanager: ^0.9.0
- [x] Commit 5c77dce exists (Task 1)
- [x] Commit 3c16c1e exists (Task 2)
- [x] `flutter analyze` — zero errors on both files
