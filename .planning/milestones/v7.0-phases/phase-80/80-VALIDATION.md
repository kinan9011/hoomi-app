# Phase 80: Utilities Advanced — Validation Architecture

## Wave 0 Unit Tests (created by Plan 80-00)

| File | Covers | Requirement |
|------|--------|-------------|
| `test/features/utilities/cost_engine_test.dart` | `CostEngineOut.fromJson`, balance color logic | UTIL-07 |
| `test/features/utilities/meter_stats_test.dart` | `MeterStatsOut.fromJson`, anomaly filtering | UTIL-08 |
| `test/features/utilities/utilities_dashboard_provider_test.dart` | primary meter selection logic | UTIL-09 |
| `test/features/utilities/csv_export_test.dart` | `_buildCsv` output correctness, RFC 4180 quoting | UTIL-10 |
| `test/features/utilities/ha_ingestion_test.dart` | `HaIngestionOut.fromJson`, null on 404 | UTIL-11 |

## Integration Sweep (Plan 80-05 Task 2)

- `flutter pub run build_runner build --delete-conflicting-outputs` → 0 errors
- `flutter gen-l10n` → all utilitiesCostEngine*, utilitiesStats*, utilitiesHa*, utilitiesWidget*, utilitiesCsvExport* getters present
- `flutter analyze` → 0 errors
- `flutter test test/app_smoke_test.dart` → PASS
- `flutter test test/features/utilities/` → PASS (all Wave 0 tests)

## Success Criteria Mapping

| SC | Verified by |
|----|-------------|
| 1 — Cost engine panel | test/features/utilities/cost_engine_test.dart + manual |
| 2 — Stats screen with chart | test/features/utilities/meter_stats_test.dart + manual |
| 3 — Dashboard widget | test/features/utilities/utilities_dashboard_provider_test.dart + manual |
| 4 — CSV export | test/features/utilities/csv_export_test.dart + manual |
| 5 — HA ingestion section | test/features/utilities/ha_ingestion_test.dart + manual |
