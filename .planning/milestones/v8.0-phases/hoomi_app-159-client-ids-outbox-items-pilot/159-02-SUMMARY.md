# SUMMARY 159-02: Outbox controller + LocalMutationEvent + mutation wiring

**Phase:** 159
**Plan:** 159-02
**Status:** ✅ Complete
**Commit:** see git log

## What Was Delivered

- `OutboxOperation` enum (`create` / `update` / `delete`).
- `OutboxController` — enqueue + pendingForActiveGroup. FIFO ordering by
  `created_at` (id tie-breaker). Stable `idempotency_key` per mutation. Group
  & session snapshots captured at enqueue time so a group/session switch
  cannot repoint a queued mutation.
- `LocalMutationEvent` — broadcast `EventBus` for optimistic UI fan-out.
  Lives alongside the existing WebSocket channel.
- `outboxControllerProvider` + `localMutationEventBusProvider` — Riverpod
  providers with closures for the active group and session id.
- `CachedItemsRepository` mutations now enqueue to the outbox:
  - `createItem` returns a `client-` placeholder, writes a cache row,
    enqueues, fires the local event.
  - `updateItem` / `patchItem` enqueue + emit.
  - `deleteItem` enqueues, drops the cache row, clears the registry,
    fires the event.
- 18 new tests across `outbox_controller_test.dart` and
  `cached_items_repository_outbox_test.dart`.

## Success Criteria Verification

- [x] SC-1: OutboxController.enqueue writes a fully-populated row
- [x] SC-2: FIFO ordering by created_at
- [x] SC-3: Group / session snapshot captured at enqueue time
- [x] SC-4: idempotency_key is unique (Phase 160 retry safety)
- [x] SC-5: LocalMutationEvent fires on real bus instance
- [x] SC-6: PendingSyncRegistry marks/clears pending IDs
- [x] SC-7: All tests pass (19/19 across both new files)
