# Phase 85: Utilities Parity — Context

**Gathered:** 2026-07-11
**Status:** Planning complete

## Audit Summary

Flutter utilities feature (`lib/features/utilities/`) compared against `Hoomi-Test/hoomi/modules/utilities/` (backend Go + Vue frontend + docs/api).

**Coverage:**
- API endpoints: 13/30
- Models: ~30% aligned (Flutter contract model is structurally different from backend)
- UI: ~52/96 Vue features

## Findings

### Critical Bugs (must fix)

1. **Wrong URL paths** — `fetchContract/updateContract/deleteContract` hit `/meters/{m}/contracts/{c}` but backend uses `/contracts/{c}`. Same bug for `updateDevice/deleteDevice` (uses `/meters/{m}/devices/{d}` instead of `/devices/{d}`).
2. **Invented endpoints** — `fetchCostEngine` → `/cost-engine` and `fetchHaIngestion` → `/ha-ingestion` have NO backend equivalent. `utilities_cost_engine_screen.dart` and `_HaIngestionCard` widget depend on them.
3. **Missing models** — `PrepaymentAdjustment`, `MeterPayment`, stats sub-types (`CostResult`, `Projection`, `TimeSeriesBucket`, `DeviceBreakdownItem`, `AnomalyOut`) all missing from Flutter.
4. **Divergent contract model** — Flutter uses `allowanceAmount + allowanceUnit + billingCycle + costTierRules + startDate/endDate`. Backend uses 20+ fields: `billingModel, provider, currency, periodKind, basePrice, includedUnits, unitRate, standingChargeCycle, prepaymentCycle, autoRenew, allowanceWarnPercent, ...`. Cost engine can't model real German Strom tariffs without the full shape.

### Missing Features

- API: prepayments CRUD, payments CRUD, PATCH reading, CSV export, CSV import, ingest (11 endpoints)
- UI: search + type filter on list, balance/cost badge on cards, edit/delete readings, CSV import/export sheets, payments + prepayments sections on detail, dashboard widgets (4), onboarding deep links, billing-model selector, currency selector, prior-period comparison, peak/total stats tiles, dual y-axis chart, meter-number field, auto-unit per type

### Honour Divergences

- `allowanceWarnPercent` always returned by backend — Flutter types must include it
- `MeterReadingOut.anomaly` / `resetFlag` are Vue-only — don't model on Flutter
- `MeterUpdate.icon` / `meterNumber` use legacy clear-on-empty — send current values back when updating other fields
- `MeterCreate.active` defaults true server-side — Flutter should default to true
- `StatsGranularity` = `day | week | month | quarter | year`
- Readings pagination = `page + pageSize` (fixed 50), response `{ page, pageSize, total, items }`

## Decisions

### Scope
- Full scope: fix bugs + align models + all missing UI features (not just bug fixes)
- 11 sub-phases (85-01 through 85-11)

### Dead Features
- Delete `CostEngineOut`, `HaIngestionOut`, `HaDeviceBreakdown`, `fetchCostEngine`, `fetchHaIngestion`, `utilities_cost_engine_screen.dart`, `_HaIngestionCard`
- Replace usage with real `/stats` endpoint data

### Contract Model
- Full backend shape — replace Flutter's simple `allowanceAmount/cycle/costTierRules` with the 20-field backend shape (required for cost engine fidelity)

### Execution
- Plan only, no execution yet

## Reference Sources

- `Hoomi-Test/hoomi/modules/utilities/docs/api/*.md`
- `Hoomi-Test/hoomi/modules/utilities/frontend/types/utilities.ts`
- `Hoomi-Test/hoomi/modules/utilities/frontend/api/utilities.ts`
- `Hoomi-Test/hoomi/modules/utilities/frontend/components/Utilities/*.vue`
- `Hoomi-Test/hoomi/modules/utilities/frontend/locales/en.json`