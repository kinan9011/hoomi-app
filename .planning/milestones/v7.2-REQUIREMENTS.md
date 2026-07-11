# Requirements: Hoomi Flutter App — v7.2 Utilities Parity

**Defined:** 2026-07-11
**Milestone:** v7.2 Utilities Parity
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v7.2 Requirements

Requirements for milestone v7.2 — bring `lib/features/utilities/` to full parity with `Hoomi-Test/hoomi/modules/utilities/`. Flutter-only changes; backend is source of truth.

### Bug Fixes

- [x] **BFIX-01**: Contract endpoints use `/contracts/{c}` (not `/meters/{m}/contracts/{c}`); device endpoints use `/devices/{d}` (not `/meters/{m}/devices/{d}`)
- [x] **BFIX-02**: Invented endpoints `fetchCostEngine` → `/cost-engine` and `fetchHaIngestion` → `/ha-ingestion` deleted; no references in codebase
- [x] **BFIX-03**: Dead code removed: `CostEngineOut`, `HaIngestionOut`, `HaDeviceBreakdown`, `utilities_cost_engine_screen.dart`, `_HaIngestionCard`, related provider

### Model Alignment

- [x] **MOD-01**: `MeterContractCreate`/`Out`/`Update` use full backend 20-field shape (`billingModel`, `provider`, `currency`, `periodKind`, `periodStart`, `validFrom`, `validUntil`, `autoRenew`, `basePrice`, `includedUnits`, `unitRate`, `standingCharge`, `standingChargeCycle`, `prepaymentAmount`, `prepaymentCycle`, `notes`, `allowanceWarnPercent`, …)
- [x] **MOD-02**: `PrepaymentAdjustmentCreate`/`Out`/`Update` Freezed models defined and generated
- [x] **MOD-03**: `MeterPaymentCreate`/`Out`/`Update` Freezed models defined and generated
- [x] **MOD-04**: Stats sub-types defined: `CostResult`, `Projection`, `TimeSeriesBucket`, `DeviceBreakdownItem`, `AnomalyOut`
- [x] **MOD-05**: `MeterStatsOut` matches real backend shape (`periodStart`, `periodEnd`, `consumed`, `costToDate`, `prepaidToDate`, `balance`, `projection`, `deviceBreakdown`, `timeSeries`, `anomalies`, `comparison?`)
- [x] **MOD-06**: `StatsGranularity` enum (day/week/month/quarter/year) and `StatsQuery` freezed added
- [x] **MOD-07**: `ReadingsPage` uses `items` + `page` + `pageSize` (fixed 50 per page)
- [x] **MOD-08**: `MeterType` enum extended with `heat`, `solar`; `MeterCreate` adds `meterNumber?`, `notes`; `MeterUpdate` adds `meterNumber?`; `MeterOut` adds `groupId`, `meterNumber?`, `active`, `lastReadingAt?`
- [x] **MOD-09**: `MeterReadingCreate` adds `deviceId?`, renames `recordedAt` → `readingAt`, adds `source`; `MeterReadingOut` adds `deviceId`, `readingType`, `readingAt`, `source`, `externalId`, `updatedAt` (no `anomaly`/`resetFlag`)
- [x] **MOD-10**: `MeterDeviceCreate`/`Update` use partial backend shape (no `powerWatts`, no `notes`); `ReadingSource` enum (api/homeassistant/import) added
- [x] **MOD-11**: `BillingCycle` enum deleted (replaced by `PeriodKind`, `StandingChargeCycle`, `PrepaymentCycle`); `ReadingMode` renamed to `ReadingType`; `AnnotatedReading` deleted

### API Coverage (30/30 endpoints)

- [x] **API-01**: `fetchPrepayments(contractId)`, `createPrepayment`, `patchPrepayment`, `deletePrepayment` wired
- [x] **API-02**: `fetchPayments(contractId)`, `createPayment`, `patchPayment`, `deletePayment` wired
- [x] **API-03**: `patchReading(meterId, readingId, req)` wired
- [x] **API-04**: `exportReadingsCsv(meterId, {from, to})` returns file (bytes → share via SharePlus)
- [x] **API-05**: `importReadings(meterId, rows)` accepts ≤1000/req; response `{imported, failed:[{row,error}]}`
- [x] **API-06**: `ingestReadings(items, apiKey: ...)` with `X-API-Key` header (separate Dio or header override)
- [x] **API-07**: `fetchMeterStats(meterId, {StatsQuery? query})` accepts query params (period, granularity, compare)
- [x] **API-08**: Mocktail tests cover all 30 endpoints (added + path-fixed) in `test/features/utilities/utilities_repository_test.dart`

### Detail Screen

- [x] **DET-01**: Detail screen shows stats summary 5 tiles: Consumed, MTD cost, Prepaid-to-date, Prepayment balance, Projected settlement
- [x] **DET-02**: Prior-period delta strip shows consumption % + cost %
- [x] **DET-03**: Devices section lists each device with consumption + entry to DevicePanel
- [x] **DET-04**: Contracts section embedded with ContractEditor
- [x] **DET-05**: Readings section shows date/value/type/source rows; per-row edit/delete; pagination; Download CSV + Import CSV buttons
- [x] **DET-06**: Prepayment adjustments section: list with edit/delete + inline add form
- [x] **DET-07**: Manual payments section: list with edit/delete + total + inline add form
- [x] **DET-08**: CSV import sheet accepts pasted CSV text, validates header, shows preview, displays `imported` + per-row errors, offers "Download template"
- [x] **DET-09**: CSV export triggers share sheet with real `.csv` file (Dio bytes + temp file + SharePlus)

### List Screen

- [x] **LIST-01**: Debounced search input filters meters by name (case-insensitive)
- [x] **LIST-02**: Type filter chips per `MeterType` (multi-select); persists via GoRouter query params (`?type=electricity,gas`)
- [x] **LIST-03**: Distinct "no matches" empty state with "Clear filters" button
- [x] **LIST-04**: `MeterCard` displays type icon + colored circle, name, type label, consumption, balance (signed), cost-to-date, chevron
- [x] **LIST-05**: Balance status badge (ok / warning / shortfall / unknown) with dot color
- [x] **LIST-06**: Loading skeleton with 3 stacked card-shaped placeholders
- [x] **LIST-07**: Stats pre-fetch: `UtilitiesMetersController.load()` does `Future.wait` over meters calling `fetchMeterStats`

### Contract Editor

- [x] **CTR-01**: Billing model radio cards (`per_unit` / `allowance` / `flat_rate`) with descriptions
- [x] **CTR-02**: Provider (required), contract number (optional, ≤64), currency picker (EUR/USD/GBP/CHF + override)
- [x] **CTR-03**: Period kind dropdown (monthly/quarterly/yearly); period start + valid from + valid until DatePickers (validFrom ≤ validUntil, no future)
- [x] **CTR-04**: Auto-renew checkbox
- [x] **CTR-05**: Base price (allowance + flat_rate); included units (allowance only); unit rate (label flips to "Overage rate" when billingModel=allowance)
- [x] **CTR-06**: Standing charge + cycle dropdown (none/daily/monthly/yearly); hidden for flat_rate
- [x] **CTR-07**: Prepayment amount + cycle dropdown
- [x] **CTR-08**: Allowance warn percent slider (50–100, default 90)
- [x] **CTR-09**: Notes multiline field (≤500)
- [x] **CTR-10**: Currency-aware formatting via `NumberFormat.simpleCurrency(name: currency)`
- [x] **CTR-11**: `MeterContractCreate` includes `meterId`; sends `allowanceWarnPercent` on create + update
- [x] **CTR-12**: Contract list shows provider, billing model label, cycle label, currency-formatted amounts, active badge; swipe-to-delete with confirmation

### Stats Screen

- [x] **STAT-01**: Custom date range picker (two DatePickers + Apply; no future; from < to)
- [x] **STAT-02**: Period set `1d / 7d / 1m / 3m / 1y / year / max / Custom`; auto-granularity (≤2 days → day, ≤90 → day, ≤365 → week, >365 → month/quarter/year)
- [x] **STAT-03**: Stats tiles above chart: Total usage, Average bucket, Peak usage (with peak date)
- [x] **STAT-04**: Show-cost overlay toggle adds second dashed line on right y-axis (fl_chart `dashArray`)
- [x] **STAT-05**: Dual y-axis chart (per-bar y-axis)
- [x] **STAT-06**: Device breakdown panel below chart: list each device with consumption + horizontal percentage bar
- [x] **STAT-07**: Anomalies count badge in section heading (`anomalies.length`)
- [x] **STAT-08**: Prior-period comparison toggle fetches `fetchMeterStats(meterId, query: StatsQuery(compare: 'prior'))` and shows delta strip
- [x] **STAT-09**: Distinct empty state when no time-series data
- [x] **STAT-10**: Semantic labels on chart, peak tile, period tabs

### Dashboard Widgets

- [x] **DASH-01**: Multi-Meter Summary widget — list of meters with icon, name, type, cost-to-date, balance badge; tap → meter detail
- [x] **DASH-02**: Consumption Trend sparkline widget — per-meter sparkline from `MeterStatsOut.timeSeries` (last 6 buckets)
- [x] **DASH-03**: Cost Breakdown doughnut widget — meter selector dropdown; `baseCost`/`overageCost`/`standingCost` segments
- [x] **DASH-04**: Ingestion Health widget — list meters with `lastReadingAt`; badge "Fresh" (≤24h) / "Stale" (>24h)
- [x] **DASH-05**: All 4 widgets registered in dashboard registry; honor `module.json` `dashboard` block

### Polish

- [x] **POL-01**: Onboarding deep links after meter creation: route to `/utilities/{id}?openReading=1` or `?openContract=1`; detail screen auto-opens reading sheet / contract form
- [x] **POL-02**: Meter number field on create form; validates ≤64
- [x] **POL-03**: Auto-unit suggestion per type: electricity/heating/solar → `kWh`; gas/water → `m³` (respects manual override)
- [x] **POL-04**: Create-and-add flow — secondary button "Create and add another"; stays on form with name/unit cleared, type preserved
- [x] **POL-05**: Max-length enforcement: name ≤255, meter number ≤64, notes ≤500 (use `TextField.maxLength`)
- [x] **POL-06**: Inline meter editor on detail page (move from separate edit route to inline `ExpansionTile`)

### Localization

- [x] **L10N-01**: All new strings added to `app_en.arb`, `app_de.arb`, `app_ar.arb` (target ~80 keys per Vue locale)

### E2E Verification

- [x] **VER-01**: `flutter analyze --no-fatal-infos` → 0 issues (limited to `lib/features/utilities/` + `test/features/utilities/`; full-repo analyze has pre-existing unrelated failures — see Phase 85-11 SUMMARY)
- [x] **VER-02**: `dart run build_runner build --delete-conflicting-outputs` → success (3 outputs written)
- [x] **VER-03**: `dart format --set-exit-if-changed lib/` → clean (drift fixed in 85-11 commit for `lib/features/utilities/` + `test/features/utilities/`)
- [x] **VER-04**: `flutter test test/features/utilities/` → all green (59/59 pass after 85-11)
- [x] **VER-05**: Integration test: create-meter → add-contract → add-reading → view-stats (mocktail against repo layer) — `test/features/utilities/utilities_happy_path_integration_test.dart`
- [ ] **VER-06**: Manual smoke checklist complete (create meter → stats fetch → add contract with allowance → add reading → CSV export → device with externalId → ingest → prepayment + payment CRUD → dashboard widgets) — *human_needed; deferred to verification phase close*

## Future Requirements

Deferred to future milestones.

### Utilities v3 (post-parity)

- **UTIL2-F01**: HomeAssistant automation setup wizard (data + endpoint wired; wizard is separate phase)
- **UTIL2-F02**: Bidirectional HomeAssistant sync (read-only ingest only in v7.2)
- **UTIL2-F03**: Multi-tenant permission UI beyond group scoping
- **UTIL2-F04**: Backup/restore UI for utilities data (covered by core module; no Flutter surface change in v7.2)

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend implementation changes | Backend is source of truth per `divergences.md`; Flutter-only milestone |
| HomeAssistant automation setup wizard | Deferred — read-only ingest display only |
| Multi-tenant permission UI beyond group scoping | Deferred — group scoping sufficient for v7.2 |
| Backup/restore UI for utilities data | Covered by core module; no Flutter surface change |
| Backend changes for utilities module | Flutter-only scope; backend = source of truth |

## Traceability

Maps requirements to roadmap phases. Updated after roadmap creation.

| Requirement | Phase (sub-plan) | Status |
|-------------|------------------|--------|
| BFIX-01..03 | 85-01 (path fixes + dead-feature deletion) | ✅ Complete 2026-07-11 |
| MOD-01..11 | 85-02 (model alignment) | ✅ Complete 2026-07-11 |
| API-01..08 | 85-03 (repository: add 11 endpoints) | ✅ Complete 2026-07-11 |
| (controllers) | 85-04 (prepayment/payment/reading/CSV controllers) | ✅ Complete 2026-07-11 |
| DET-01..09, CTR-11, POL-06 | 85-05 (detail screen sections + CSV sheets) | ✅ Complete 2026-07-11 |
| LIST-01..07 | 85-06 (list screen search/filter/stats) | ✅ Complete 2026-07-11 |
| CTR-01..12 | 85-07 (contract editor full shape) | ✅ Complete 2026-07-11 |
| STAT-01..10 | 85-08 (stats screen advanced) | ✅ Complete 2026-07-11 |
| DASH-01..05 | 85-09 (dashboard widgets) | ✅ Complete 2026-07-11 |
| POL-01..05, L10N-01 | 85-10 (polish + onboarding deep links) | ✅ Complete 2026-07-11 |
| VER-01..05 | 85-11 (E2E verification) | ✅ Complete 2026-07-11 |
| VER-06 | 85-11 (manual smoke) | 🟡 human_needed |

**Coverage:**
- v7.2 requirements: 78 total (BFIX 3 + MOD 11 + API 8 + DET 9 + LIST 7 + CTR 12 + STAT 10 + DASH 5 + POL 6 + L10N 1 + VER 6)
- Mapped to phases: 78 ✓
- Complete: 77/78 (VER-06 deferred to human smoke verification)
- Unmapped: 0 ✓

---
*Requirements defined: 2026-07-11*
*Last updated: 2026-07-11 — Phase 85 complete (sub-plans 85-01..85-11); 77/78 reqs green; VER-06 deferred to manual smoke verification*