# Plan 163-02: CachedMaintenanceRepository — Summary

## Outcome
Shipped the canonical Tier 2 decorator using `maintenance` as the
template for plans 163-03 and 163-05.

## What was built
- `lib/features/maintenance/data/cached_maintenance_repository.dart` — `CachedMaintenanceRepository implements MaintenanceRepository` with cache-first reads, outbox writes, optimistic local updates, and group_id discipline.
- `lib/features/maintenance/data/cached_maintenance_repository_provider.dart` — `cachedMaintenanceRepositoryProvider` wiring the decorator.
- `test/features/maintenance/cached_maintenance_repository_test.dart` — 12 behavior tests.

## Surface (per the existing `MaintenanceRepository`)
- `fetchMaintenance(status, page, pageSize)` — cache miss falls through; cache hit returns from cache.
- `markComplete(entryId, name)` — outbox `update` op with `kind=markComplete`, optimistic `completedDate = now()`.
- `snoozeEntry(entryId, name, newScheduledDate)` — outbox `update` op with `kind=snooze` and `newScheduledDate`, optimistic `scheduledDate`.
- `deleteEntry(entryId)` — outbox `delete` op, soft-deletes cache row, marks registry clear.
- `invalidateMaintenance(id)` / `invalidateAllMaintenance()` / `refreshTrackedKeys()`.

## Tests
12 / 12 pass.

## Notes
The existing `MaintenanceRepository` does NOT expose `createEntry` or `updateEntry` (Phase 163 inherits the current surface; the maintenance create path is item-driven via the items module). Future work can add a maintenance-create path through the same decorator.

## Commit
`7d55b6ea feat(163-02): CachedMaintenanceRepository + 12 tests`
