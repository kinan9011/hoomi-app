---
status: passed
phase: 159
verified: 2026-07-25
---

# VERIFICATION.md — Phase 159: Client IDs + Outbox (Items Pilot)

## Goal Recap

Introduce the offline write path, piloted on `items`. Outbox enqueue only
(no actual sync — Phase 160). Namespaced client-id generation. Local-mutation
event. QR/print/deep-link blocking for unreconciled items.

## Success Criteria

| ID | Criterion | Status | Evidence |
|----|-----------|--------|----------|
| SC-1 | `AppDatabase` is at `schemaVersion=3` with `idempotency_key`, `session_id`, `status` columns on `OutboxEntries` | PASS | `lib/core/offline/hoomi_offline_database.dart:45-58` |
| SC-2 | `ClientIdGenerator.generate()` returns `client-{12-char}` (19 chars) with prefix detection | PASS | `lib/core/offline/client_id_generator.dart`; 7 tests in `client_id_generator_test.dart` |
| SC-3 | `PendingSyncRegistry` tracks pending IDs with broadcast stream | PASS | 7 tests in `pending_sync_registry_test.dart` |
| SC-4 | `OutboxController.enqueue` writes a row with all columns populated, FIFO ordering, idempotency_key uniqueness | PASS | 9 tests in `outbox_controller_test.dart` |
| SC-5 | Group / session snapshot captured at enqueue time | PASS | `group snapshot`, `session_id snapshot` tests |
| SC-6 | `CachedItemsRepository` createItem returns `client-` placeholder, enqueues, writes cache row | PASS | 3 tests in `cached_items_repository_outbox_test.dart` |
| SC-7 | `updateItem` / `patchItem` / `deleteItem` enqueue + emit `LocalMutationEvent` | PASS | 4 tests in `cached_items_repository_outbox_test.dart` |
| SC-8 | QR / print / deep-link blocking via `PendingSyncGuard` | PASS | 12 tests in `cached_items_repository_blocking_test.dart` + 5 in `pending_sync_guard_test.dart`; `app.dart:108-117` deep-link handler |
| SC-9 | `PendingSyncRegistry` hydrates from outbox on first read | PASS | `lib/core/offline/pending_sync_registry_provider.dart` |
| SC-10 | `cachedItemsRepositoryProvider` wires outbox/bus/registry/guard | PASS | `lib/features/items/data/cached_items_repository_provider.dart` |
| SC-11 | `idempotency_key` unique index enforces retry safety | PASS | 'schemaVersion=3: idempotency_key is unique' test |
| SC-12 | `PendingSyncException` carries entity id | PASS | `pending_sync_exception.dart` + test |

## Test Results

- `test/core/offline/` → 28 tests pass
- `test/core/offline/outbox_controller_test.dart` → 9 tests pass
- `test/core/offline/pending_sync_registry_test.dart` → 7 tests pass
- `test/core/offline/pending_sync_guard_test.dart` → 5 tests pass
- `test/core/offline/client_id_generator_test.dart` → 7 tests pass
- `test/features/items/cached_items_repository_test.dart` → 10 tests pass (existing)
- `test/features/items/cached_items_repository_outbox_test.dart` → 9 tests pass
- `test/features/items/cached_items_repository_blocking_test.dart` → 17 tests pass

Total: 73 tests passing across the phase files.

## Verified Artifacts

- Schema migration v2 → v3 preserves existing fixture rows
  (`migrations_test.dart` includes the 5-row outbox-survives-restart fixture).
- `dart analyze lib/core/offline/ lib/features/items/data/cached_items_repository.dart lib/core/events/ lib/app.dart` → 0 issues.

## Out of Scope (deferred to Phase 160+)

- Actual sync engine (network send + retry/backoff)
- Conflict resolution
- Other modules (locations, tags, etc.)
- Persisting pending ID set across restarts (in-memory only for pilot,
  hydrates from outbox on first read)
