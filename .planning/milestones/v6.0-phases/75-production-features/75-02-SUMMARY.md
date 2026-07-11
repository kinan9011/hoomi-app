---
phase: 75-production-features
plan: 75-02
subsystem: notifications
tags: [fcm, push-notifications, firebase-messaging, flutter-local-notifications, riverpod]
dependency_graph:
  requires: [75-01]
  provides: [NotificationService, notificationServiceProvider]
  affects: [lib/main.dart, lib/features/auth/auth_controller.dart]
tech_stack:
  added: [firebase_messaging ^16.3.0, flutter_local_notifications ^22.0.0]
  patterns: [singleton service, Riverpod provider, fire-and-forget unawaited, SharedPreferences flag]
key_files:
  created:
    - lib/core/notifications/notification_service.dart
    - test/core/notifications/notification_service_test.dart
  modified:
    - pubspec.yaml
    - android/app/src/main/AndroidManifest.xml
    - lib/main.dart
    - lib/features/auth/auth_controller.dart
decisions:
  - "flutter_local_notifications v22 uses named parameters for initialize(settings:) and show(id:title:body:notificationDetails:) — positional API removed"
  - "registerFcmToken() accepts Dio? (nullable) to allow graceful no-op in tests without a real Dio instance"
  - "requestPermissionIfNeeded() writes the SharedPreferences flag even when Firebase throws, preventing repeated dialog attempts in non-Firebase builds"
metrics:
  duration: 3m 24s
  completed: 2026-06-14T09:38:44Z
  tasks_completed: 3
  files_modified: 6
---

# Phase 75 Plan 02: FCM Push Notifications — Summary

## One-liner

FCM push notifications with flutter_local_notifications foreground display, @pragma background handler, first-launch-only permission, and post-login token registration to /api/v1/devices/register.

## What was built

- **NotificationService** (`lib/core/notifications/notification_service.dart`): singleton with:
  - `init()` — registers background handler, creates Android channel, listens to foreground stream, reads initial message (terminated state). Fully try/catch guarded.
  - `requestPermissionIfNeeded()` — checks `fcm_permission_asked` SharedPreferences key; requests FCM permission once; idempotent.
  - `registerFcmToken(Dio?)` — POSTs `{fcm_token, platform}` to `/api/v1/devices/register` via the passed authenticated Dio; fire-and-forget.
  - `_firebaseMessagingBackgroundHandler` top-level function with `@pragma('vm:entry-point')`.
  - `notificationServiceProvider` Riverpod `Provider<NotificationService>`.
- **main.dart**: `NotificationService.instance.init()` and `requestPermissionIfNeeded()` called after the Firebase/analytics guard, before runApp.
- **auth_controller.dart**: `unawaited(NotificationService.instance.registerFcmToken(read(dioProvider)))` after `logEvent('login')` in `_completeAuthenticatedSession()`.
- **AndroidManifest.xml**: `com.google.firebase.messaging.default_notification_channel_id` = `hoomi_general` inside `<application>`.
- **Tests**: 5 unit tests covering singleton identity, idempotency of init/permission, graceful no-op without Firebase, and registerFcmToken null-Dio guard.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| Task 1 | a0dd81f | feat(75-02): add firebase_messaging + flutter_local_notifications; Android channel metadata |
| Task 2 RED | bcbb4f0 | test(75-02): add failing test for NotificationService |
| Task 2 GREEN | f6e5aee | feat(75-02): implement NotificationService with FCM foreground/background/terminated handling |
| Task 3 | 5796fcf | feat(75-02): wire NotificationService into main.dart and auth_controller |

## Verification Results

- `firebase_messaging: ^16.3.0` in pubspec.yaml — confirmed
- `flutter_local_notifications: ^22.0.0` in pubspec.yaml — confirmed
- `hoomi_general` channel metadata in AndroidManifest.xml — confirmed
- `_firebaseMessagingBackgroundHandler` top-level with `@pragma('vm:entry-point')` — confirmed
- `grep registerFcmToken lib/features/auth/auth_controller.dart` — match at line 309
- `grep 'NotificationService.*init' lib/main.dart` — match at line 52
- `flutter test test/core/notifications/notification_service_test.dart` — 5/5 passed
- `flutter analyze lib/` — 0 errors (110 pre-existing info/warning items, none new)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] flutter_local_notifications v22 named-parameter API**
- **Found during:** Task 2 GREEN (test compilation error)
- **Issue:** Plan's action specified positional call `_localNotifications.initialize(initSettings)` and `_localNotifications.show(id, title, body, details)` — v22.0.1 changed both to named parameters only
- **Fix:** Changed to `initialize(settings: initSettings)` and `show(id:, title:, body:, notificationDetails:)`
- **Files modified:** `lib/core/notifications/notification_service.dart`
- **Commit:** f6e5aee

**2. [Rule 2 - Missing] registerFcmToken accepts nullable Dio**
- **Found during:** Task 2 (test design)
- **Issue:** Plan specified `registerFcmToken(Dio dio)` with non-nullable Dio, but tests cannot construct a real Dio without a server — causes compile error in test context
- **Fix:** Changed signature to `registerFcmToken(Dio? dio)` with early return when null; logs and returns gracefully
- **Files modified:** `lib/core/notifications/notification_service.dart`, `test/core/notifications/notification_service_test.dart`
- **Commit:** f6e5aee

## Known Stubs

None — all three FCM delivery states are handled; token registration is wired to real backend endpoint; permission flag persists across restarts.

## Threat Surface Scan

| Flag | File | Description |
|------|------|-------------|
| T-75-02-01 (mitigated) | lib/core/notifications/notification_service.dart | FCM token POST over authenticated Dio — AuthInterceptor carries Bearer token |
| T-75-02-02 (mitigated) | lib/core/notifications/notification_service.dart | @pragma('vm:entry-point') on background handler prevents tree-shaking |
| T-75-02-03 (mitigated) | lib/core/notifications/notification_service.dart | try/catch in init() and requestPermissionIfNeeded() — failures logged, never surface to user |

No new unplanned trust boundaries introduced.

## Self-Check: PASSED

- `lib/core/notifications/notification_service.dart` — exists
- `test/core/notifications/notification_service_test.dart` — exists
- Commits a0dd81f, bcbb4f0, f6e5aee, 5796fcf — all present in git log
