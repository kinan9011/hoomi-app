# SUMMARY 159-03: QR/print/deep-link blocking + provider wiring

**Phase:** 159
**Plan:** 159-03
**Status:** ✅ Complete
**Commit:** see git log

## What Was Delivered

- `PendingSyncException` — UX exception carrying the entity id.
- `PendingSyncGuard` — two-tier detector (client- prefix + registry).
  Used by QR / print / deep-link blockers.
- `pendingSyncGuardProvider` — Riverpod provider.
- `CachedItemsRepository.fetchItemQrCode`, `fetchAssetLabel`, `fetchQrCode`
  now call `guard.assertReady(...)` before delegating to the inner
  repository. New `isBlocked(id)` helper for the UI to grey out buttons.
- `app.dart` deep-link handler blocks `hoomi://items/{client-...}` and
  shows a snackbar with the pending-sync message.
- `PendingSyncRegistryProvider` hydrates itself from the outbox on first
  read so a fresh app launch sees persisted mutations immediately.
- `cachedItemsRepositoryProvider` wires outbox, bus, registry, and guard.
- 17 new tests across `pending_sync_guard_test.dart` and
  `cached_items_repository_blocking_test.dart`.

## Success Criteria Verification

- [x] SC-1: PendingSyncGuard detects client- prefix + registry-paths
- [x] SC-2: fetchItemQrCode / fetchAssetLabel / fetchQrCode throw on client- ids
- [x] SC-3: isBlocked() helper for UI greying
- [x] SC-4: Deep-link handler blocks client- ids with friendly message
- [x] SC-5: Registry hydrates from outbox on first read
- [x] SC-6: cachedItemsRepositoryProvider wires the full chain
- [x] SC-7: All 17 new tests pass
