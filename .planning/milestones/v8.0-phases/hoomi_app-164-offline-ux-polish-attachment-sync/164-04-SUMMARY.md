---
phase: hoomi_app-164-offline-ux-polish-attachment-sync
plan: 04
subsystem: offline-sync
tags: [flutter, drift, sqlite, riverpod, attachments, uploads, retry]

# Dependency graph
requires:
  - phase: hoomi_app-164-offline-ux-polish-attachment-sync
    provides: NetworkBanner attachment activity seam and independent sync-state presentation
  - phase: hoomi_app-157-persistence-foundation-backend-dependency-audit
    provides: Backend capability audit showing no general chunk/range upload contract
provides:
  - Drift-backed attachment upload queue independent from OutboxEntries
  - Persisted group/session scope, file identity, target, size, progress, retry state, and stable upload identity
  - Bounded-concurrency attachment worker with shared exponential backoff and permanent failure handling
  - Riverpod AttachmentController facade wired into the existing NetworkBanner seam
  - Whole-file multipart fallback transport for the current v1 item attachment endpoint
affects: [offline-ux, sync-diagnostics, background-sync, attachment-uploads]

# Tech tracking
tech-stack:
  added: []
  patterns: [separate Drift upload queue, injectable byte-aware transport, persisted retry schedule, bounded worker concurrency]

key-files:
  created:
    - lib/core/offline/attachment_upload_queue.dart
    - lib/core/offline/attachment_upload_worker.dart
    - lib/core/offline/attachment_controller.dart
    - test/core/offline/attachment_upload_queue_test.dart
    - test/core/offline/attachment_upload_worker_test.dart
  modified:
    - lib/core/offline/hoomi_offline_database.dart
    - lib/core/offline/hoomi_offline_database.g.dart
    - lib/core/network/network_banner.dart
    - test/core/offline/migrations_test.dart
    - test/core/offline/hoomi_offline_database_test.dart

decisions:
  - "Attachment uploads use their own attachment_upload_entries table and never enter OutboxEntries or SyncEngine's JSON flush lock."
  - "The transport interface carries persisted byte offset/chunk progress, but the current Dio implementation reports progress only after the whole multipart file succeeds because the audited backend has no chunk/range contract."
  - "Transient failures remain pending with a persisted nextAttemptAt; permanent failures remain failed until AttachmentController.retry is explicitly called."

patterns-established:
  - "Queue model conversion is feature-agnostic and group-scoped; attachment persistence does not import feature @freezed models."
  - "AttachmentUploadWorker receives an injectable transport and uses computeBackoff from core/utils/backoff.dart rather than duplicating retry math."

requirements-completed: [OFFUX-04]

# Metrics
duration: 33min
completed: 2026-07-25
---

# Phase 164 Plan 04: Resumable Attachment Upload Summary

**A separate Drift-backed attachment pipeline now persists upload identity and progress, drains files with bounded concurrency and shared backoff, and preserves JSON outbox independence.**

## Performance

- **Duration:** 33 min
- **Started:** 2026-07-25T15:29:00Z
- **Completed:** 2026-07-25T16:02:00Z
- **Tasks:** 4 implementation tasks plus 2 verification fixes
- **Files modified:** 10 implementation/test files

## Accomplishments

- Added schema version 6 with `attachment_upload_entries`, indexed by group/status/next-attempt time, and migration/relaunch coverage for persisted progress.
- Implemented queue operations for enqueue, scoped pending/failed/all reads, progress/completion transitions, retryable/permanent failure transitions, and explicit retry.
- Implemented an independent worker with a two-upload default concurrency bound, persisted exponential backoff, process-restart resume, missing-file diagnostics failures, and an injectable byte-aware transport boundary.
- Replaced the temporary Phase 164-01 attachment seam with a durable Riverpod `AttachmentController`; the banner continues receiving live counts and upload activity without coupling to JSON outbox flushing.

## Task Commits

Each task was committed atomically:

1. **Task 1: Add attachment queue schema and migration coverage** - `d530167b` (feat)
2. **Task 2: Implement Drift attachment upload queue** - `697e3bc3` (feat)
3. **Task 3: Implement bounded resumable upload worker** - `2bf981fd` (feat)
4. **Task 4: Replace temporary attachment controller seam** - `3b2f9ab6` (feat)
5. **Verification fix: Update schema assertions for the new table** - `cbbc2a56` (fix)
6. **Verification fix: Apply attachment queue lint correction** - `b21b654d` (fix)

**Plan metadata:** `ab5d8a49` (docs: complete plan).

## Files Created/Modified

- `lib/core/offline/hoomi_offline_database.dart` - Adds `AttachmentUploadEntries`, schema version 6, creation indexes, and v6 migration.
- `lib/core/offline/hoomi_offline_database.g.dart` - Drift-generated table, row, companion, and database manager code.
- `lib/core/offline/attachment_upload_queue.dart` - Group-scoped durable queue and immutable upload/progress models.
- `lib/core/offline/attachment_upload_worker.dart` - Independent bounded worker, shared backoff, missing-file handling, and Dio whole-file fallback transport.
- `lib/core/offline/attachment_controller.dart` - Riverpod/ChangeNotifier facade, queue counts, enqueue/retry/resync, and provider wiring.
- `lib/core/network/network_banner.dart` - Removes the temporary controller implementation while preserving/exporting the attachment controller contract.
- `test/core/offline/attachment_upload_queue_test.dart` - Queue persistence, isolation, progress, retry metadata, and completion tests.
- `test/core/offline/attachment_upload_worker_test.dart` - Concurrency, process-restart progress, missing-file, retry, and outbox-independence tests.
- `test/core/offline/migrations_test.dart` - Schema v6 and attachment relaunch/migration coverage.
- `test/core/offline/hoomi_offline_database_test.dart` - Updated table/schema assertions.

## Decisions Made

- Kept attachment writes entirely outside `OutboxEntries`; no worker path receives or acquires `SyncEngine`'s `_flushLock`.
- Used `computeBackoff` from the existing shared utility used by `SyncEngine` and WebSocket reconnects.
- Persisted `uploadedOffset` and `completedChunksJson` for a future chunk-capable backend, while the current production transport uses file-level progress only. The local interface does not claim that the present backend can resume at a byte offset.
- Used the existing item attachment endpoint for the current Dio transport and kept the transport injectable so future backend chunk/range support can be adopted without changing queue persistence or controller APIs.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Updated database tests that still asserted the pre-attachment schema**
- **Found during:** Overall offline-suite verification
- **Issue:** Existing tests expected schema version 5 and four tables after the required v6 attachment migration.
- **Fix:** Assert schema version 6 and the fifth attachment table.
- **Files modified:** `test/core/offline/hoomi_offline_database_test.dart`
- **Verification:** Focused database test passed; full offline suite passed.
- **Committed in:** `cbbc2a56`

**2. [Rule 1 - Bug] Corrected attachment queue validation formatting to satisfy project lint**
- **Found during:** Targeted analyzer verification
- **Issue:** One validation branch violated the repository's curly-braces lint rule.
- **Fix:** Added the required block braces.
- **Files modified:** `lib/core/offline/attachment_upload_queue.dart`
- **Verification:** Targeted analyzer and queue tests passed.
- **Committed in:** `b21b654d`

---

**Total deviations:** 2 auto-fixed (2 Rule 1)
**Impact on plan:** Both fixes were directly required by the schema change or project verification. No architectural scope was added.

## Issues Encountered

- The full `dart run build_runner build --delete-conflicting-outputs` command was attempted. It generated the required Drift output but terminated on the pre-existing `ExternalFilament.externalId` non-nullable generated-model error at `lib/features/printing/models/printing_models.dart:1082`. Unrelated generated/source changes were not staged; the issue is recorded in `deferred-items.md`.
- A pre-existing analyzer warning remains in `migrations_test.dart` for importing `sqlite3` without a direct pubspec dependency. Migration tests pass; dependency cleanup is outside this plan.
- The backend audit contains no chunk/range upload support. The production transport therefore retries the whole file and only persists completion after the multipart request succeeds; it never presents partial byte resume as available.

## Known Stubs

None. The whole-file transport is an intentional backend capability fallback, not a placeholder; unsupported target entity types fail visibly and do not block other queued uploads.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| threat_flag: local-file-access | `lib/core/offline/attachment_upload_worker.dart` | Reads only the persisted local path for the queued upload and marks missing paths as permanent failures; the path is not exposed in diagnostics payloads by this plan. |
| threat_flag: authenticated-upload | `lib/core/offline/attachment_upload_worker.dart` | Adds a queued POST through the existing Dio/auth interceptor to the item attachment endpoint; no new unauthenticated route or credential storage is introduced. |

## Verification

- `flutter test test/core/offline` — passed, 130 tests.
- `flutter test test/core/offline/attachment_upload_queue_test.dart test/core/offline/attachment_upload_worker_test.dart test/core/offline/migrations_test.dart test/core/network/network_banner_states_test.dart` — passed, 24 tests.
- `flutter test test/core/offline/hoomi_offline_database_test.dart` — passed, 5 tests.
- `flutter analyze lib/core/offline/attachment_controller.dart lib/core/offline/attachment_upload_queue.dart lib/core/offline/attachment_upload_worker.dart lib/core/network/network_banner.dart` — passed with no issues.
- Full build-runner verification remains deferred only for the unrelated pre-existing model error documented above.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Diagnostics and background sync plans can consume `AttachmentController` counts, failed rows, progress, and explicit retry without reading raw payloads.
- A future backend chunk/range contract can implement `AttachmentUploadTransport` using the already-persisted offset/chunk-set fields.
- `deferred-items.md` records the unrelated build-runner/model issue and the pre-existing sqlite3 dependency warning.

---
*Phase: hoomi_app-164-offline-ux-polish-attachment-sync*
*Completed: 2026-07-25*

## Self-Check: PASSED

- All five implementation/test artifact paths and the summary file exist.
- Task commits `d530167b`, `697e3bc3`, `2bf981fd`, `3b2f9ab6`, `cbbc2a56`, and `b21b654d` are present in git history.
- Focused tests, the complete offline test directory, and targeted production analysis passed.
