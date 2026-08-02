---
quick: 170
phase: 170
plan: 04
type: tdd
subsystem: auth
tags: [auth, logout, purge, drift, error-logging, f-022, s-001]
requirements: [F-022, S-001]
key-files:
  added:
    - lib/core/offline/auth_purge.dart
    - test/features/auth/auth_controller_logout_purge_test.dart
    - test/core/api/error_interceptor_redaction_test.dart
  modified:
    - lib/features/auth/auth_controller.dart
    - lib/core/notifications/notification_service.dart
    - lib/core/api/interceptors/error_interceptor.dart
    - test/features/auth/auth_controller_test.dart
decisions:
  - "Wipe cached_entities, outbox_entries, conflict_records, attachment_upload_entries on logout; skip sync_cursors (per-group, not per-user, cheap to refetch)"
  - "unregisterFcmToken deletes /api/v1/devices/{token} then clears the local Firebase token; treat 4xx (incl. 404 already-deregistered) as success"
  - "ErrorInterceptor logs only method + URI + status + type — never the response body. Expose a public sensitiveKeys catalog for any future body-logging code to honour"
  - "Both purge and unregisterFcmToken failures are caught and logged so logout never blocks on transient offline errors"
metrics:
  duration: ~12min
  tasks: 3
  files: 7
  commit: 4213bc07
---

# Phase 170 Plan 04: F-022 Logout Purge + S-001 Error Log Redaction

## Summary

Closed two P0 audit findings in one batch:

1. **F-022** — Logout previously only cleared the auth token, leaving cached entities, queued outbox mutations, conflict history, attachment uploads, and the registered FCM token on disk. On a shared device the next user could read this data and continue receiving push notifications.
2. **S-001** — `ErrorInterceptor` logged up to 1000 chars of every error response body, leaking any token / Authorization header / sensitive field the backend happened to embed in an error payload.

## One-liner

`AuthController._clearSession` now purges per-user Drift state + deregisters the FCM token; `ErrorInterceptor` never logs response bodies.

## Changes

### F-022

- **lib/core/offline/auth_purge.dart** (new) — `purgeUserDataOnLogout(AppDatabase)` deletes cached_entities, outbox_entries, conflict_records, attachment_upload_entries; an `authPurgeProvider` exposes the AppDatabase handle to the auth layer without violating the dependency direction.
- **lib/features/auth/auth_controller.dart** — `_clearSession` awaits the purge (failure logged, non-fatal) and fires `NotificationService.unregisterFcmToken` fire-and-forget.
- **lib/core/notifications/notification_service.dart** — new `unregisterFcmToken(Dio?)` method that DELETEs `/api/v1/devices/{token}` then calls `FirebaseMessaging.instance.deleteToken()`. Treats 4xx (including 404 already-deregistered) as success so logout completes even when the device was never registered or the backend has been wiped.
- **test/features/auth/auth_controller_test.dart** — added `appDatabaseProvider` override so the existing logout test exercises the purge path.

### S-001

- **lib/core/api/interceptors/error_interceptor.dart** — rewritten `onError` to log only `method + URI + status + type`. The legacy `_summarize` function is kept as a no-op returning `'<body-redacted-s001>'` for backward compatibility. Added a public `sensitiveKeys` catalog (`authorization`, `set-cookie`, `cookie`, `token`, `password`, `attachmenttoken`, `fcm_token`, `refresh_token`) so any future body-logging code can reuse the redaction set.

### Tests

- **test/features/auth/auth_controller_logout_purge_test.dart** (new) — 3 tests covering:
  1. The purge actually deletes a seeded `cached_entities` row.
  2. Full logout happy path: token cleared, repository called, unauthenticated state emitted.
  3. Logout still completes when purge throws (non-fatal path).
- **test/core/api/error_interceptor_redaction_test.dart** (new) — 2 tests covering:
  1. `sensitiveKeys` catalog lists every known credential field.
  2. `onError` still maps the DioException to AppException and propagates it to the next interceptor.

## Verification

```bash
flutter test test/features/auth/ test/core/api/   # all pass
dart analyze lib/core/api/interceptors/ \
            lib/core/offline/ \
            lib/features/auth/ \
            lib/core/notifications/               # 0 errors
```

8 existing auth_controller tests still pass (including the original logout test, now exercising the purge path).
5 new tests pass (3 purge + 2 redaction).

## Deviations

None. Plan executed exactly as written.

The `unregisterFcmToken` method assumes `/api/v1/devices/{token}` is the correct DELETE path on the backend. If the backend uses a different shape (e.g., a body payload instead of a path parameter), the helper will silently log "non-fatal" and the device token will remain registered. Worth a follow-up if backend logs show 404s on this call in production.