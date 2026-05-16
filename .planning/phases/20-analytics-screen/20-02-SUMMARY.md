---
phase: 20
plan: "02"
subsystem: analytics
tags: [freezed, riverpod, dio, l10n, data-layer]
dependency_graph:
  requires: [20-01]
  provides: [analytics-models, analytics-repository, analytics-arb-keys]
  affects: [20-03]
tech_stack:
  added: []
  patterns: [freezed, _guard(), Provider-wiring, list-response-pattern]
key_files:
  created:
    - lib/features/analytics/models/analytics_models.dart
    - lib/features/analytics/models/analytics_models.freezed.dart
    - lib/features/analytics/models/analytics_models.g.dart
    - lib/features/analytics/data/analytics_repository.dart
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "ItemSummary imported from items/models, not re-declared in analytics"
  - "_nullableDateTimeFromJson copied verbatim from dashboard_models"
  - "List endpoints use .whereType<Map<String,dynamic>>() for null-safe mapping"
metrics:
  duration: "~8 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 20 Plan 02: Analytics Models, Repository, and ARB Keys Summary

7 freezed analytics models + real HTTP repository using _guard() + 25 ARB keys in EN and AR.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Replace stub models with freezed + build_runner | 0a91d16 | analytics_models.dart, .freezed.dart, .g.dart |
| 2 | Replace stub repository + add ARB keys | 36b254a | analytics_repository.dart, app_en.arb, app_ar.arb |

## What Was Built

**analytics_models.dart** — 7 freezed classes:
- `TagStat`: id, name, total (double)
- `LocationStat`: id, name, total (double)
- `ValueOverTimeEntry`: date (DateTime?), value, name
- `ValueOverTime`: priceAtStart, priceAtEnd, start, end, entries list
- `MaintenanceCostByPeriod`: period, total
- `LendingSummary`: id, itemId, borrowerName, lentDate, expectedReturnDate, notes
- `ActiveLendingResponse`: count, items list

**analytics_repository.dart** — 7 real HTTP methods:
1. `fetchTagStats()` → GET /api/v1/groups/statistics/tags
2. `fetchLocationStats()` → GET /api/v1/groups/statistics/locations
3. `fetchMostExpensive()` → GET /api/v1/groups/statistics/most-expensive?limit=10
4. `fetchWarrantyExpiring()` → GET /api/v1/groups/statistics/warranty-expiring?days=30
5. `fetchActiveLending()` → GET /api/v1/lending/active-count
6. `fetchMaintenanceCosts()` → GET /api/v1/groups/statistics/maintenance-costs?months=12
7. `fetchPurchasePrice(start, end)` → GET /api/v1/groups/statistics/purchase-price

**ARB keys** — 25 new keys added to both app_en.arb and app_ar.arb (28 total analytics keys each).

## Verification

- `dart run build_runner build --delete-conflicting-outputs` — 0 errors, wrote 459 outputs
- `flutter analyze lib/features/analytics/` — 0 errors (1 info: curly_braces in generated helper)
- `grep '"analytics' lib/l10n/app_en.arb | wc -l` — 28 (3 pre-existing + 25 new)
- `grep '"analytics' lib/l10n/app_ar.arb | wc -l` — 28

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — all models have fromJson, all repository methods make real HTTP calls.

## Threat Surface Scan

No new trust boundaries introduced beyond what is in the plan's threat model.
All 7 endpoints authenticated via existing Bearer middleware (T-20-03: accepted).
fetchPurchasePrice start/end params are String inputs from AnalyticsPeriod enum
(T-20-02: mitigated by design — no raw user input reaches HTTP call).

## Self-Check: PASSED

- lib/features/analytics/models/analytics_models.dart — FOUND
- lib/features/analytics/models/analytics_models.freezed.dart — FOUND
- lib/features/analytics/models/analytics_models.g.dart — FOUND
- lib/features/analytics/data/analytics_repository.dart — FOUND
- Commits 0a91d16 and 36b254a — FOUND
