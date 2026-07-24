# SUMMARY 159-01: Outbox schema v3 + ClientIdGenerator

**Phase:** 159
**Plan:** 159-01
**Status:** ✅ Complete
**Commit:** see git log

## What Was Delivered

- `AppDatabase` bumped to `schemaVersion=3` with three new columns on `OutboxEntries`:
  `idempotency_key` (nullable, text), `session_id` (nullable, text), `status` (default `'pending'`).
- Unique index `idx_outbox_idempotency_key` on `outbox_entries(idempotency_key)` for stable
  retry semantics in Phase 160.
- `lib/core/offline/client_id_generator.dart` — `ClientIdGenerator.generate()` returns
  `client-{12-char}` IDs (19 chars total) from a 64-char URL-safe alphabet. `isClientId()`
  detects the prefix.
- `lib/core/offline/pending_sync_registry.dart` — in-memory `Set<String>` of pending IDs
  with a broadcast `Stream<void>` for transitions.
- `lib/core/offline/pending_sync_registry_provider.dart` — Riverpod provider.
- 13 tests across `client_id_generator_test.dart`, `pending_sync_registry_test.dart`,
  `hoomi_offline_database_test.dart`, and `migrations_test.dart`.

## Success Criteria Verification

- [x] SC-1: Schema v3 with idempotency_key, session_id, status columns
- [x] SC-2: ClientIdGenerator produces `client-{12-char}` IDs with prefix detection
- [x] SC-3: PendingSyncRegistry exposes isPending + broadcast stream
- [x] SC-4: All tests pass (28/28 in offline test suite)
