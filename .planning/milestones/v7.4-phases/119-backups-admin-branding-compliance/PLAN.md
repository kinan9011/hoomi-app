# Phase 119 — Backups + Admin + Branding + API Keys + Subscriptions + Statistics Compliance

**Branch:** `gsd/phase-119-backups-admin-branding-compliance`
**Tags covered:** Backups, Admin, Branding, API Keys, Subscriptions (tracker), Statistics
**Goal:** Audit compliance cluster — fix backup path drift, add admin collection member methods, wire subscription tracker constants into repo, statistics extraction, path constants + tests.

## Audit Summary (from RESEARCH.md)

82 ops across 6 tags. 35 nominal MISSes. After de-dup: ~17 real impl gaps + path-drift cluster (8 admin-prefixed backup paths that don't exist in spec).

| Tag | Ops | MATCH | MISS | Coverage |
|---|---|---|---|---|
| Backups | 18 | 2 | 16 | 11% |
| Admin | 23 | 15 | 8 | 65% |
| Branding | 7 | 7 | 0 | 100% (skip) |
| API Keys | 4 | 4 | 0 | 100% (skip) |
| Subscriptions (tracker) | 23 | 15 | 8 | 65% |
| Statistics | 7 | 4 | 3 | 57% |

## Gaps

| ID | Severity | Description |
|----|----------|-------------|
| GAP-119-01 | HIGH | Backup path drift — `/api/v1/admin/backups/*` (8 inline strings) doesn't exist; spec is `/api/v1/backups/*` |
| GAP-119-02 | HIGH | No `BackupsApiPaths` constants file |
| GAP-119-03 | MED | 8 backup ops unimplemented: files CRUD, jobs cancel, modules, validate, schedules CRUD, test-destinations |
| GAP-119-04 | MED | No `AdminCollectionsApiPaths` constants |
| GAP-119-05 | MED | 4 admin collection member/role methods missing in repo |
| GAP-119-06 | MED | No `SubscriptionsAdminApiPaths` constants for admin subscription ops (bulk-assign, payments, usage) |
| GAP-119-07 | MED | 8 subscription tracker constants declared but unwired |
| GAP-119-08 | LOW | No `StatisticsApiPaths` constants; 3 inline strings in `analytics_repository.dart` |
| GAP-119-09 | LOW | `groups/statistics` endpoint not implemented |
| GAP-119-10 | SKIP | Branding + API Keys complete (no work) |

## Plans

| Plan | Name | Wave |
|------|------|------|
| 119-00 | Path constants + tests (Backups/AdminCollections/SubscriptionsAdmin/Statistics) | 1 |
| 119-01 | Backup path drift fix + missing backup repo methods | 2 (after 119-00) |
| 119-02 | Admin collections members + subscription_tracker wiring + statistics + commit | 2 (after 119-00) |

## Success Criteria

1. 4 new `*ApiPaths` files created with constants for all relevant paths.
2. `flutter analyze --no-fatal-infos` 0 new errors.
3. Backup path drift fully fixed — no `/api/v1/admin/backups/*` references remain.
4. 8 backup repo methods implemented + 4 admin collections member methods + 8 subscription tracker repo methods + 1 statistics method.
5. Compliance tests asserting all path constants exist and match expected strings.
6. `flutter test` passes (including existing tests; pre-existing infomational errors out of scope).
7. Committed with conventional commit message.
