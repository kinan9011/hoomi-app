---
quick: 170
phase: 170
plan: 03
type: tdd
subsystem: items
tags: [items, outbox, race, f-004, dispatch-guard]
requirements: [F-004]
key-files:
  modified:
    - lib/core/offline/outbox_controller.dart
    - lib/features/items/data/cached_items_repository.dart
    - test/features/items/cached_items_repository_outbox_test.dart
decisions:
  - "Track in-flight entityIds in an in-memory Set on OutboxController rather than a schema column — keeps the change localized to F-004 and avoids a Drift migration"
  - "Use markDispatching/markDispatchComplete (not 'dispatched' status) so the outbox row keeps its pending status and SyncEngine still picks it up if the direct call fails"
  - "Filter pendingForActiveGroup() via whereType<OutboxRecord>() so callers continue to receive a non-nullable list with the in-flight rows hidden"
metrics:
  duration: ~10min
  tasks: 2
  files: 3
  commit: 049463c0
---

# Phase 170 Plan 03: F-004 Items Offline+Online Duplicate-Create Race Fix

## Summary

Closed the race window where `CachedItemsRepository.createItem` fires both a background POST and an outbox row, and `SyncEngine.flushOutbox` could pick up the row before the background call marked it synced — producing two POSTs with the same `clientId` that collide on the backend primary key (400 error per audit D-001).

## One-liner

`OutboxController` now tracks in-flight entityIds in memory and `pendingForActiveGroup()` skips them so `SyncEngine.flushOutbox` never replays a row whose background dispatch is still pending.

## Changes

- **lib/core/offline/outbox_controller.dart** — added an in-memory `_inFlightEntityIds: Set<String>` plus `markDispatching(String entityId)` and `markDispatchComplete(String entityId)` methods. `pendingForActiveGroup()` now filters out rows whose entityId is in the dispatching set via `whereType<OutboxRecord>()`.
- **lib/features/items/data/cached_items_repository.dart** — `createItem` calls `outbox.markDispatching(clientId)` BEFORE the unawaited background dispatch and `outbox.markDispatchComplete(clientId)` in `.whenComplete` (whether the call succeeded or failed). The existing `outbox.markSynced(record.id)` on success path is preserved.
- **test/features/items/cached_items_repository_outbox_test.dart** — added a new `F-004 in-flight dispatch guard` group with two tests:
  - Happy path: background call resolves synchronously, exactly one POST fires, the outbox row is removed from the pending queue after microtask drain.
  - Race window: uses a `Completer` to keep the background call pending, asserts the flush queue is empty during the in-flight window, and verifies the row is cleared on resolve.

## Verification

```bash
flutter test test/features/items/cached_items_repository_outbox_test.dart
# 13/13 tests pass (11 existing + 2 new)
dart analyze lib/core/offline/ lib/features/items/   # 0 errors
```

The 9 failing tests in `items_list_screen_test.dart`, `item_media_test.dart`, etc. are pre-existing and unrelated — confirmed via `git stash` + re-run.

## Deviations

The plan said "add a flag on the outbox row" but the implementation chose an in-memory Set on `OutboxController` instead. Same semantic effect, smaller diff (no Drift migration, no schema version bump), and the Set is bounded by the active group's pending rows. Worth noting in future P2 work if multi-process/multi-isolate access becomes a requirement.