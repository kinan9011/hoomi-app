---
phase: hoomi_app-160-sync-engine-items-pilot
plan: 02
subsystem: infra
tags: [dart, riverpod, drift, offline-sync, outbox, items]

# Dependency graph
requires:
  - phase: hoomi_app-159-client-ids-outbox-items-pilot
    provides: "OutboxController (enqueue/pendingForActiveGroup), CachedItemsRepository dual-dispatch mutation paths"
  - phase: hoomi_app-160-sync-engine-items-pilot plan 01
    provides: "lib/core/utils/backoff.dart computeBackoff (reserved for plan 160-03's retry scheduler, not consumed here)"
provides:
  - "SyncEngine class (lib/core/offline/sync_engine.dart): flushOutbox(), pullDeltas() (stub), flushThenPull(), handleConnectivityChange(), dispose(), SyncEngineState enum via ValueNotifier"
  - "syncEngineProvider (lib/core/offline/sync_engine_provider.dart): plain, non-autoDispose Provider<SyncEngine> wired to onlineStatusProvider, kept alive via AdaptiveShell"
  - "OutboxController.markSynced(String id): flips a single outbox row's status to 'synced'"
  - "CachedItemsRepository create/update/patch/deleteItem now call outbox.markSynced() on their existing direct-dispatch success path"
affects: [hoomi_app-160-sync-engine-items-pilot plan 03 (multi-entry flush lock + retry/backoff), plan 04 (pullDeltas real implementation), plan 05 (background task wiring)]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "SyncEngine depends on the raw ItemsRepository directly, never CachedItemsRepository, so replaying an outbox entry can never re-trigger another outbox enqueue."
    - "ValueNotifier-based lifecycle state (SyncEngineState: idle/flushing/pulling/error) mirrors WebSocketService.connectionState's existing pattern."
    - "Plain (non-autoDispose) Provider kept alive by a single ref.watch(...) in AdaptiveShell.build(), the same pattern already used for printingSpoolEventListenerProvider."

key-files:
  created:
    - lib/core/offline/sync_engine.dart
    - lib/core/offline/sync_engine_provider.dart
    - test/core/offline/sync_engine_reconnect_test.dart
  modified:
    - lib/core/offline/outbox_controller.dart
    - lib/features/items/data/cached_items_repository.dart
    - lib/core/routing/adaptive_shell.dart
    - test/core/offline/outbox_controller_test.dart
    - test/features/items/cached_items_repository_outbox_test.dart

key-decisions:
  - "flushOutbox() in this plan dispatches only the single oldest pending entry per call (one entry, one Dio call, one status transition) — matching the plan's explicit tracer scope. The full multi-entry loop plus Completer-based _flushLock serialization (SYNCENG-02) is deferred to plan 160-03, per this plan's objective text explicitly excluding 'multi-entry serialization proof under simulated load' from its scope."
  - "OutboxController.markSynced was implemented during Task 1 (not Task 2 as the plan's task split suggested) because SyncEngine.flushOutbox()'s own action text calls outbox.markSynced(record.id), making it a compile-time and test-time dependency of Task 1 itself. Task 2 built on the already-existing method, adding its dedicated unit test plus the CachedItemsRepository dual-dispatch wiring."
  - "Simulated network failure in the new 'leaves the outbox row pending' test uses `.thenAnswer((_) async => throw ...)` rather than mocktail's `.thenThrow(...)` — thenThrow's canned response throws synchronously inside noSuchMethod, which would propagate through the un-awaited `.then()` chain's synchronous evaluation and reject the whole `cache.createItem()` call instead of being caught by the existing `.then(..., onError: ...)` handler. `thenAnswer` returning an async function that throws produces a genuinely rejected Future, matching real Dio failure semantics."

patterns-established:
  - "Any future sync-engine dispatch logic must continue depending on ItemsRepository (or an equivalent raw, non-caching repository), never the Cached* decorator, to prevent outbox-replay loops."

requirements-completed: [SYNCENG-01, SYNCENG-02]

coverage:
  - id: D1
    description: "A single offline-created item's outbox entry flushes to the server the moment the device reconnects (offline->online transition on onlineStatusProvider), with no manual action, and the outbox row is marked 'synced' afterward."
    requirement: "SYNCENG-01"
    verification:
      - kind: unit
        ref: "test/core/offline/sync_engine_reconnect_test.dart#offline->online transition flushes the one pending create entry and marks it synced"
        status: pass
      - kind: unit
        ref: "test/core/offline/sync_engine_reconnect_test.dart#no transition (already online) does not flush"
        status: pass
    human_judgment: false
  - id: D2
    description: "CachedItemsRepository's dual-dispatch mutation paths (create/update/patch/delete) mark their own outbox row 'synced' once their direct network call succeeds, so SyncEngine.flushOutbox() can never re-send an already-applied mutation. On failure the row stays 'pending' for later flush/retry."
    requirement: "SYNCENG-01"
    verification:
      - kind: unit
        ref: "test/features/items/cached_items_repository_outbox_test.dart#createItem with outbox marks the outbox row synced once the direct-dispatch network call succeeds"
        status: pass
      - kind: unit
        ref: "test/features/items/cached_items_repository_outbox_test.dart#createItem with outbox leaves the outbox row pending when the direct-dispatch network call throws"
        status: pass
      - kind: unit
        ref: "test/core/offline/outbox_controller_test.dart#markSynced flips status to synced for the given id only"
        status: pass
    human_judgment: false
  - id: D3
    description: "syncEngineProvider is a plain (non-autoDispose) Provider wired into the running app via AdaptiveShell.build(), staying alive for the app's lifetime."
    requirement: "SYNCENG-01"
    verification:
      - kind: unit
        ref: "grep -c \"class SyncEngine\" lib/core/offline/sync_engine.dart == 1; grep -c \"autoDispose\" lib/core/offline/sync_engine_provider.dart == 0"
        status: pass
    human_judgment: false

duration: 9min
completed: 2026-07-25
status: complete
---

# Phase 160 Plan 02: Sync Engine Push Skeleton (Items Pilot) Summary

**`SyncEngine` proves the outbox push path end-to-end on the `items` pilot module: one pending create entry flushes to the server the instant `onlineStatusProvider` transitions offline->online, and `CachedItemsRepository`'s pre-existing dual-dispatch mutations now retire their own outbox rows on success so the sync engine never replays them.**

## Performance

- **Duration:** 9 min
- **Started:** 2026-07-25T02:19:39+02:00
- **Completed:** 2026-07-25T02:28:07+02:00
- **Tasks:** 2
- **Files modified:** 8 (3 created, 5 modified)

## Accomplishments
- `SyncEngine` (`lib/core/offline/sync_engine.dart`): `SyncEngineState` enum (idle/flushing/pulling/error) exposed via `ValueNotifier`; `flushOutbox()` reads the oldest pending outbox entry for the active group, dispatches it by operation (create/update/delete) directly against `ItemsRepository`, and marks it `synced` on success; `pullDeltas()` is a documented no-op stub for plan 160-04; `flushThenPull()` runs both in order; `handleConnectivityChange()` triggers `flushThenPull()` only on an offline->online transition.
- `syncEngineProvider` (`lib/core/offline/sync_engine_provider.dart`): plain, non-`autoDispose` `Provider<SyncEngine>` wired to `onlineStatusProvider` via `ref.listen`, with an immediate flush check for an app launch that is already online, and `ref.onDispose(engine.dispose)`.
- `AdaptiveShell.build()` now calls `ref.watch(syncEngineProvider)` alongside the existing `printingSpoolEventListenerProvider` watch, keeping the engine alive for the shell's lifetime.
- `OutboxController.markSynced(String id)` flips a single outbox row's `status` to `'synced'`, leaving other rows untouched.
- `CachedItemsRepository.createItem/updateItem/patchItem/deleteItem` all capture the `OutboxRecord` from `outbox.enqueue(...)` and call `outbox.markSynced(record.id)` once their existing direct network dispatch succeeds — closing the pre-existing correctness gap where a future `SyncEngine.flushOutbox()` could re-send an already-applied mutation.

## Task Commits

Each task was committed atomically:

1. **Task 1: SyncEngine push skeleton — one outbox entry, flush-on-reconnect, end-to-end** - `e31d0eb9` (feat)
   - Includes `OutboxController.markSynced` (pulled forward from Task 2 — see Deviations)
2. **Task 2: OutboxController.markSynced + dual-dispatch completion glue in CachedItemsRepository** - `5e30beaf` (feat)

**Plan metadata:** (final docs commit follows this SUMMARY)

## Files Created/Modified
- `lib/core/offline/sync_engine.dart` - `SyncEngine` class, `SyncEngineState` enum, `flushOutbox()`, `pullDeltas()` (stub), `flushThenPull()`, `handleConnectivityChange()`, `dispose()`
- `lib/core/offline/sync_engine_provider.dart` - `syncEngineProvider`
- `test/core/offline/sync_engine_reconnect_test.dart` - reconnect-triggered flush + no-transition no-op tests
- `lib/core/offline/outbox_controller.dart` - `markSynced(String id)`
- `lib/features/items/data/cached_items_repository.dart` - `createItem`/`updateItem`/`patchItem`/`deleteItem` capture the enqueued `OutboxRecord` and call `markSynced` on their direct-dispatch success path
- `lib/core/routing/adaptive_shell.dart` - one-line `ref.watch(syncEngineProvider)` addition
- `test/core/offline/outbox_controller_test.dart` - `markSynced` unit test
- `test/features/items/cached_items_repository_outbox_test.dart` - synced-on-success / pending-on-failure tests for `createItem`

## Decisions Made
- `flushOutbox()` processes exactly one pending entry per call in this plan, matching the tracer's explicit "one entry, one Dio call, one status transition" scope; the full multi-entry loop with `Completer`-based `_flushLock` serialization is plan 160-03's job.
- `OutboxController.markSynced` was implemented in Task 1 rather than Task 2, since `SyncEngine.flushOutbox()`'s own action text (Task 1) already calls it — see Deviations below.
- Simulated network failure test uses `.thenAnswer((_) async => throw ...)` instead of `.thenThrow(...)` to produce a genuinely rejected `Future` (matching real Dio failure semantics) rather than a synchronous `noSuchMethod` throw that would bypass the code's existing `.then(..., onError: ...)` handler.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Implemented `OutboxController.markSynced` during Task 1, not Task 2**
- **Found during:** Task 1 (SyncEngine push skeleton)
- **Issue:** Task 1's own action text specifies `SyncEngine.flushOutbox()` calling `await outbox.markSynced(record.id)`, but the plan formally assigns `OutboxController.markSynced`'s implementation to Task 2. Without it, Task 1 does not compile and its own `<verify>` test (asserting the outbox row reads `'synced'` after flush) cannot pass.
- **Fix:** Added `OutboxController.markSynced(String id)` as part of Task 1's commit, implemented exactly per Task 2's action-text specification (`_db.update(...).write(const OutboxEntriesCompanion(status: Value('synced')))`). Task 2 then added the method's dedicated unit test and built the `CachedItemsRepository` dual-dispatch wiring on top of the already-existing method — no functional difference from the plan's intended end state, only a reordering of which task's commit introduces the method body.
- **Files modified:** `lib/core/offline/outbox_controller.dart`
- **Verification:** `flutter test test/core/offline/sync_engine_reconnect_test.dart` (Task 1) and `flutter test test/core/offline/outbox_controller_test.dart` (Task 2, dedicated test) both pass.
- **Committed in:** `e31d0eb9` (Task 1 commit)

**2. [Rule 1 - Bug] `dart format` reformatted Task 1's already-committed files**
- **Found during:** Task 2, running `dart format` across all touched files before committing
- **Issue:** `dart format` applied newer trailing-comma/constructor-initializer style to `lib/core/offline/outbox_controller.dart` and `test/core/offline/sync_engine_reconnect_test.dart` (both touched/created in Task 1's commit), whitespace-only, no behavior change.
- **Fix:** Included the formatting diff in Task 2's commit (a new commit, not an amend) since Task 1 was already committed by the time the project-wide `dart format` pass ran.
- **Files modified:** `lib/core/offline/outbox_controller.dart`, `test/core/offline/sync_engine_reconnect_test.dart`
- **Verification:** Both plan-verification test files re-run clean after formatting; `flutter analyze` reports no new issues.
- **Committed in:** `5e30beaf` (Task 2 commit)

---

**Total deviations:** 2 auto-fixed (1 blocking dependency reorder, 1 formatting)
**Impact on plan:** No scope creep — deviation 1 only changes which commit introduces a method body the plan already specifies; deviation 2 is whitespace-only. Both were necessary for the plan's own tasks to compile/pass as literally written.

## Issues Encountered

None beyond the two deviations above. `flutter analyze` on all touched/created files reports zero issues, except three pre-existing lint items in `test/features/items/cached_items_repository_outbox_test.dart` (unused `dart:async`, `dio`, `outbox_operation` imports) that predate this plan's changes (verified via `git stash` — confirmed present on the pre-plan commit) and are out of this plan's scope per the executor's scope-boundary rule.

Full plan-level verification (`flutter test test/core/offline/ test/features/items/cached_items_repository_outbox_test.dart`) passes: 56 tests, 0 failures.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness
- Plan 160-03 can now build the `Completer`-based `_flushLock` and multi-entry loop directly on top of this plan's `SyncEngine.flushOutbox()` single-entry dispatch, plus wire in `computeBackoff` (from plan 160-01) for retry/backoff — this plan does not touch either.
- Plan 160-04 replaces `pullDeltas()`'s documented no-op body with real delta/full-refetch reconciliation; `flushThenPull()`'s call signature is unchanged and ready for that swap.
- No blockers identified for plans 160-03 through 160-05.

---
*Phase: hoomi_app-160-sync-engine-items-pilot*
*Completed: 2026-07-25*

## Self-Check: PASSED

All 9 created/modified files found on disk; both commit hashes (e31d0eb9, 5e30beaf) found in git log.
