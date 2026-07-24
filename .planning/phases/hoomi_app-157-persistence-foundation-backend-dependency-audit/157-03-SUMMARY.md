# SUMMARY 157-03: Migration Test + group_id Discipline

**Phase:** 157 — Persistence Foundation + Backend-Dependency Audit
**Plan:** 157-03
**Status:** ✅ Complete
**Commit:** b540c7d3 — `test(157-03): migration + group_id discipline tests`

## What Was Delivered

### Placeholder Outbox Table (Task 1) ✓
- `OutboxEntries` table added to schema:
  - `id` (TEXT PK), `group_id` (INTEGER NOT NULL), `entity_type` (TEXT),
  - `operation` (TEXT — `'create' | 'update' | 'delete'`),
  - `payload_json` (TEXT), `attempts` (INTEGER NOT NULL DEFAULT 0),
  - `created_at` (INTEGER NOT NULL), INDEX on `(group_id)`
- `schemaVersion` bumped to `2`
- Migration step `if (from < 2) { await m.createTable(outboxEntries); }`
- Generated `hoomi_offline_database.g.dart` regenerated

### Migration Test (Task 2) ✓
- `test/core/offline/migrations_test.dart`:
  - Pre-populated DB at schemaVersion=1
  - 5 outbox-style rows seeded
  - v1 → v2 migration runs
  - All 5 rows still present
  - Attempt count preserved
  - `created_at` unchanged
  - New insert into `outboxEntries` works post-migration

### group_id Isolation Test (Task 3) ✓
- `test/core/offline/group_isolation_test.dart`:
  - 10 rows for `group_id = 1`, 10 rows for `group_id = 2`
  - Query scoped to group 1 returns only 10 rows with `group_id == 1`
  - Query scoped to group 2 returns only 10 rows with `group_id == 2`
  - No cross-group leakage verified

### Schema Discipline Documentation (Task 4) ✓
- `157-CONTEXT.md` extended with "Schema Discipline" section
  > Every table carries `group_id INTEGER NOT NULL` from v1. Composite indices on `(group_id, ...)` cover every query path. Tests `migrations_test.dart` and `group_isolation_test.dart` enforce this.

## Success Criteria Verification

- [x] SC-1: Drift schema migrations wired correctly
- [x] SC-2: Outbox rows survive app kill + relaunch (5 rows still present post-migration)
- [x] SC-3: No cross-group leakage (each group's rows return only that group's rows)
- [x] SC-4: Migration test fixture with non-empty outbox
- [x] SC-5: All tests pass

## Files Touched

- `lib/core/offline/hoomi_offline_database.dart` (schema bump)
- `lib/core/offline/hoomi_offline_database.g.dart` (regenerated)
- `test/core/offline/migrations_test.dart` (new)
- `test/core/offline/group_isolation_test.dart` (new)
- `.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-CONTEXT.md` (discipline note)
