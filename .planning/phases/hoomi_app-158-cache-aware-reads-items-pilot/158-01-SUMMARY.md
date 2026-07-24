# SUMMARY 158-01: CachedItemsRepository decorator

**Phase:** 158
**Plan:** 158-01
**Status:** ✅ Complete
**Commit:** bdf714d5 — `feat(158-01): cached items repository decorator with cache-aware reads`

## What Was Delivered

### `groupIdHash` helper ✓
- `lib/features/items/data/group_id_hash.dart`: stable FNV-1a 32-bit hash
  that converts the active group string id to an int so it can be stored in
  the Drift schema's `group_id INTEGER` column.
- Collisions across groups are tolerable because every cache row also carries
  the unique `entity_id` (server-side item uuid).

### `CachedItemsRepository` decorator ✓
- `lib/features/items/data/cached_items_repository.dart`: composition-based
  decorator that implements `ItemsRepository` and overrides the cacheable
  read methods (`fetchItems`, `fetchItem`, `fetchItemPath`,
  `fetchLendingRecords`, `fetchConditionEntries`, `fetchItemMaintenance`,
  `getItemByAssetId`, `fetchItemsByAssetId`, `fetchTrashItems`,
  `fetchActiveLendingCount`).
- Every cache read filters by `group_id` (no cross-group leakage).
- Mutations, bulk-edit, attachments, lending, OCR, import/export, and search
  all pass through to the inner repository unchanged.
- Cache lookups never block the read path; on a hit the response returns
  immediately and a `scheduleMicrotask` fires a background refresh.
- `_trackedKeys` records every cache key touched so the background refresh
  knows what to re-fetch.
- `refreshTrackedKeys` honours a 5-second cooldown so a flaky connection
  cannot stampede the server.

### Riverpod wiring ✓
- `lib/features/items/data/cached_items_repository_provider.dart`: builds the
  decorator by reading `dioProvider`, `appDatabaseProvider`, and
  `activeGroupIdProvider`. The hook on `onlineStatusProvider` triggers
  `decorator.refreshTrackedKeys` via `Future.microtask` on offline→online
  transitions.
- `lib/main.dart`: both `ProviderScope` blocks now override
  `itemsRepositoryProvider` with `cachedItemsRepositoryProvider`, so every
  controller transparently picks up cache-aware reads.

### Verification ✓
- `dart analyze lib/features/items/data/ lib/main.dart` returns no new
  errors (5 pre-existing lints in unrelated files remain).
- `flutter test test/core/offline/` passes — Drift schema, migrations, and
  group-isolation tests are unaffected.

## Success Criteria Verification

- [x] SC-1: `CachedItemsRepository` implements `ItemsRepository` and is
      wire-compatible with the existing `itemsRepositoryProvider` consumer.
- [x] SC-2: Every cached read method filters or writes by `group_id`.
- [x] SC-3: Mutations bypass the cache (delegated to `_inner`).
- [x] SC-4: `ProviderScope` overrides swap in the cached decorator without
      constructor changes at the call sites.
- [x] SC-5: Background refresh is wired via `onlineStatusProvider` and
      guarded by a 5-second cooldown.

## Files Touched

- `lib/features/items/data/group_id_hash.dart` (new)
- `lib/features/items/data/cached_items_repository.dart` (new)
- `lib/features/items/data/cached_items_repository_provider.dart` (new)
- `lib/main.dart` (provider override added)
