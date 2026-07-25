---
phase: hoomi_app-164-offline-ux-polish-attachment-sync
plan: 05
subsystem: background-sync
tags: [flutter, workmanager, dio, riverpod, attachments, best-effort, offline-override]

# Dependency graph
requires:
  - phase: hoomi_app-164-offline-ux-polish-attachment-sync
    provides: AttachmentController facade, AttachmentUploadQueue, AttachmentUploadWorker (164-04)
  - phase: hoomi_app-160-sync-engine-items-pilot
    provides: runSyncPull isolate-bound dispatcher pattern and existing kBackgroundSyncPullTask
provides:
  - "Extended kBackgroundSyncPullTask that drains the attachment upload queue after every cache pull"
  - "Top-level runAttachmentResume({Dio, AppDatabase, int groupId}) that re-uses the same Dio and honors force-offline / auth / group gates"
  - "Best-effort contract: returns true regardless of outcome so WorkManager never reschedules as a failed task"
affects: [offline-ux, sync-diagnostics, attachment-uploads, background-sync]

# Tech tracking
tech-stack:
  added: []
  patterns: [defense-in-depth gate checks, best-effort background task, isolate-instantiated controller facade without Riverpod]

key-files:
  created:
    - test/background/background_tasks_attachment_resume_test.dart
  modified:
    - lib/background/background_tasks.dart

decisions:
  - "runAttachmentResume reads force-offline / auth / group state itself even though _runSyncPull already gates the same way — the resume function is independently callable, and the duplicate check costs at most three pref reads per tick."
  - "AttachmentController is instantiated directly inside the background isolate (no Riverpod ProviderScope available); the activeGroupId closure receives the groupId hash that _runSyncPull already resolved, and the session-id closure returns null because no foreground session is in scope."
  - "All resume errors are caught and logged via dart:developer; the function returns true on every code path so the WorkManager contract is satisfied."

patterns-established:
  - "Background isolates can drive the same AttachmentController API surface that the foreground uses, by constructing the controller's deps inline with the bare Dio the isolate already authenticates."
  - "FlutterSecureStorage.setMockInitialValues + SharedPreferences.setMockInitialValues are the canonical pair for testing background-task gate checks without faking the constructor."

requirements-completed: [OFFUX-05]

# Metrics
duration: 22min
completed: 2026-07-25
---
# Phase 164 Plan 05: Background Attachment Resume Summary

**The existing WorkManager sync-pull task now drains the durable attachment upload queue after every cache pull, with defense-in-depth gate checks for force-offline / missing auth / no active group and a best-effort return contract.**

## Performance

- **Duration:** 22 min
- **Started:** 2026-07-25T16:35:00Z
- **Completed:** 2026-07-25T16:57:00Z
- **Tasks:** 1 implementation task plus 2 verification iterations on the test (imports + typed Dio response)
- **Files modified:** 2 (1 source + 1 test)

## Accomplishments

- Added `runAttachmentResume({required Dio dio, required AppDatabase db, required int groupId})` in `lib/background/background_tasks.dart`. The function mirrors the existing `runSyncPull` shape — it accepts the Dio/AppDatabase/groupId already constructed by `_runSyncPull` and instantiates `AttachmentUploadQueue` + `DioAttachmentUploadTransport` + `AttachmentUploadWorker` + `AttachmentController` directly (no Riverpod).
- Extended `_runSyncPull` to call `runAttachmentResume(dio: dio, db: db, groupId: groupId)` immediately after the cache pull resolves. No new scheduler or task type was registered.
- Implemented defense-in-depth gate checks (force-offline override, missing `auth_token`, `groupId <= 0`) inside `runAttachmentResume` so the function is safe to call from anywhere; all three paths return `true` without touching the queue or the network.
- Wrapped the resume body in `try/catch` with `dart:developer.log` so transient transport failures or schema errors never propagate. The function returns `true` on every code path, satisfying the WorkManager best-effort contract (D-16).
- Added six tests covering: force-offline bail-out, missing-auth bail-out, no-active-group bail-out, normal-path drain through the production Dio transport, best-effort return on worker errors, and persisted `updatedAt`/`lastError` for the foreground diagnostics UI.

## Task Commits

1. **Task 1: Implement background attachment resume + tests** - `888be073` (feat)

## Files Created/Modified

- `lib/background/background_tasks.dart` - Imports for `dart:developer`, `attachment_controller`, `attachment_upload_queue`, `attachment_upload_worker`; new top-level `runAttachmentResume`; `_runSyncPull` calls it after `runSyncPull`.
- `test/background/background_tasks_attachment_resume_test.dart` - Six test cases exercising every gate path, the normal drain path, the best-effort-on-error contract, and the persisted-diagnostics contract against an in-memory `AppDatabase`.

## Decisions Made

- Resumed the same Dio instance built by `_runSyncPull` rather than constructing a new one. This guarantees the resume call uses the same base URL, auth header, and connect/receive timeouts as the pull, and prevents a redundant secure-storage read.
- Used `FlutterSecureStorage.setMockInitialValues` (a `@visibleForTesting` static) to drive the missing-auth / present-auth tests. This swaps the `FlutterSecureStoragePlatform` singleton for an in-memory implementation, so the production `const FlutterSecureStorage()` in `runAttachmentResume` reads the mock directly — no fake constructor or DI plumbing required.
- Read the force-offline override twice (once in `_runSyncPull`, once in `runAttachmentResume`) intentionally. The pull wrapper exits early when force-offline is active, so in normal operation the resume's own check is a single pref read — cheap insurance that lets the resume function stand alone for future direct callers.
- Made `groupId <= 0` a hard bail in the resume path even though the wrapper resolves `groupId` from a non-empty persisted string via `groupIdHash`. The wrapper can hand `groupId == 0` if the hash collides on a synthetic test value; the resume guard makes that path safe without re-deriving the hash.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Restored `dart:async` import removed during cleanup**
- **Found during:** Test compilation
- **Issue:** `_RecordingTransport` used `FutureOr` in its signature; after dropping the class I removed `dart:async` from the imports but kept `mocktail`'s `any<RequestOptions>()` etc. unrelated. The first compile failure was actually a missing `Value` import from `drift/drift.dart` rather than `dart:async`, so the cleanup iteration replaced the unused `dart:async` with the required `drift/drift.dart` (show Value) import.
- **Fix:** Added `import 'package:drift/drift.dart' show Value;` to the test file.
- **Files modified:** `test/background/background_tasks_attachment_resume_test.dart`
- **Verification:** Targeted test suite re-ran green.

**2. [Rule 1 - Bug] Dio mock returned `Response<dynamic>` but the transport calls `post<void>`**
- **Found during:** Targeted test run
- **Issue:** `DioAttachmentUploadTransport.upload` calls `_dio.post<void>(...)`. The first mock used `Response<dynamic>`; mocktail's typed matchers rejected the cast at runtime, surfacing as `type 'Null' is not a subtype of type 'Future<Response<void>>'` and tripping the worker's `markFailed` path with the lastError above.
- **Fix:** Switched the stub to `Response<void>` and the matcher to `dio.post<void>(...)` so the typed call matches.
- **Files modified:** `test/background/background_tasks_attachment_resume_test.dart`
- **Verification:** All six test cases pass; the row in the normal-path test reaches `status: 'completed'` with `uploadedOffset == 10`.

---

**Total deviations:** 2 auto-fixed (2 Rule 1)
**Impact on plan:** Both fixes were required to get the production code path actually exercised by the new test. No architectural scope was added or removed.

## Issues Encountered

- None that required follow-up. The previous phase's deferred `ExternalFilament.externalId` build-runner error and the pre-existing `sqlite3` analyzer warning in `migrations_test.dart` are unchanged and remain out of scope.

## Known Stubs

None. The Dio transport used in tests is the production `DioAttachmentUploadTransport`; only its outbound `post` is mocked via mocktail to keep the test deterministic.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| threat_flag: authenticated-upload | `lib/background/background_tasks.dart` | `runAttachmentResume` re-uses the bearer-authenticated Dio built by `_runSyncPull` and posts via `DioAttachmentUploadTransport`; no new unauthenticated route or credential storage is introduced. |

## Verification

- `flutter test test/background/background_tasks_attachment_resume_test.dart` — passed, 6 tests.
- `flutter test test/background/` — passed, 9 tests (3 sync-pull + 6 resume).
- `flutter test test/core/offline/` — passed, 130 tests (full offline suite, confirms no regression in 164-04 attachment queue / worker tests).
- `flutter analyze lib/background/background_tasks.dart test/background/background_tasks_attachment_resume_test.dart` — passed, no issues.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plan 164-06 (network/dead-network bounds) can rely on `runAttachmentResume`'s error suppression; an upload that fails inside the background isolate will not crash the WorkManager tick.
- Diagnostics plans can read `attachment_upload_entries.updatedAt` and `attachment_upload_entries.lastError` after a background tick without depending on Riverpod in the isolate.
- `deferred-items.md` was not updated by this plan — no new deferred items.

---
*Phase: hoomi_app-164-offline-ux-polish-attachment-sync*
*Completed: 2026-07-25*

## Self-Check: PASSED

- `lib/background/background_tasks.dart` contains `runAttachmentResume` and the `_runSyncPull` extension.
- `test/background/background_tasks_attachment_resume_test.dart` exists with six test cases.
- Task commit `888be073` is present in git history.
- All targeted and adjacent tests pass; analyzer is clean for the modified files.
