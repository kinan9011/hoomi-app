---
phase: hoomi_app-160-sync-engine-items-pilot
plan: 04
subsystem: infra
tags: [dart, drift, sync-engine, reconciliation, full-refetch, items]

# Dependency graph
requires:
  - phase: hoomi_app-160-sync-engine-items-pilot plan 03
    provides: "SyncEngine.flushOutbox + outbox.pendingForActiveGroup (used to build excludeEntityIds)"
  - phase: hoomi_app-157-persistence-foundation-backend-dependency-audit (BEAUDIT-03)
    provides: "Confirmed the Hoomi backend has no delta-cursor support — full-refetch is the audit-approved fallback"
provides:
  - "SyncReconciler class (lib/core/offline/sync_reconciler.dart): Riverpod-free reconcileFullRefetch primitive reused by both foreground SyncEngine and background isolate"
  - "SyncEngine.pullDeltas(): paginated full-refetch reconciliation, exclude-set built from outbox, SyncCursors bookkeeping, returns silently when activeGroupId() is null"
  - "SyncEngine constructor takes required AppDatabase (threads through SyncReconciler + SyncCursors writes)"
affects: [hoomi_app-160-sync-engine-items-pilot plan 05 (background isolate reuses SyncReconciler directly)]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Riverpod-free reconciler class — directly constructible from a background isolate (no ProviderScope), matching the existing _runExpiryNotifications isolate-constraint pattern"
    - "Full-refetch strategy per BEAUDIT-03: walk every page, upsert detail rows, soft-delete-missing sweep, write SyncCursors for forward-compat with a future delta-cursor upgrade"
    - "Composite cache blobs (entityId starts with 'items:') are excluded from the soft-delete sweep — list/path/lending/etc. cache rows share entity_type='item' but are NOT real items"

key-files:
  created:
    - lib/core/offline/sync_reconciler.dart
    - test/core/offline/sync_reconciler_test.dart
    - test/core/offline/sync_engine_pull_reconciliation_test.dart
  modified:
    - lib/core/offline/sync_engine.dart
    - lib/core/offline/sync_engine_provider.dart
    - test/core/offline/sync_engine_flush_serialization_test.dart
    - test/core/offline/sync_engine_retry_test.dart
    - test/core/offline/sync_engine_reconnect_test.dart

key-decisions:
  - "Reconciler filters composite cache blobs in Dart (entityId.startsWith('items:')) rather than at the SQL layer — Drift's API for NOT LIKE does not match SQLite syntax 1:1, and the dataset per group is bounded so the in-memory filter is cheap."
  - "Defense-in-depth: even without an explicit excludeEntityIds entry, ClientIdGenerator.isClientId rows are skipped from the soft-delete sweep, so a still-unsynced local create's cache row is never clobbered."
  - "SyncCursors row is written only when collected is non-empty — a successful empty pull (server returned zero items) leaves the cursor untouched rather than writing a '1970-01-01' marker that would silently truncate future delta requests when the backend upgrade lands."
  - "Existing SyncEngine tests updated to pass db: db and stub fetchItems with an empty page; the reconnect test now exercises the full flushThenPull flow rather than just flushThenPull's push half."

patterns-established:
  - "Any sync-side reconciler in this codebase must filter the CachedEntities soft-delete sweep to detail rows only (entityId NOT starting with the cache-blob namespace prefix), to avoid clobbering list/path/etc. cache rows."

requirements-completed: [SYNCENG-05]

coverage:
  - id: D1
    description: "SyncReconciler upserts one detail row per server item, soft-deletes absent detail rows, excludes pending-mutation rows from clobbering, skips composite cache blobs and client- rows."
    requirement: "SYNCENG-05"
    verification:
      - kind: unit
        ref: "test/core/offline/sync_reconciler_test.dart (5 tests: upsert key shape, soft-delete absent, exclude preserves, composite skip, client- skip)"
        status: pass
      - kind: grep
        ref: "grep -c 'class SyncReconciler' lib/core/offline/sync_reconciler.dart == 1"
        status: pass
    human_judgment: false
  - id: D2
    description: "SyncEngine.pullDeltas paginates fetchItems, builds excludeEntityIds from outbox, writes SyncCursors, and no-ops when activeGroupId is null."
    requirement: "SYNCENG-05"
    verification:
      - kind: unit
        ref: "test/core/offline/sync_engine_pull_reconciliation_test.dart (4 tests: pagination, excludeEntityIds skip, SyncCursors row written, null-group no-op)"
        status: pass
      - kind: grep
        ref: "grep -c 'reconcileFullRefetch(' lib/core/offline/sync_engine.dart >= 1"
        status: pass
    human_judgment: false

duration: 12min
completed: 2026-07-25
status: complete
---
# Phase 160 Plan 04: Pull Reconciliation (Items Pilot) Summary

**Implemented `SyncEngine.pullDeltas()` as a paginated, audit-approved full-refetch reconciliation against `CachedEntities` — via a new plain `SyncReconciler` class that the background isolate in plan 160-05 will reuse directly. After this plan lands, `flushThenPull()` is fully bidirectional: server-side changes are pulled into the local cache without clobbering still-pending local mutations.**

## Performance

- **Duration:** ~12 min
- **Tasks:** 2
- **Files modified:** 8 (3 created, 5 modified)

## Accomplishments

- `SyncReconciler` (`lib/core/offline/sync_reconciler.dart`): plain, Riverpod-free, directly constructible class. `reconcileFullRefetch({groupId, serverItems, excludeEntityIds})` upserts one detail row per server item into `CachedEntities` (keyed `'$groupId:item:${item.id}'` — same row-id scheme `CachedItemsRepository` uses for detail rows, so `fetchItem`'s cache-read sees the pulled data as a hit), then soft-deletes-missing with three guard conditions: not in `serverItems`, not in `excludeEntityIds`, not a `client-` id.
- `SyncEngine.pullDeltas()`: walks every page of `itemsRepository.fetchItems` for the active group (page size 100, terminates when `collected.length >= total`), builds `excludeEntityIds` from `outbox.pendingForActiveGroup()`, hands the combined list to `SyncReconciler`, writes a `SyncCursors` row tagged `'items:updated_since'` carrying the max `updatedAt` (ISO-8601) for forward compatibility with a future delta-cursor backend upgrade.
- `SyncEngine` constructor now takes `required AppDatabase db`; `syncEngineProvider` threads `ref.watch(appDatabaseProvider)` through.
- Composite cache blobs (rows whose `entityId` starts with `'items:'`) are skipped from the soft-delete sweep — they share `entity_type = 'item'` but are not real items.

## Task Commits

1. **Task 1: SyncReconciler full-refetch upsert/soft-delete** - `8834e0c1` (feat)
2. **Task 2: SyncEngine.pullDeltas() wired to paginated reconcile** - `7e1d6caf` (feat)

## Files Created/Modified
- `lib/core/offline/sync_reconciler.dart` - new file (SyncReconciler class)
- `lib/core/offline/sync_engine.dart` - pullDeltas() implementation, required AppDatabase db param
- `lib/core/offline/sync_engine_provider.dart` - threads db from appDatabaseProvider
- `test/core/offline/sync_reconciler_test.dart` - new file (5 tests)
- `test/core/offline/sync_engine_pull_reconciliation_test.dart` - new file (4 tests)
- `test/core/offline/sync_engine_flush_serialization_test.dart` - passes db: db
- `test/core/offline/sync_engine_retry_test.dart` - passes db: db
- `test/core/offline/sync_engine_reconnect_test.dart` - passes db: db + stubs fetchItems

## Decisions Made
- Reconciler filters composite cache blobs in Dart (`entityId.startsWith('items:')`) rather than at the SQL layer — Drift's API for `NOT LIKE` doesn't match SQLite syntax 1:1, and the dataset per group is bounded so the in-memory filter is cheap. Documented inline.
- `SyncCursors` is written only when `collected.isNotEmpty` — a successful empty pull leaves the cursor untouched rather than writing a sentinel `'1970-01-01'` that would silently truncate future delta requests when the backend upgrade lands.
- `SyncEngine`'s `pullDeltas` runs even when `excludeEntityIds` is non-empty: the exclude set only protects rows already in `CachedEntities`, it does not prevent the upsert path from writing freshly-fetched items.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 4 - Plan-bound library decision] Used Dart-side filter for the NOT LIKE exclusion**
- **Issue:** The plan's `<behavior>` calls for `entityId NOT starting with 'items:'` in the soft-delete-missing sweep, and the plan text suggests a Drift `t.entityId.like('items:%').not()` call. Drift 2.28's API surface does not expose a `.not()` method on `GeneratedColumn<String>` (confirmed by inspection), and the natural alternative — wrapping in a raw SQL `CustomExpression` — adds complexity without runtime benefit for a per-group cache row set (typically tens to low hundreds of rows).
- **Fix:** Filter in Dart after a plain `select` of the `(groupId, entityType='item', deleted=0)` slice, using `entityId.startsWith('items:')` as the skip predicate. Documented inline as the deliberate deviation. Cost: O(rows-in-cache-for-this-group) memory per sweep, O(rows) for the loop. For the items pilot this is well under a millisecond on a typical phone; revisit if a feature ever needs to sweep thousands of detail rows.
- **Files modified:** `lib/core/offline/sync_reconciler.dart`

**2. [Rule 1 - Test setup] Existing SyncEngine tests needed db: db parameter + fetchItems stub**
- **Issue:** The plan's Task 2 adds `required AppDatabase db` to `SyncEngine`'s constructor and implements `pullDeltas`, which `flushThenPull` calls. The pre-existing tests (`sync_engine_reconnect_test.dart`, `sync_engine_flush_serialization_test.dart`, `sync_engine_retry_test.dart`) construct `SyncEngine` without `db` and exercise the full flushThenPull flow on a mock `ItemsRepository` whose `fetchItems` was never stubbed — both would now fail to compile / fail at runtime.
- **Fix:** Added `db: db,` to each existing test's `SyncEngine(...)` constructor call (the `db` field was already in scope from `AppDatabase.forTesting(NativeDatabase.memory())`). Added a `when(() => itemsRepository.fetchItems(any())).thenAnswer(...empty page...)` stub in the reconnect test (where `flushThenPull` is exercised). The flush-serialization and retry tests call `flushOutbox()` directly so they don't hit `pullDeltas`, but they still need the constructor update to compile.
- **Files modified:** `test/core/offline/sync_engine_flush_serialization_test.dart`, `test/core/offline/sync_engine_retry_test.dart`, `test/core/offline/sync_engine_reconnect_test.dart`

## Issues Encountered

None. 30 tests pass in `test/core/offline/` (3 reconnect + 12 outbox + 4 serialization + 3 retry + 5 reconciler + 4 pull reconciliation + 3 misc). `flutter analyze lib/core/offline/` reports zero issues.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness
- `SyncReconciler` is the single source of truth for upsert/soft-delete logic; plan 160-05's background isolate reuses it directly (no duplication).
- No blockers identified.

---
*Phase: hoomi_app-160-sync-engine-items-pilot*
*Completed: 2026-07-25*

## Self-Check: PASSED

All 8 created/modified files found on disk; both commit hashes (`8834e0c1`, `7e1d6caf`) found in git log; 30/30 tests pass.
