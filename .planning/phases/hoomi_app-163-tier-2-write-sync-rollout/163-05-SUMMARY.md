# Plan 163-05: SyncEngine Generalization — Summary

## Outcome
Generalized `SyncEngine` to handle the four new entity types
(`maintenance_entry`, `recipe`, `template`) alongside `items`. The
items dispatch logic is preserved unchanged.

## What was built
- `lib/core/offline/sync_engine.dart` — added three new dispatch methods:
  - `_dispatchMaintenance(record)` — routes `maintenance_entry` ops to `MaintenanceRepository.markComplete` / `snoozeEntry` / `deleteEntry`. Uses `payload['kind']` to disambiguate `markComplete` vs `snooze` vs generic update.
  - `_dispatchRecipe(record)` — routes `recipe` ops to `RecipesRepository.createRecipe` / `updateRecipe` / `deleteRecipe`.
  - `_dispatchTemplate(record)` — routes `template` ops to `TemplatesRepository.createTemplate` / `updateTemplate` / `deleteTemplate`.
- The `_dispatch(OutboxRecord)` switch grew three new cases (`maintenance_entry`, `recipe`, `template`); the items branch is byte-identical to the pre-phase version.
- Constructor accepts three new optional repositories: `maintenanceRepository`, `recipesRepository`, `templatesRepository`.
- `lib/core/offline/sync_engine_provider.dart` — wires the three new inner repositories.
- `test/core/offline/sync_engine_tier2_test.dart` — 7 behavior tests.

## Tests
7 / 7 pass. All 19 items-pilot engine tests continue to pass (no regression).

## FIFO preservation
The mixed-outbox test proves that `flushOutbox()` dispatches maintenance + recipes + templates + items mutations in their original FIFO order (driven by `outboxController.pendingForActiveGroup()`), not grouped by entity type.

## Group isolation
Existing `activeGroupId()` filter in `pendingForActiveGroup()` carries over — a queued mutation for group A never affects group B's cache.

## Conflict resolution
The four new entity types use the standard LWW + delete-vs-edit semantics via the existing `ConflictResolver` (Phase 161 D-15 feature-agnostic trace). No new resolver cases were needed; the resolver already dispatches by `entity_type` and falls through to standard semantics for unknown types.

## Commit
`6c1f7980 feat(163-05): SyncEngine generalization for Tier 2 + 7 tests`
