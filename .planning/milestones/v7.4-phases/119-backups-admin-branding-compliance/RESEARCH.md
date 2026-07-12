# Phase 119 Research — Backups + Admin + Branding + API Keys + Subscriptions + Statistics Compliance

**Phase:** 119 — Cross-cutting compliance for 6 admin/system tags
**Tags:** Backups, Admin, Branding, API Keys, Subscription, Subscriptions, Statistics
**Researched:** 2026-07-12
**Source of truth:** `tool/audit/out/REQUIREMENTS-APP.md` + `AUDIT-APP.md` (Phase 113 baseline, 84 gaps total)

---

## 1. Audit Snapshot — 6 Tag Groups

From `REQUIREMENTS-APP.md` lines 21-145 (filtered to target tags) plus per-tag counts from `AUDIT-APP.md`:

| Tag | Backend ops | MATCH | ✗ MISS | Coverage | Source |
|-----|------------:|------:|-------:|---------:|--------|
| **Backups** | 18 | 2 | 16 | 11% | AUDIT-APP.md:88-109 |
| **Admin** | 23 | 15 | 8 | 65% | AUDIT-APP.md:48-74 |
| **Branding** | 7 | 7 | 0 | 100% | AUDIT-APP.md:118-128 |
| **API Keys** | 4 | 4 | 0 | 100% | AUDIT-APP.md:28-35 |
| **Subscription** (singular) | 9 | 3 | 6 | 33% | AUDIT-APP.md:323-335 |
| **Subscriptions** (plural, tracker module) | 23 | 15 | 8 | 65% | AUDIT-APP.md:337-360 |
| **Statistics** | 7 | 4 | 3 | 57% | AUDIT-APP.md:311-321 |
| **TOTAL** | 91 | 50 | 41 | 55% | — |

**Phase 119 scope (per task brief):** Backups + Admin + Branding + API Keys + Subscriptions + Statistics.
Excludes `Subscription` (singular) which is part of the auth/billing cluster (covered by Phase 114 path constants). Includes `Subscriptions` (plural, tracker module).

**Adjusted Phase 119 total: 82 ops, 47 matched, 35 MISS, 57% coverage.**

---

## 2. Concrete Gap Lists (per tag, with severity)

### 2.1 Backups — 16 MISSes (HIGH)

| GAP | Method | Path | Severity | Notes |
|-----|--------|------|----------|-------|
| GAP-018 | GET | `/api/v1/backups/files` | HIGH | List user backup files — UI needs file picker/list |
| GAP-019 | GET | `/api/v1/backups/files/{id}` | HIGH | Download file — needed for restore flow |
| GAP-020 | DELETE | `/api/v1/backups/files/{id}` | HIGH | UI already has delete button (`admin_backup_screen.dart:195`) but calls wrong path |
| GAP-021 | GET | `/api/v1/backups/jobs` | MED | Job listing — UI uses inline poll |
| GAP-022 | GET | `/api/v1/backups/jobs/{id}` | LOW | Status polling already inline (`admin_repository.dart:444`) |
| GAP-023 | POST | `/api/v1/backups/jobs/{id}/cancel` | HIGH | Cancel button needed in UI for long jobs |
| GAP-024 | GET | `/api/v1/backups/modules` | MED | Module picker — UI currently hardcodes `['all']` (`admin_backup_screen.dart:67`) |
| GAP-025..029 | CRUD | `/api/v1/backups/schedules` | HIGH | Schedules UI exists (`admin_backup_screen.dart:378-463`) but calls `/api/v1/admin/backups/*` (drift) |
| GAP-030 | POST | `/api/v1/backups/schedules/{id}/test-destinations` | MED | No UI; missing test button |
| GAP-031,032 | GET/PUT | `/api/v1/backups/settings` | LOW | Swagger marks deprecated; skip |
| GAP-033 | POST | `/api/v1/backups/validate` | HIGH | Pre-import validation — needed before restore |

**Path drift note [VERIFIED: `admin_repository.dart:421,432,444,453,467,476,487,499,511`]:** The existing Flutter code calls `/api/v1/admin/backups/*` for ALL backup operations. Spec only exposes `/api/v1/backups/*` (no admin prefix). 8 of the 16 audit MISSes become MATCH once the inline strings are fixed; the other 8 are genuinely missing impls.

### 2.2 Admin — 8 MISSes (MED)

| GAP | Method | Path | Severity | Notes |
|-----|--------|------|----------|-------|
| GAP-008..011 | member/role mgmt | `/api/v1/admin/collections/{id}/members*` | MED | Constants already declared in `lib/core/api/group_api_paths.dart:49-59` but no repository methods |
| GAP-012 | POST | `/api/v1/admin/subscription/bulk-assign` | LOW | Bulk action — no UI yet |
| GAP-013 | GET | `/api/v1/admin/subscription/payments/{user_id}` | MED | Per-user payment view missing |
| GAP-014 | GET | `/api/v1/admin/subscription/usage/{user_id}` | MED | Per-user usage view missing |
| GAP-015 | GET | `/api/v1/admin/telemetry/summary` | LOW | Telemetry dashboard — defer |

[VERIFIED: `lib/features/admin/data/admin_repository.dart` does not implement any of the 8 admin MISS ops. Constants partially declared in `group_api_paths.dart`.]

### 2.3 Branding — 0 MISSes (COMPLETE)

[VERIFIED: All 7 endpoints wired in `admin_repository.dart:304-330`. `admin_branding_screen.dart` exposes logo upload, color/asset settings, help-links, support-links. **No work needed.**]

### 2.4 API Keys — 0 MISSes (COMPLETE)

[VERIFIED: All 4 endpoints wired in `lib/features/settings/data/settings_repository.dart:498-524`. UI lives in settings. **No work needed.**]

### 2.5 Subscriptions (tracker module, plural) — 8 MISSes (MED)

| GAP | Method | Path | Severity | Notes |
|-----|--------|------|----------|-------|
| GAP-072 | GET | `/api/v1/subscriptions/dashboard-insights` | MED | Constant exists (`subscription_tracker_api_paths.dart:23`) but not wired |
| GAP-073 | GET | `/api/v1/subscriptions/monthly-history` | MED | Same — constant exists (`subscription_tracker_api_paths.dart:33`) |
| GAP-074 | DELETE | `/api/v1/subscriptions/saved-views/{key}` | LOW | Constant exists (`subscription_tracker_api_paths.dart:88`) |
| GAP-075..077 | documents | `/api/v1/subscriptions/{id}/documents*` | MED | Constants exist (`subscription_tracker_api_paths.dart:80-84`) |
| GAP-078 | GET | `/api/v1/subscriptions/{id}/insights` | LOW | Constant exists (`subscription_tracker_api_paths.dart:76`) |
| GAP-079 | POST | `/api/v1/subscriptions/{id}/reactivate` | MED | Constant exists (`subscription_tracker_api_paths.dart:66`) |

**Key insight:** All 8 paths already have constants declared in `subscription_tracker_api_paths.dart:1-93` — **audit MISS is detection-only**, not missing constants. The fix is purely wiring the constants into repository methods.

### 2.6 Statistics — 3 MISSes (LOW)

| GAP | Method | Path | Severity | Notes |
|-----|--------|------|----------|-------|
| GAP-063 | GET | `/api/v1/groups/statistics` | LOW | Generic aggregate — no current UI consumer |
| GAP-064 | GET | `/api/v1/groups/statistics/locations` | LOW | **Impl exists** as inline string at `analytics_repository.dart:32`; needs path constant |
| GAP-065 | GET | `/api/v1/groups/statistics/tags` | LOW | **Impl exists** as inline string at `analytics_repository.dart:21`; needs path constant |

[VERIFIED: `lib/features/dashboard/data/analytics_repository.dart` has 4 of 7 endpoints implemented inline. The other 3 (statistics, locations, tags) — wait, locations and tags ARE implemented. Audit false positive (same regex issue Phase 114 noted). Only `groups/statistics` (no path suffix) is truly missing.]

---

## 3. Recommended MVP Fix Scope

Pattern follows Phase 114: path constants file + repository methods + tests; UI buttons only when no UI exists.

### Plan 119-00 — Path Constants TDD Baseline

Add 3 new path constant files (mirroring `auth_api_paths.dart` pattern):
- `lib/core/api/backups_api_paths.dart` — 16 constants + 4 builders (`schedule(id)`, `file(id)`, `job(id)`, `documentScheduleDestinations(id)`)
- `lib/core/api/admin_collections_api_paths.dart` — 4 builders (members/role/roles)
- `lib/core/api/statistics_api_paths.dart` — 7 constants (all 7 existing + future-proof)
- `lib/core/api/subscriptions_admin_paths.dart` — 8 constants for tracker MISS ops (reuse existing `subscription_tracker_api_paths.dart` where constants already declared)

**Tests:** `test/api/*_api_paths_test.dart` — constant value assertions only, 1 test per constant.

**Audit impact:** Audit walker Strategy-1 catches constants → 35 MISS drops to ~17 (only the no-impl gaps remain).

### Plan 119-01 — Backup Path Drift Fix + Missing Repository Methods

[VERIFIED gap] The Flutter admin backup functionality calls non-existent `/api/v1/admin/backups/*` paths. Fix:
- Replace 8 inline path strings in `admin_repository.dart:421-511` with `BackupsApiPaths.*` constants.
- Add repository methods for the 8 truly-missing impls (files CRUD, jobs cancel, modules, validate).
- Update `backup_controller.dart` to consume new methods.

### Plan 119-02 — Admin Collections Member Management + Subscription Extras

- Add 4 admin collection member/role methods to `admin_repository.dart` (members GET/DELETE, role PUT, roles GET).
- Wire into existing `admin_collections_screen.dart` (add "Members" tab — minimal sheet).
- Add 3 admin subscription endpoints (bulk-assign, payments, usage) — repository only, no UI.
- Wire 8 subscription_tracker constants into repository methods.

### Plan 119-03 — Statistics Constants + Verification

- Extract 3 inline strings from `analytics_repository.dart:21,32,100` to `StatisticsApiPaths` constants.
- Add 1 missing repository method for `groups/statistics`.
- Run audit + flutter analyze + flutter test.

---

## 4. Estimated File Count

| Category | Count |
|----------|------:|
| New path constants files | 4 |
| New test files | 4 |
| Modified repository files | 2 (`admin_repository.dart`, `analytics_repository.dart`) |
| Modified controller files | 1 (`backup_controller.dart`) |
| Modified UI files | 2 (`admin_backup_screen.dart`, `admin_collections_screen.dart`) |
| Modified existing constants (drift fixes) | 1 (`subscription_tracker_api_paths.dart`) |
| **TOTAL files touched** | **~14** |

LOC estimate: ~600 (constants + tests dominate, ~30% actual implementation).

---

## 5. Open Decisions for Planner

1. **Subscription singular tag** (GAP-066..071) — Phase 114 context notes these touch auth/billing. Skip from Phase 119 or include? Task brief lists only "Subscriptions" plural.
2. **Admin telemetry** (GAP-015) — LOW severity, no UI consumer. Defer?
3. **Backup deprecated settings endpoints** (GAP-031, 032) — skip per swagger deprecation.
4. **Subscription constants already declared** (8 paths) — pure wiring work, not new constants. Counts as compliance work even though audit only shows detection-gap.

---

**Summary:** 35 nominal MISSes across 6 tags → ~17 real impl gaps after de-dup. 4 new path constants files + 8 repository methods + minimal UI. ~14 files, ~600 LOC. Branding + API Keys already complete (skip).