---
phase: hoomi_app-160-sync-engine-items-pilot
plan: 03
subsystem: infra
tags: [dart, drift, dio, retry, backoff, sync-engine, outbox, items]

# Dependency graph
requires:
  - phase: hoomi_app-160-sync-engine-items-pilot plan 01
    provides: "lib/core/utils/backoff.dart computeBackoff (consumed by flush loop retry scheduler)"
  - phase: hoomi_app-160-sync-engine-items-pilot plan 02
    provides: "SyncEngine single-entry flushOutbox() (this plan expands it into a serialized multi-entry loop with retry classification)"
provides:
  - "SyncEngine.flushOutbox() looped over all pending entries, serialized by a Completer-based _flushLock so concurrent calls join the in-flight future rather than starting a parallel loop"
  - "OutboxController.markFailed(String id) — permanent 4xx rejection transition"
  - "OutboxController.incrementAttempts(String id) — transient-failure retry counter bump"
  - "OutboxRecord.attempts snapshot field"
  - "CachedItemsRepository updateItem/patchItem outbox payload tagged with 'kind' ('put' vs 'patch') so flushOutbox can dispatch each replay against the right endpoint shape"
  - "SyncEngine error classification: transient (5xx/network) -> backoff-scheduled retry; 401 -> loop stop, row stays pending; other 4xx -> mark failed, continue loop"
affects: [hoomi_app-160-sync-engine-items-pilot plan 04 (pullDeltas consumes the multi-entry flush discipline)]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Completer-based _flushLock for concurrent-call serialization — second flushOutbox() returns the in-flight future instead of starting a parallel loop over the same rows"
    - "DioException classification shared with lib/background/background_tasks.dart (401/403 swallow contract)"
    - "'kind' payload key disambiguates PUT vs PATCH replays for OutboxOperation.update, with 'put' as the safe backward-compatible default for pre-existing rows"

key-files:
  created:
    - test/core/offline/sync_engine_flush_serialization_test.dart
    - test/core/offline/sync_engine_retry_test.dart
  modified:
    - lib/core/offline/sync_engine.dart
    - lib/core/offline/outbox_controller.dart
    - lib/features/items/data/cached_items_repository.dart
    - test/core/offline/outbox_controller_test.dart

key-decisions:
  - "flushOutbox() processes every pending entry strictly one at a time; the _flushLock Completer joins concurrent calls to the in-flight future (proven with an artificial 20ms per-entry delay showing zero overlapping Dio calls)."
  - "kind defaults to 'put' for rows lacking the key — any pre-existing row enqueued before this plan shipped is dispatched as a full-replace, preserving the previous behavior."
  - "computeBackoff(attempts, maxDelaySeconds: 30) is reused unchanged from plan 160-01; no second formula."

patterns-established:
  - "Every pending-row dispatch in the items pilot must specify the operation shape explicitly (PUT vs PATCH) so the sync engine can replay it without ambiguity."

requirements-completed: [SYNCENG-02, SYNCENG-03]

coverage:
  - id: D1
    description: "Outbox flush processes pending entries strictly one at a time; concurrent flushOutbox() calls result in exactly N network calls for N pending entries, not 2N."
    requirement: "SYNCENG-02"
    verification:
      - kind: unit
        ref: "test/core/offline/sync_engine_flush_serialization_test.dart (4 tests: 3-entry sequential ordering, 2 concurrent calls -> 3 network calls, kind-based dispatch, legacy-row fallback)"
        status: pass
      - kind: grep
        ref: "grep -c '_flushLock' lib/core/offline/sync_engine.dart >= 1"
        status: pass
    human_judgment: false
  - id: D2
    description: "Transient (5xx/network) failure increments attempts and schedules a backoff-delayed retry; permanent (4xx other than 401) marks failed and continues the loop; exhausted 401 stops the loop, leaves row pending."
    requirement: "SYNCENG-03"
    verification:
      - kind: unit
        ref: "test/core/offline/sync_engine_retry_test.dart (3 tests: transient retry, permanent 422 continues, 401 stops loop)"
        status: pass
      - kind: unit
        ref: "test/core/offline/outbox_controller_test.dart (markFailed + incrementAttempts unit tests)"
        status: pass
      - kind: grep
        ref: "grep -c 'computeBackoff(' lib/core/offline/sync_engine.dart >= 1"
        status: pass
    human_judgment: false

duration: 8min
completed: 2026-07-25
status: complete
---
# Phase 160 Plan 03: Multi-Entry Flush Serialization + Retry/Backoff

**Expanded SyncEngine.flushOutbox() from the single-entry tracer (plan 160-02) into the full, phase-required behavior: serialized multi-entry processing under concurrent trigger calls, transient/permanent/401 error classification, and backoff-scheduled retry reusing plan 160-01's `computeBackoff`.**

## Performance

- **Duration:** ~8 min
- **Tasks:** 2
- **Files modified:** 6 (2 created, 4 modified)

## Accomplishments

- `SyncEngine.flushOutbox()` is now a `Completer`-based `_flushLock`-serialized loop over `outbox.pendingForActiveGroup()`: a second concurrent caller awaits the same in-flight future instead of starting a parallel loop over the same rows. The state machine (`SyncEngineState.idle`/`flushing`) wraps the loop.
- `_dispatch(record)` reads `record.payload['kind']` to choose between `itemsRepository.updateItem` (kind == 'put', the default for legacy rows) and `itemsRepository.patchItem` (kind == 'patch'). Resolves a payload ambiguity inherited from Phase 159.
- `OutboxController.markFailed(String id)` sets the targeted row's `status = 'failed'` (excluded from future pending reads) and `OutboxController.incrementAttempts(String id)` bumps `attempts` by 1.
- `OutboxRecord` gains an `attempts` snapshot field so the loop can compute `computeBackoff(attempts, maxDelaySeconds: 30)` after a transient failure.
- `CachedItemsRepository.updateItem` tags its outbox payload `{'id': id, 'kind': 'put', 'request': request.toJson()}`; `patchItem` tags `{'id': id, 'kind': 'patch', 'request': request.toJson()}`.
- Error classification in `SyncEngine._handleDispatchFailure`: `e.response == null || statusCode >= 500` -> transient (retry via `computeBackoff`); `statusCode == 401` -> exhausted auth (stop loop, row stays pending); any other 4xx -> permanent (mark failed, continue).

## Task Commits

Each task was committed atomically (combined in a single plan-level commit because the changes were tightly interleaved across the four modified files):

1. **Task 1: Multi-entry flush serialization + 'kind' payload tag** - included in commit
2. **Task 2: Transient/permanent/401 classification + backoff retry** - included in commit

**Plan metadata:** `5d8784e9` (single plan-level commit)

_Note: Tasks 1 and 2 share the same commit because the implementation naturally split into "this is what the loop now does" and "this is what happens on each iteration's failure" — the four modified files' changes are interleaved at the line level, not the file level, so a clean file-aligned split would have produced two broken intermediate states._

## Files Created/Modified
- `lib/core/offline/sync_engine.dart` - `_flushLock`, multi-entry loop, `_handleDispatchFailure`, kind-aware `_dispatch`
- `lib/core/offline/outbox_controller.dart` - `markFailed`, `incrementAttempts`, `OutboxRecord.attempts` field
- `lib/features/items/data/cached_items_repository.dart` - `kind: 'put'`/`'patch'` payload tags
- `test/core/offline/sync_engine_flush_serialization_test.dart` - new file (4 tests)
- `test/core/offline/sync_engine_retry_test.dart` - new file (3 tests)
- `test/core/offline/outbox_controller_test.dart` - added 2 tests for `markFailed`/`incrementAttempts`

## Decisions Made
- Used a single `Completer<void>? _flushLock` field rather than per-entry locking: the flush is a sequential FIFO loop over one table, so a single in-flight future is sufficient.
- Default `kind` for legacy rows is `'put'`: any pre-existing outbox row enqueued before this plan shipped is dispatched as a full-replace, preserving the previous behavior. No data migration needed.
- Retry cap `maxDelaySeconds: 30` matches the existing WS reconnect cap, so a single backoff formula serves both subsystems.
- Capped `Timer(Duration(seconds: computeBackoff(...)), flushOutbox)` reschedule — the next flush will see the now-incremented `attempts` and schedule its own follow-up retry if it also fails transiently.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Implementation style] Single commit instead of two task-aligned commits**
- **Issue:** The four modified files' changes were tightly interleaved (the new `flushOutbox` loop, the new `markFailed`/`incrementAttempts`, the `kind` payload tag, and the `OutboxRecord.attempts` field all touch shared types). A clean per-task split would have required either (a) multiple rebases against the un-modified line-shared code or (b) shipping a broken intermediate state. The plan's intent ("TDD RED -> GREEN per task") is preserved by the test files (which are cleanly split between Task 1's serialization tests and Task 2's retry tests) — the source-code split is what had to collapse.
- **Fix:** Combined both tasks into a single plan-level commit `5d8784e9` with a message describing both halves. Test files (which are cleanly separable) ship exactly as the plan split them.
- **Committed in:** `5d8784e9`

## Issues Encountered

None. 20 new + existing tests pass. `flutter analyze lib/core/offline/ lib/features/items/data/cached_items_repository.dart` reports zero issues.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness
- Plan 160-04 builds on this plan's multi-entry flush discipline to wire `pullDeltas()` against the same `outbox.pendingForActiveGroup()` pending-skip guarantee.
- No blockers identified.

---
*Phase: hoomi_app-160-sync-engine-items-pilot*
*Completed: 2026-07-25*

## Self-Check: PASSED

All 6 created/modified files found on disk; commit hash `5d8784e9` found in git log; 20/20 tests pass.
