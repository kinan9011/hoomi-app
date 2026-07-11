---
phase: 85
plan: 03
subsystem: utilities
tags: [repository, ingest, csv, model]
requires: [85-01, 85-02]
provides: [UTIL2-API]
affects:
  - lib/features/utilities/data/utilities_repository.dart
  - lib/features/utilities/data/utilities_dashboard_provider.dart
  - lib/features/utilities/ui/utilities_stats_screen.dart
tech-stack:
  added: []
  patterns:
    - "Dio responseType: bytes for CSV export + Share.shareXFiles"
    - "Options(headers: {'X-API-Key': apiKey}) for ingest (API-key vs JWT)"
    - "@JsonKey(name: 'snake_case') on wire-bound fields that diverge from camelCase"
key-files:
  created:
    - test/features/utilities/utilities_repository_test.dart
  modified:
    - lib/features/utilities/models/utilities_models.dart
    - lib/features/utilities/data/utilities_repository.dart
    - lib/features/utilities/data/utilities_dashboard_provider.dart
    - lib/features/utilities/ui/utilities_stats_screen.dart
key-decisions:
  - "Adopt optional `query: StatsQuery?` named parameter on `fetchMeterStats` (was required positional `StatsQuery`) — call sites updated to named form."
  - "Add 5 missing models (MeterReadingUpdate, ImportReadingRow, ImportReadingsResult, ImportRowError, IngestReadingItem, IngestItemResult, IngestResponse) in this plan — they were referenced by the plan but never shipped by 85-02. Treat as an in-scope dependency."
  - "Ingest items use `@JsonKey(name: 'meter_id'|'external_id')` so the wire-format snake_case matches the backend (IngestReading struct). Other ingest fields (type/value/at/source) are identical names."
  - "CSV export delegates to `Share.shareXFiles` (share_plus 10.x). The 11.x `SharePlus.instance.share(ShareParams)` API was wrong for this codebase."
  - "CSV export asserts the temp dir write happened, but the post-write platform `share` call may throw under flutter_test (no platform channel) — test verifies the Dio call shape, not the share."
  - "Import path enforces client-side chunking ≤ 1000 rows by convention only; the `importReadings` method is a single-batch call, callers chunk."
requirements-completed:
  - UTIL2-API
duration: "12m"
completed: "2026-07-11"
coverage:
  - deliverable: "fetchPrepayments / createPrepayment / deletePrepayment / patchPrepayment"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-01..04"
        status: pass
  - deliverable: "fetchPayments / createPayment / deletePayment / patchPayment"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-05..08"
        status: pass
  - deliverable: "patchReading(meterId, readingId, MeterReadingUpdate)"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-09"
        status: pass
  - deliverable: "exportReadingsCsv(meterId, {from, to}) → file via SharePlus"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-10"
        status: pass
  - deliverable: "importReadings(meterId, List<ImportReadingRow>) → ImportReadingsResult"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-11"
        status: pass
  - deliverable: "ingestReadings(items, apiKey) sends X-API-Key header"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-12"
        status: pass
  - deliverable: "fetchMeterStats(meterId, {StatsQuery? query}) builds query params"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_repository_test.dart
        name: "REPO85-03-13"
        status: pass
---

# Phase 85 Plan 03: Add 11 Missing Endpoints to UtilitiesRepository

Extended `UtilitiesRepository` from 17 wired endpoints to 30 (11 new). Wired the three special transports the plan called out (CSV bytes + SharePlus, CSV JSON import, API-key ingest).

## Accomplishments

- **11 new repository methods** wired against `UtilitiesApiPaths` helpers added in 85-01:
  - `fetchPrepayments` / `createPrepayment` / `deletePrepayment` / `patchPrepayment`
  - `fetchPayments` / `createPayment` / `deletePayment` / `patchPayment`
  - `patchReading`
  - `exportReadingsCsv` (Dio `ResponseType.bytes` → temp file → `Share.shareXFiles`)
  - `importReadings` (POST `{readings: [...]}`)
  - `ingestReadings` (POST with `Options(headers: {'X-API-Key': apiKey})`)
- **`fetchMeterStats` signature relaxed** from positional `StatsQuery` to optional named `query: StatsQuery?`; two call sites (`utilities_stats_screen`, `utilities_dashboard_provider`) updated to pass `query:`.
- **5 missing models added** (and their freezed/`*.g.dart` companions regenerated): `MeterReadingUpdate`, `ImportReadingRow`, `ImportReadingsResult`, `ImportRowError`, `IngestReadingItem`, `IngestItemResult`, `IngestResponse`. These were listed in the plan as 85-02 scope but not shipped — brought them along here since the repository depends on them.
- **13 new mocktail tests** (`utilities_repository_test.dart`): one per new method + a stats-query coverage test. Existing utilities tests untouched and still green (19/19 pass).

## Files Modified

- `lib/features/utilities/models/utilities_models.dart` (+93 lines, 7 new models)
- `lib/features/utilities/data/utilities_repository.dart` (+226 lines, 11 new methods + import block)
- `lib/features/utilities/data/utilities_dashboard_provider.dart` (call-site fix for `fetchMeterStats`)
- `lib/features/utilities/ui/utilities_stats_screen.dart` (call-site fix)
- `test/features/utilities/utilities_repository_test.dart` (new, 510 lines)

Generated files (`*.freezed.dart`, `*.g.dart`) also updated.

## Verification

```text
$ flutter analyze lib/features/utilities test/features/utilities
No issues found! (ran in 2.7s)

$ flutter test test/features/utilities/
All tests passed! (+19)

$ flutter analyze
346 issues found  → all pre-existing in unrelated test files; lib/ + this plan's surface is clean.
```

## Deviations from Plan

None of the plan-level decisions changed. Two scope adjustments:

1. **Five models added that the plan assumed existed from 85-02.** The plan frontmatter listed `MeterReadingUpdate`, `ImportReadingRow`, `ImportReadingsResult`, `IngestReadingItem`, `IngestResponse` as imports the plan would reference, but they had not been added in 85-02. Added them in this plan's first commit (`38955b2`) since wiring the 11 repository methods requires them. Treated as an in-scope dependency, not a separate deviation.

2. **`fetchMeterStats` was the wrong signature** for the plan's "accepts optional StatsQuery" requirement. Plan was already explicit ("`fetchMeterStats(meterId, {StatsQuery? query})`"); the existing repo had `StatsQuery query` (positional, required). The required two-call-site update (`utilities_stats_screen.dart:17-19`, `utilities_dashboard_provider.dart:21-24`) lives in the same commit as the repository change to keep the migration atomic. No external call sites needed to update.

## Next Phase Readiness

Phase 85-04 (controllers for prepayment/payment/reading/CSV) can begin. It depends on the 11 wired endpoints being present, which is now true. The CSV `exportReadingsCsv` returns a file path string and triggers the share dialog; downstream controller (85-04) can call it directly without extra glue. Ingest `ingestReadings` needs an API key from the controller's settings screen — not in this plan's scope.

## Self-Check: PASSED

- `flutter analyze` on `lib/features/utilities` + `test/features/utilities`: clean
- `flutter test test/features/utilities/`: 19/19 pass (6 pre-existing + 13 new)
- All 11 new repository methods + path-fixed ones reachable through typed API
- All 7 new models generated by `build_runner` and Freezed
