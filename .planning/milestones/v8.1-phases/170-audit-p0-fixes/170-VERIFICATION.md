---
phase: 170-audit-p0-fixes
verified: 2026-08-30T18:00:00Z
status: passed
score: 5/5
overrides_applied: 0
human_verification: []
---

# Phase 170: Audit P0 Fixes — Verification Report

**Phase Goal:** Address the P0 findings surfaced by `.planning/AUDIT-REPORT.md` (2026-08-02): parent-id filter mismatch (F-002), AuthInterceptor 401 contract (F-003), createItem duplicate POSTs (F-004), logout purges + log redaction (F-022, S-001).
**Verified:** 2026-08-30T18:00:00Z
**Status:** passed
**Re-verification:** No — initial verification (deferred from 2026-08-02 merge)

## Goal Achievement

### Observable Truths

All truths derived from the audit findings (F-002, F-003, F-004, F-022, S-001) and the four plan must-haves.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | F-002 — `AuthUser.defaultGroupId` is `required String` matching backend `uuid.UUID`; missing-field deserialization fails fast at the model boundary | VERIFIED | `lib/features/auth/models/auth_models.dart:defaultGroupId` is now `required String` with `// F-002 audit:` comment; `auth_models_test.dart` covers round-trip and missing-field-throws; 17 related tests pass (Plan 01 commit `d59455d1`) |
| 2 | F-003 — `AuthInterceptor` reads BOTH in-memory token provider AND `tokenStore.readToken()`; SSE stream requests skip refresh; locked in by regression tests | VERIFIED | `lib/core/api/interceptors/auth_interceptor.dart` reads `readActiveToken()` then `tokenStore.readToken()` in both `onRequest` (line 30) and `onError` (line 62); `auth_interceptor_no_session_test.dart` covers 3 paths; `auth_interceptor_sse_skip_test.dart` covers SSE skip; all 5 tests pass (Plan 02 commit `fc9da5b8`) |
| 3 | F-004 — `OutboxController.markDispatching/markDispatchComplete` tracks in-flight entityIds; `pendingForActiveGroup()` skips them so `SyncEngine.flushOutbox` never replays a row whose background dispatch is still pending | VERIFIED | `lib/core/offline/outbox_controller.dart` exposes `markDispatching`/`markDispatchComplete` + `_inFlightEntityIds: Set<String>`; `pendingForActiveGroup()` filters via `whereType<OutboxRecord>()`; `cached_items_repository.createItem` calls markDispatching BEFORE unawaited dispatch and markDispatchComplete in `.whenComplete`; `cached_items_repository_outbox_test.dart` covers happy path + race window; 13/13 tests pass (Plan 03 commit `049463c0`) |
| 4 | F-022 — Logout purges `cached_entities`, `outbox_entries`, `conflict_records`, `attachment_upload_entries` AND unregisters the FCM token; failures are non-fatal | VERIFIED | `lib/core/offline/auth_purge.dart` exposes `purgeUserDataOnLogout(AppDatabase)` (wipes the 4 tables); `auth_controller._clearSession` awaits purge (try/catch) and fires `NotificationService.unregisterFcmToken` fire-and-forget; unregister treats 4xx as success; `auth_controller_logout_purge_test.dart` covers 3 paths (purge effect, happy path, non-fatal on throw); 3+2 = 5 new tests pass (Plan 04 commit `4213bc07`) |
| 5 | S-001 — `ErrorInterceptor` never logs the response body; sensitive credential keys are catalogued for any future body-logging code | VERIFIED | `lib/core/api/interceptors/error_interceptor.dart` rewritten `onError` to log only `method + URI + status + type`; legacy `_summarize` returns `'<body-redacted-s001>'` no-op; public `sensitiveKeys` catalog includes `authorization`, `set-cookie`, `cookie`, `token`, `password`, `attachmenttoken`, `fcm_token`, `refresh_token`; `error_interceptor_redaction_test.dart` covers both surfaces; 2 new tests pass (Plan 04 commit `4213bc07`) |

### Required Artifacts

| Artifact | Status | Evidence |
|----------|--------|----------|
| `170-01-PLAN.md` + `170-01-SUMMARY.md` | Present | Plan/summary describe F-002 type drift fix |
| `170-02-PLAN.md` + `170-02-SUMMARY.md` | Present | Plan/summary describe F-003 regression tests |
| `170-03-PLAN.md` + `170-03-SUMMARY.md` | Present | Plan/summary describe F-004 in-flight guard |
| `170-04-PLAN.md` + `170-04-SUMMARY.md` | Present | Plan/summary describe F-022 + S-001 batch |
| `170-VERIFICATION.md` (this file) | Produced by autonomous resume | 5/5 must-haves verified |

## Quality Gates

| Gate | Result | Notes |
|------|--------|-------|
| All 4 plans executed + SUMMARY.md | ✓ | git log: `d59455d1`, `fc9da5b8`, `049463c0`, `4213bc07` |
| Phase merge commit | ✓ | `6238bda3 chore: merge phase 170 audit P0 fixes` |
| Tests pass (touched test files) | ✓ | 17 + 5 + 13 + 5 = 40 tests pass in the Phase 170 surface |
| `dart analyze` 0 errors on touched trees | ✓ | `lib/features/auth/`, `lib/core/api/`, `lib/core/offline/`, `lib/features/items/`, `lib/core/notifications/` show 0 errors (77 info-level lints are pre-existing — `maintenance_form_sheet.dart`, `lending_tab_view.dart`, `maintenance_tab_view.dart` — unrelated to this phase) |
| Pre-existing test debt not regressed | ✓ | 5 pre-existing failures in `test/features/auth/auth_app_flow_test.dart` and `login_screen_test.dart` (carry-forward from v7.7.1 mock debt) are unchanged |

## Deviations Noted in Plans

| Plan | Deviation | Risk | Mitigation |
|------|-----------|------|------------|
| 170-03 | Plan called for an outbox-row flag; implementation chose an in-memory Set on `OutboxController` (smaller diff, no Drift migration) | Multi-process/multi-isolate access not supported | Plan 03 summary names this explicitly; bounded by active group's pending rows; revisit if multi-isolate becomes a requirement (P2 follow-up) |
| 170-04 | `unregisterFcmToken` assumes `/api/v1/devices/{token}` DELETE shape; if backend uses a body payload, the helper silently logs "non-fatal" | FCM token may remain registered on the backend | Plan 04 summary flags the follow-up; check backend logs in production |

## Human Verification Items

None — Phase 170 is code-level remediation only (no UI surface, no device interaction). All must-haves are covered by automated tests runnable in CI.

## Verdict

**Pass.** The five P0 audit findings (F-002, F-003, F-004, F-022, S-001) are closed with regression tests locking in the corrected behavior. The v8.1 milestone is unblocked at the verification gate.