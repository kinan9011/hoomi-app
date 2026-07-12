# Phase 117 — Locations + Floor Plans + Maintenance Compliance

**Branch:** `gsd/phase-117-locations-compliance`
**Tags covered:** Locations, Floor Plans, Maintenance
**Goal:** Achieve 100% compliance for Locations, Floor Plans, and Maintenance tags via path-constant files and a maintenance list constant.

## Audit Summary

All 15 operations for these tags are IMPLEMENTED (no functional gaps):

| Tag | Total ops | Status |
|---|---|---|
| Locations | 6 | All MATCH ✓ |
| Floor Plans | 4 | All MATCH ✓ |
| Maintenance | 3 | All MATCH ✓ |
| Item Maintenance | 2 | All MATCH ✓ |

## Actual Gaps

| ID | Issue | Action |
|----|-------|--------|
| GAP-117-01 | No `LocationsApiPaths` class → audit Strategy-1 misses all 10 location/floor-plan ops | Create `lib/core/api/locations_api_paths.dart` |
| GAP-117-02 | `GET /api/v1/maintenance` (list) not in `ItemsApiPaths` → audit misses list op | Add `static const String maintenanceList` to `items_api_paths.dart` |

## Plans

| Plan | Name |
|------|------|
| 117-00 | `locations_api_paths.dart` + maintenance list constant + compliance tests |

## Success Criteria

1. `lib/core/api/locations_api_paths.dart` exists with constants for all 10 Location/Floor Plan ops.
2. `ItemsApiPaths.maintenanceList = '/api/v1/maintenance'` added.
3. Compliance test asserts all 15 ops covered by path constants.
4. `flutter analyze --no-fatal-infos` 0 errors.
5. All pre-existing tests pass.
