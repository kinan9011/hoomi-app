# Requirements: Hoomi Flutter App — v7.2 Utilities Parity

**Defined:** 2026-07-11
**Milestone:** v7.2 Utilities Parity
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v7.2 Requirements

Requirements for milestone v7.2 — bring `lib/features/utilities/` to full parity with `Hoomi-Test/hoomi/modules/utilities/`. Flutter-only changes; backend is source of truth.

### Bug Fixes

- [ ] **BFIX-01**: Contract endpoints use `/contracts/{c}` (not `/meters/{m}/contracts/{c}`); device endpoints use `/devices/{d}` (not `/meters/{m}/devices/{d}`)
- [ ] **BFIX-02**: Invented endpoints `fetchCostEngine` → `/cost-engine` and `fetchHaIngestion` → `/ha-ingestion` deleted; no references in codebase
- [ ] **BFIX-03**: Dead code removed: `CostEngineOut`, `HaIngestionOut`, `HaDeviceBreakdown`, `utilities_cost_engine_screen.dart`, `_HaIngestionCard`, related provider

### Model Alignment

- [ ] **MOD-01**: `MeterContractCreate`/`Out`/`Update` use full backend 20-field shape (`billingModel`, `provider`, `currency`, `periodKind`, `periodStart`, `validFrom`, `validUntil`, `autoRenew`, `basePrice`, `includedUnits`, `unitRate`, `standingCharge`, `standingChargeCycle`, `prepaymentAmount`, `prepaymentCycle`, `notes`, `allowanceWarnPercent`, …)
- [ ] **MOD-02**: `PrepaymentAdjustmentCreate`/`Out`/`Update` Freezed models defined and generated
- [ ] **MOD-03**: `MeterPaymentCreate`/`Out`/`Update` Freezed models defined and generated
- [ ] **MOD-04**: Stats sub-types defined: `CostResult`, `Projection`, `TimeSeriesBucket`, `DeviceBreakdownItem`, `AnomalyOut`
- [ ] **MOD-05**: `MeterStatsOut` matches real backend shape (`periodStart`, `periodEnd`, `consumed`, `costToDate`, `prepaidToDate`, `balance`, `projection`, `deviceBreakdown`, `timeSeries`, `anomalies`, `comparison?`)
- [ ] **MOD-06**: `StatsGranularity` enum (day/week/month/quarter/year) and `StatsQuery` freezed added
- [ ] **MOD-07**: `ReadingsPage` uses `items` + `page` + `pageSize` (fixed 50 per page)
- [ ] **MOD-08**: `MeterType` enum extended with `heat`, `solar`; `MeterCreate` adds `meterNumber?`, `notes`; `MeterUpdate` adds `meterNumber?`; `MeterOut` adds `groupId`, `meterNumber?`, `active`, `lastReadingAt?`
- [ ] **MOD-09**: `MeterReadingCreate` adds `deviceId?`, renames `recordedAt` → `readingAt`, adds `source`; `MeterReadingOut` adds `deviceId`, `readingType`, `readingAt`, `source`, `externalId`, `updatedAt` (no `anomaly`/`resetFlag`)
- [ ] **MOD-10**: `MeterDeviceCreate`/`Update` use partial backend shape (no `powerWatts`, no `notes`); `ReadingSource` enum (api/homeassistant/import) added
- [ ] **MOD-11**: `BillingCycle` enum deleted (replaced by `PeriodKind`, `StandingChargeCycle`, `PrepaymentCycle`); `ReadingMode` renamed to `ReadingType`; `AnnotatedReading` deleted

### API Coverage (30/30 endpoints)

- [ ] **API-01**: `fetchPrepayments(contractId)`, `createPrepayment`, `patchPrepayment`, `deletePrepayment` wired
- [ ] **API-02**: `fetchPayments(contractId)`, `createPayment`, `patchPayment`, `deletePayment` wired
- [ ] **API-03**: `patchReading(meterId, readingId, req)` wired
- [ ] **API-04**: `exportReadingsCsv(meterId, {from, to})` returns file (bytes → share via SharePlus)
- [ ] **API-05**: `importReadings(meterId, rows)` accepts ≤1000/req; response `{imported, failed:[{row,error}]}`
- [ ] **API-06**: `ingestReadings(items, apiKey: ...)` with `X-API-Key` header (separate Dio or header override)
- [ ] **API-07**: `fetchMeterStats(meterId, {StatsQuery? query})` accepts query params (period, granularity, compare)
- [ ] **API-08**: Mocktail tests cover all 30 endpoints (added + path-fixed) in `test/features/utilities/utilities_repository_test.dart`

### Detail Screen

- [ ] **DET-01**: Detail screen shows stats summary 5 tiles: Consumed, MTD cost, Prepaid-to-date, Prepayment balance, Projected settlement
- [ ] **DET-02**: Prior-period delta strip shows consumption % + cost %
- [ ] **DET-03**: Devices section lists each device with consumption + entry to DevicePanel
- [ ] **DET-04**: Contracts section embedded with ContractEditor
- [ ] **DET-05**: Readings section shows date/value/type/source rows; per-row edit/delete; pagination; Download CSV + Import CSV buttons
- [ ] **DET-06**: Prepayment adjustments section: list with edit/delete + inline add form
- [ ] **DET-07**: Manual payments section: list with edit/delete + total + inline add form
- [ ] **DET-08**: CSV import sheet accepts pasted CSV text, validates header, shows preview, displays `imported` + per-row errors, offers "Download template"
- [ ] **DET-09**: CSV export triggers share sheet with real `.csv` file (Dio bytes + temp file + SharePlus)

### List Screen

- [ ] **LIST-01**: Debounced search input filters meters by name (case-insensitive)
- [ ] **LIST-02**: Type filter chips per `MeterType` (multi-select); persists via GoRouter query params (`?type=electricity,gas`)
- [ ] **LIST-03**: Distinct "no matches" empty state with "Clear filters" button
- [ ] **LIST-04**: `MeterCard` displays type icon + colored circle, name, type label, consumption, balance (signed), cost-to-date, chevron
- [ ] **LIST-05**: Balance status badge (ok / warning / shortfall / unknown) with dot color
- [ ] **LIST-06**: Loading skeleton with 3 stacked card-shaped placeholders
- [ ] **LIST-07**: Stats pre-fetch: `UtilitiesMetersController.load()` does `Future.wait` over meters calling `fetchMeterStats`

### Contract Editor

- [ ] **CTR-01**: Billing model radio cards (`per_unit` / `allowance` / `flat_rate`) with descriptions
- [ ] **CTR-02**: Provider (required), contract number (optional, ≤64), currency picker (EUR/USD/GBP/CHF + override)
- [ ] **CTR-03**: Period kind dropdown (monthly/quarterly/yearly); period start + valid from + valid until DatePickers (validFrom ≤ validUntil, no future)
- [ ] **CTR-04**: Auto-renew checkbox
- [ ] **CTR-05**: Base price (allowance + flat_rate); included units (allowance only); unit rate (label flips to "Overage rate" when billingModel=allowance)
- [ ] **CTR-06**: Standing charge + cycle dropdown (none/daily/monthly/yearly); hidden for flat_rate
- [ ] **CTR-07**: Prepayment amount + cycle dropdown
- [ ] **CTR-08**: Allowance warn percent slider (50–100, default 90)
- [ ] **CTR-09**: Notes multiline field (≤500)
- [ ] **CTR-10**: Currency-aware formatting via `NumberFormat.simpleCurrency(name: currency)`
- [ ] **CTR-11**: `MeterContractCreate` includes `meterId`; sends `allowanceWarnPercent` on create + update
- [ ] **CTR-12**: Contract list shows provider, billing model label, cycle label, currency-formatted amounts, active badge; swipe-to-delete with confirmation

### Stats Screen

- [ ] **STAT-01**: Custom date range picker (two DatePickers + Apply; no future; from < to)
- [ ] **STAT-02**: Period set `1d / 7d / 1m / 3m / 1y / year / max / Custom`; auto-granularity (≤2 days → day, ≤90 → day, ≤365 → week, >365 → month/quarter/year)
- [ ] **STAT-03**: Stats tiles above chart: Total usage, Average bucket, Peak usage (with peak date)
- [ ] **STAT-04**: Show-cost overlay toggle adds second dashed line on right y-axis (fl_chart `dashArray`)
- [ ] **STAT-05**: Dual y-axis chart (per-bar y-axis)
- [ ] **STAT-06**: Device breakdown panel below chart: list each device with consumption + horizontal percentage bar
- [ ] **STAT-07**: Anomalies count badge in section heading (`anomalies.length`)
- [ ] **STAT-08**: Prior-period comparison toggle fetches `fetchMeterStats(meterId, query: StatsQuery(compare: 'prior'))` and shows delta strip
- [ ] **STAT-09**: Distinct empty state when no time-series data
- [ ] **STAT-10**: Semantic labels on chart, peak tile, period tabs

### Dashboard Widgets

- [ ] **DASH-01**: Multi-Meter Summary widget — list of meters with icon, name, type, cost-to-date, balance badge; tap → meter detail
- [ ] **DASH-02**: Consumption Trend sparkline widget — per-meter sparkline from `MeterStatsOut.timeSeries` (last 6 buckets)
- [ ] **DASH-03**: Cost Breakdown doughnut widget — meter selector dropdown; `baseCost`/`overageCost`/`standingCost` segments
- [ ] **DASH-04**: Ingestion Health widget — list meters with `lastReadingAt`; badge "Fresh" (≤24h) / "Stale" (>24h)
- [ ] **DASH-05**: All 4 widgets registered in dashboard registry; honor `module.json` `dashboard` block

### Polish

- [ ] **POL-01**: Onboarding deep links after meter creation: route to `/utilities/{id}?openReading=1` or `?openContract=1`; detail screen auto-opens reading sheet / contract form
- [ ] **POL-02**: Meter number field on create form; validates ≤64
- [ ] **POL-03**: Auto-unit suggestion per type: electricity/heating/solar → `kWh`; gas/water → `m³` (respects manual override)
- [ ] **POL-04**: Create-and-add flow — secondary button "Create and add another"; stays on form with name/unit cleared, type preserved
- [ ] **POL-05**: Max-length enforcement: name ≤255, meter number ≤64, notes ≤500 (use `TextField.maxLength`)
- [ ] **POL-06**: Inline meter editor on detail page (move from separate edit route to inline `ExpansionTile`)

### Localization

- [ ] **L10N-01**: All new strings added to `app_en.arb`, `app_de.arb`, `app_ar.arb` (target ~80 keys per Vue locale)

### E2E Verification

- [ ] **VER-01**: `flutter analyze --no-fatal-infos` → 0 issues
- [ ] **VER-02**: `dart run build_runner build --delete-conflicting-outputs` → success
- [ ] **VER-03**: `dart format --set-exit-if-changed lib/` → clean
- [ ] **VER-04**: `flutter test test/features/utilities/` → all green
- [ ] **VER-05**: Integration test: create-meter → add-contract → add-reading → view-stats (mocktail against repo layer)
- [ ] **VER-06**: Manual smoke checklist complete (create meter → stats fetch → add contract with allowance → add reading → CSV export → device with externalId → ingest → prepayment + payment CRUD → dashboard widgets)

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

| Requirement | Phase | Status |
|-------------|-------|--------|
| BFIX-01..03 | Phase 93 (path fixes + dead-feature deletion) | Pending |
| MOD-01..11 | Phase 94 (model alignment) | Pending |
| API-01..08 | Phase 95 (repository: add 11 endpoints) | Pending |
| (controllers) | Phase 96 (prepayment/payment/reading/CSV controllers) | Pending |
| DET-01..09, CTR-11, POL-06 | Phase 97 (detail screen sections + CSV sheets) | Pending |
| LIST-01..07 | Phase 98 (list screen search/filter/stats) | Pending |
| CTR-01..12 | Phase 99 (contract editor full shape) | Pending |
| STAT-01..10 | Phase 100 (stats screen advanced) | Pending |
| DASH-01..05 | Phase 101 (dashboard widgets) | Pending |
| POL-01..05, L10N-01 | Phase 102 (polish + onboarding deep links) | Pending |
| VER-01..06 | Phase 103 (E2E verification) | Pending |

**Coverage:**
- v7.2 requirements: 65 total
- Mapped to phases: 65 ✓
- Unmapped: 0 ✓

---
*Requirements defined: 2026-07-11*
*Last updated: 2026-07-11 — initial v7.2 definition from PLAN.md*