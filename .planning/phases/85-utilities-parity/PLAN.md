# Phase 85: Utilities Parity — Alignment with Hoomi Backend API

**Status:** Planning complete — awaiting execution

**Scope:** Bring `lib/features/utilities/` to full parity with `Hoomi-Test/hoomi/modules/utilities/`.

**Strategy:** Delete invented endpoints, fix wrong-path bugs, align models with API, add missing endpoints + UI.

---

## Reference Sources (authoritative)

- `Hoomi-Test/hoomi/modules/utilities/docs/api/README.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/meters.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/contracts.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/devices.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/readings.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/ingest.md`
- `Hoomi-Test/hoomi/modules/utilities/docs/api/divergences.md` (MUST respect)
- `Hoomi-Test/hoomi/modules/utilities/frontend/types/utilities.ts`
- `Hoomi-Test/hoomi/modules/utilities/frontend/api/utilities.ts`
- `Hoomi-Test/hoomi/modules/utilities/frontend/components/Utilities/*.vue`
- `Hoomi-Test/hoomi/modules/utilities/frontend/locales/en.json` (feature surface)

---

## Divergences to Honour

1. `allowanceWarnPercent` always returned by backend — include in Flutter types.
2. `MeterReadingOut.anomaly` / `resetFlag` are Vue-only — don't model on Flutter.
3. `MeterUpdate.icon` / `meterNumber` use legacy clear-on-empty — when updating other fields, send current values back.
4. `MeterCreate.active` defaults true server-side — Flutter should default to true.
5. `StatsGranularity` = `day | week | month | quarter | year`.
6. Readings pagination: `page` + `pageSize` (fixed 50), response `{ page, pageSize, total, items }`.
7. `getReading(meterId, readingId)` route does not exist — use `ListReadings` filter.
8. `/cost-engine` and `/ha-ingestion` paths do not exist — delete.

---

## Sub-Phase Structure

| # | Name | Depends | Plans |
|---|---|---|---|
| 85-01 | Delete dead features + fix wrong paths | — | 1 |
| 85-02 | Align Flutter models with API DTOs | 85-01 | 1 |
| 85-03 | Repository: add missing endpoints | 85-02 | 1 |
| 85-04 | Controllers: add prepayment + payment StateNotifiers | 85-03 | 1 |
| 85-05 | Detail screen: payments + prepayments + readings edit/delete + CSV buttons | 85-04 | 1 |
| 85-06 | List screen: search + type filter + per-card stats + balance badge | 85-02 | 1 |
| 85-07 | Contract editor: full backend 20-field shape | 85-02 | 1 |
| 85-08 | Stats screen: custom range + show cost + peak tiles + device breakdown + prior comparison | 85-02 | 1 |
| 85-09 | Dashboard widgets: summary + sparkline + cost doughnut + ingestion health | 85-03 | 1 |
| 85-10 | Polish: onboarding deep links + meter-number + auto-unit + create-and-add | 85-05..85-09 | 1 |
| 85-11 | E2E verification | 85-10 | 1 |

---

## 85-01 — Delete Dead Features + Fix Wrong Paths

**Goal:** Remove invented endpoints; fix URL path bugs.

### Tasks

1. **`lib/core/api/utilities_api_paths.dart`**
   - Delete `costEngine(String)` and `haIngestion(String)` static methods.
   - `contract(meterId, contractId)` → `/contracts/$contractId`. Drop `meterId`.
   - `device(meterId, deviceId)` → `/devices/$deviceId`. Drop `meterId`.
   - Add helpers: `prepayments(contractId)`, `prepayment(id)`, `payments(contractId)`, `payment(id)`, `readingsCsv(meterId)`, `readingsImport(meterId)`, `ingest`.

2. **`utilities_repository.dart`**
   - Delete `fetchCostEngine(meterId)`, `fetchHaIngestion(meterId)`.
   - `fetchContract` / `updateContract` / `deleteContract` — drop `meterId`.
   - `updateDevice` / `deleteDevice` — drop `meterId`.

3. **`utilities_dashboard_provider.dart`** — remove `fetchCostEngine(primary.id)`.

4. **`utilities_cost_engine_screen.dart`** — delete file.

5. **`utilities_meter_detail_screen.dart`** — remove `_haIngestionProvider`, `_HaIngestionCard`; replace "Cost engine" ListTile with real /stats projection tile.

6. **`widgets/utilities_dashboard_widget.dart`** — stop reading `data.costEngine`; use `data.meterStats`.

7. Remove route registration for `utilities_cost_engine_screen` if registered.

8. `grep -r "fetchCostEngine|fetchHaIngestion|costEngine|haIngestion|HaIngestionOut|CostEngineOut|utilities_cost_engine" lib/` — must return nothing.

### Verification

- `flutter analyze` clean.
- `grep` checks pass.
- All `updateContract` / `deleteContract` / `updateDevice` / `deleteDevice` call sites updated.

---

## 85-02 — Align Flutter Models with API DTOs

**Goal:** Bring `utilities_models.dart` to full parity with Vue types + divergences.md.

### Tasks

1. **`MeterType` enum** — add `heat`, `solar` (`@JsonValue('heat')`, `@JsonValue('solar')`).
2. **`MeterCreate`** — add `meterNumber: String?`, `notes: String`.
3. **`MeterUpdate`** — add `meterNumber: String?`.
4. **`MeterOut`** — add `groupId: String`, `meterNumber: String?`, `active: bool`, `lastReadingAt: DateTime?`.
5. **`BillingCycle` enum** — DELETE. Add three new enums: `PeriodKind`, `StandingChargeCycle`, `PrepaymentCycle`.
6. **`ReadingMode` enum** — rename to `ReadingType`.
7. **Replace** `MeterContractCreate` / `MeterContractOut` / `MeterContractUpdate` with full backend shape (billingModel, provider, currency, periodKind, periodStart, validFrom, validUntil, autoRenew, basePrice, includedUnits, unitRate, standingCharge + cycle, prepaymentAmount + cycle, notes, allowanceWarnPercent).
8. **Add** `PrepaymentAdjustmentCreate` / `PrepaymentAdjustmentOut` / `PrepaymentAdjustmentUpdate`.
9. **Add** `MeterPaymentCreate` / `MeterPaymentOut` / `MeterPaymentUpdate`.
10. **`MeterDeviceCreate`** — replace `{meterId, name, externalId?, icon?, active}`. Drop `powerWatts`, `notes`.
11. **`MeterDeviceUpdate`** — replace with `Partial<{name, externalId, icon, active}>`.
12. **`MeterReadingCreate`** — add `deviceId: String?`, rename `recordedAt` → `readingAt`, add `source: ReadingSource`.
13. **`MeterReadingOut`** — add `deviceId`, `readingType`, `readingAt`, `source`, `externalId`, `updatedAt`. NO `anomaly`/`resetFlag`. Drop `mode`/`notes`/`isAnomaly`/`AnnotatedReading`.
14. **Delete** `CostEngineOut`.
15. **Add stats sub-types**: `CostResult`, `Projection`, `TimeSeriesBucket`, `DeviceBreakdownItem`, `AnomalyOut`.
16. **`MeterStatsOut`** — full real shape (`periodStart`, `periodEnd`, `consumed`, `costToDate: CostResult`, `prepaidToDate`, `balance`, `projection: Projection`, `deviceBreakdown`, `timeSeries`, `anomalies`, `comparison?`).
17. **Add** `StatsGranularity` enum + `StatsQuery` freezed.
18. **`ReadingsPage`** — rename `readings` → `items`, add `page`, `pageSize`.
19. **Delete** `AnnotatedReading`, `HaIngestionOut`, `HaDeviceBreakdown`.
20. **`ReadingSource` enum** — add `api`, `homeassistant`, `import`.
21. Regenerate freezed via `dart run build_runner build --delete-conflicting-outputs`.
22. Update all call sites.

### Verification

- Build runner succeeds.
- `flutter analyze` clean.
- `grep -r "AnnotatedReading|isAnomaly|CostEngineOut|HaIngestionOut|HaDeviceBreakdown|powerWatts|allowanceAmount|costTierRules|BillingCycle|ReadingMode" lib/features/utilities/` returns nothing.

---

## 85-03 — Repository: Add Missing Endpoints

**Goal:** 17 → 30 endpoints wired. Add 11 missing + fix paths from 85-01.

### New methods

```dart
// Prepayments
Future<List<PrepaymentAdjustmentOut>> fetchPrepayments(String contractId);
Future<PrepaymentAdjustmentOut> createPrepayment(String contractId, PrepaymentAdjustmentCreate req);
Future<void> deletePrepayment(String prepaymentId);
Future<PrepaymentAdjustmentOut> patchPrepayment(String prepaymentId, PrepaymentAdjustmentUpdate req);

// Payments
Future<List<MeterPaymentOut>> fetchPayments(String contractId);
Future<MeterPaymentOut> createPayment(String contractId, MeterPaymentCreate req);
Future<void> deletePayment(String paymentId);
Future<MeterPaymentOut> patchPayment(String paymentId, MeterPaymentUpdate req);

// Readings
Future<MeterReadingOut> patchReading(String meterId, String readingId, MeterReadingUpdate req);
Future<String> exportReadingsCsv(String meterId, {DateTime? from, DateTime? to});
Future<ImportReadingsResult> importReadings(String meterId, List<ImportReadingRow> rows);

// Ingest (X-API-Key auth)
Future<IngestResponse> ingestReadings(List<IngestReadingItem> items, {required String apiKey});
```

### Tasks

- CSV export: Dio `responseType: ResponseType.bytes` + save to temp file + share via `SharePlus`.
- CSV import: POST JSON `readings` array (≤1000/req). Response `{imported, failed:[{row,error}]}`.
- Ingest: separate Dio or header override for `X-API-Key`.
- `fetchMeterStats(meterId, {StatsQuery? query})` — build query params from query.
- Update `MeterReadingOut.fromJson`, `MeterStatsOut.fromJson`, `ReadingsPage.fromJson`.

### Verification

- Repository compiles against new models.
- Mocktail tests in `test/features/utilities/utilities_repository_test.dart` cover all 11 new methods + path-fixed ones.

---

## 85-04 — Controllers: Add Prepayment + Payment StateNotifiers

### New controllers

1. **`utilities_prepayment_list_controller.dart`** — `ContractPrepaymentListController` extending `StateNotifier<ContractPrepaymentListState>`. Methods: `load(contractId)`, `add(...)`, `delete(id)`, `patch(id, ...)`. States: `idle | loading | loaded | empty | failure`.

2. **`utilities_payment_list_controller.dart`** — same shape for payments.

3. **`utilities_reading_edit_controller.dart`** — `patch(meterId, readingId, value?, readingAt?)`.

4. **`utilities_csv_import_controller.dart`** — accept pasted CSV text. Validate header (`readingAt,value,readingType` required). Parse + POST via `importReadings`. Return `{imported, failed[], total}`.

5. **Update `utilities_reading_history_controller.dart`** — add `deleteReading(meterId, readingId)` + `patchReading(...)`.

### Verification

- Controllers compile, follow existing `StateNotifier` patterns.
- Mocktail tests for each.

---

## 85-05 — Detail Screen: Payments + Prepayments + Readings Edit/Delete + CSV Buttons

**Goal:** Detail screen surfaces every section Vue detail page shows.

### Tasks

1. **`utilities_meter_detail_screen.dart`** — restructure as single scrollable screen with sections (in order):
   - Meter header (name, type icon, delete with confirmation)
   - Inline meter editor
   - Stats summary (5 tiles: Consumed, MTD cost, Prepaid-to-date, Prepayment balance, Projected settlement) wired to `fetchMeterStats`
   - Prior-period delta strip (consumption % + cost %)
   - Usage section (chart + anomalies badge)
   - Devices section (device breakdown list + DevicePanel entry)
   - Contracts section (ContractEditor embedded)
   - Readings section (rows with date/value/type/source; per-row edit/delete; pagination; **Download CSV** + **Import CSV** buttons)
   - Prepayment adjustments section (list with edit/delete + inline add form)
   - Manual payments section (list with edit/delete + total + inline add form)

2. **Reading row edit** → bottom sheet pre-filled → `patchReading`.
3. **Reading row delete** → confirmation dialog → `deleteReading`.
4. **Localise** reading type/source labels ("Cumulative"/"Delta" / "Manual"/"API"/"HomeAssistant"/"Import").
5. **New `utilities_csv_import_sheet.dart`**:
   - TextArea for pasted CSV.
   - Live header validation.
   - Preview table (first 10 rows).
   - Result block: `imported` + per-row `error`.
   - Import / Cancel buttons.
   - "Download template" → Blob with header `readingAt,value,readingType,source,deviceId,note`.
6. **CSV export** → `exportReadingsCsv(meterId, from: created, to: now)` → save temp → `SharePlus.shareXFiles`.

### Verification

- All 7 sections render on a meter with contracts/payments/devices/readings.
- CSV import accepts pasted block + shows result.
- CSV export triggers share sheet with real `.csv` file.

---

## 85-06 — List Screen: Search + Type Filter + Per-Card Stats + Balance Badge

**Goal:** Bring `utilities_dashboard_screen.dart` to parity with Vue `index.vue`.

### Tasks

1. **Search input** — debounced `TextField` in AppBar; filters by `name` case-insensitive.
2. **Type filter** — `FilterChip` row per `MeterType` (electricity / heat / heating / gas / water / solar / other); multi-select; persists via `go_router` query params (`?type=electricity,gas`).
3. **No-matches empty state** — separate from no-meters; "Clear filters" button.
4. **Per-card stats** — `MeterCard` displays:
   - Type icon + colored circle (electricity=yellow, gas=orange, water=sky)
   - Meter name + type label
   - Consumption `<consumed> <unit>`
   - Balance (signed) + balance status badge (ok / warning / shortfall / unknown) with dot
   - Cost-to-date line (small)
   - Chevron
5. **Stats pre-fetch** — `UtilitiesMetersController.load()` does `Future.wait` over meters calling `fetchMeterStats`.
6. **Loading skeleton** — replace single `LoadingView` with 3 stacked card-shaped skeletons.
7. **Toast/SnackBar** errors on failed load.

### Verification

- Search + type filter narrow the list.
- Each card shows real consumed/balance/cost values.
- Filter state survives navigation via URL query.

---

## 85-07 — Contract Editor: Full Backend 20-Field Shape

**Goal:** Replace Flutter's `allowanceAmount/cycle/costTierRules` form with the real backend billing model.

### Tasks

1. **`utilities_contract_form_screen.dart`** — full rewrite:
   - Billing model radio cards (`per_unit` / `allowance` / `flat_rate`) with descriptions.
   - Provider (required, TextField).
   - Contract number (optional, TextField, ≤64).
   - Currency — picker (EUR/USD/GBP/CHF + free-text override).
   - Period kind dropdown (`monthly | quarterly | yearly`).
   - Period start + Valid from + Valid until (DatePicker; validUntil nullable; validFrom ≤ validUntil; no future).
   - Auto-renew checkbox.
   - Base price (allowance + flat_rate only).
   - Included units (allowance only).
   - Unit rate (label flips to "Overage rate" when billingModel = allowance).
   - Standing charge + cycle dropdown (`none | daily | monthly | yearly`), hidden for flat_rate.
   - Prepayment amount + cycle dropdown.
   - Allowance warn percent (slider 50–100, default 90).
   - Notes (multiline, ≤500).

2. **Currency-aware formatting** — `NumberFormat.simpleCurrency(name: currency)`.

3. **Save / Cancel / Saving indicator**.

4. **`utilities_contract_list_screen.dart`** — show:
   - Per-contract card: provider name, billing model label, cycle label, currency-formatted base price / unit rate / standing charge.
   - Active badge (contract whose `validFrom ≤ now ≤ validUntil` or `validUntil == null`).
   - Tap → edit form.
   - Swipe-to-delete with confirmation.

5. Send `meterId` in `MeterContractCreate` body. Send `allowanceWarnPercent` on create + update.

### Verification

- Form accepts every backend field with validation.
- Create + update + delete each work via path-correct repo methods.
- Active badge appears on the currently-active contract.

---

## 85-08 — Stats Screen: Custom Range + Show Cost + Peak Tiles + Device Breakdown + Prior Comparison

**Goal:** Bring `utilities_stats_screen.dart` to parity with `UsageChart.vue`.

### Tasks

1. **Custom date range** — "Custom" period option → two DatePickers + Apply; validate (no future, from < to).
2. **Period set** — extend `7d / 1m / 3m / 1y` with `1d / year / max` and `Custom`. Auto-select granularity:
   - ≤2 days → `day`
   - ≤90 days → `day`
   - ≤365 days → `week`
   - >365 days → `month`/`quarter`/`year`
3. **Granularity auto-select** — derive from range length; allow manual override.
4. **Stats tiles above chart** — Total usage, Average bucket, Peak usage (with peak date).
5. **Show cost overlay** — toggle adds second dashed line on right y-axis (fl_chart `dashArray`).
6. **Dual y-axis** — fl_chart `LineChartBarData` with per-bar y-axis.
7. **Bucket count line** — small "N buckets" below chart.
8. **Device breakdown panel below chart** — list each device with consumption + horizontal percentage bar. Wire from `MeterStatsOut.deviceBreakdown`.
9. **Anomalies count badge** — show `anomalies.length` in section heading.
10. **Prior-period comparison toggle** — checkbox in stats header; on, also fetch `fetchMeterStats(meterId, query: StatsQuery(compare: 'prior'))` and show delta strip (consumption % + cost %).
11. **Empty state** — distinct message when no time-series.
12. **Semantic labels** — chart, peak tile, period tabs.

### Verification

- Custom range picker accepts dates + re-fetches with correct granularity.
- Show-cost toggle adds second line.
- Device breakdown matches backend.

---

## 85-09 — Dashboard Widgets

**Goal:** Add the four dashboard widgets from Vue `Dashboard/Utilities/`.

### Tasks

1. Locate Flutter dashboard registry in `lib/features/dashboard/`.
2. **Widget 1: Multi-Meter Summary** (`WidgetMeterSummary.vue`) — list of meters with icon + name + type + cost-to-date + balance badge. Tap → meter detail.
3. **Widget 2: Consumption Trend** (`WidgetConsumptionTrend.vue`) — per-meter sparkline (last 6 buckets from `MeterStatsOut.timeSeries`). fl_chart `LineChart` in sparkline mode.
4. **Widget 3: Cost Breakdown** (`WidgetCostBreakdown.vue`) — meter selector dropdown; doughnut with `baseCost`/`overageCost`/`standingCost` segments; center total + legend. fl_chart `PieChart`.
5. **Widget 4: Ingestion Health** (`WidgetIngestionHealth.vue`) — list meters with `lastReadingAt`; badge "Fresh" (≤24h) / "Stale" (>24h).
6. Register widgets in dashboard registry; honour `module.json` `dashboard` block.
7. Localise strings (`utilities.*` l10n keys).
8. Match `HoomiCard` style + density/responsive.

### Verification

- All 4 widgets render on dashboard.
- Each fetches own data via `UtilitiesRepository`.
- L10n keys in `app_en.arb` / `de.arb` / `ar.arb`.

---

## 85-10 — Polish: Onboarding Deep Links + Meter-Number + Auto-Unit + Create-and-Add

**Goal:** Close small Vue feature gaps not in 85-05..85-09.

### Tasks

1. **Onboarding deep links** — after creating meter, route to `/utilities/{id}?openReading=1` or `?openContract=1`. Detail screen detects on mount and auto-opens reading sheet / contract form.
2. **Meter number field** — add to `utilities_meter_form_screen.dart`. Validate `≤64`.
3. **Auto-unit suggestion per type** — electricity/heating/solar → `kWh` (unless user manually edited); gas/water → `m³`. Track `_unitManuallyEdited` flag.
4. **Create-and-add flow** — long-press Create or secondary "Create and add another" button. After success stays on form with name/unit cleared, type preserved.
5. **Emoji picker (icon)** — add `emoji_picker_flutter`; OR keep 12-fixed-icon grid + free-text override.
6. **Max-length enforcement** — name `≤255`, meter number `≤64`, notes `≤500`. Use `TextField.maxLength`.
7. **Inline meter editor on detail page** — move from separate edit route to inline `ExpansionTile` matching `MeterEditor.vue`.

### Verification

- Create flow works with all paths.
- Meter-number persists.
- Auto-unit respects manual override.

---

## 85-11 — E2E Verification

### Tasks

1. **Static checks**:
   - `flutter analyze` → 0 issues.
   - `dart run build_runner build --delete-conflicting-outputs` → success.
   - `dart format --set-exit-if-changed lib/` → clean.
2. **Tests**:
   - `flutter test test/features/utilities/` → all green.
   - Add happy-path integration test: create-meter → add-contract → add-reading → view-stats (mocktail against repo layer).
3. **Manual smoke** against `run_dev.sh`:
   - Create meter → list → stats fetch shows real consumed/balance.
   - Add contract with `allowance` + `allowanceWarnPercent=90` → stats shows overage.
   - Add reading → list updates → CSV export downloads valid CSV.
   - Add device with `externalId` → ingest accepts.
   - Prepayment + payment CRUD works.
   - Dashboard widgets render with live data.
4. **Localisation** — ensure all new strings in `en.arb`, `de.arb`, `ar.arb`.
5. **Update** `.planning/STATE.md` and `REQUIREMENTS.md`.

### Verification

- All static checks pass.
- All tests pass.
- Manual smoke checklist complete.
- STATE.md reflects Phase 85 complete.

---

## Out of Scope

- Backend changes (Flutter-only; backend = source of truth per `divergences.md`).
- HomeAssistant automation setup wizard (data + endpoint wired; wizard is a separate phase).
- Multi-tenant permission UI beyond group scoping.
- Backup/restore UI for utilities data (covered by core module; no Flutter surface change).

---

## Risk Notes

- **Contract model rewrite (85-07)** is highest-risk: touches form, model, repo payloads, validation. TDD-first recommended — write form tests against new model before implementation.
- **Path fix (85-01)** must land before 85-03..85-07 if branches in flight — `updateContract`/`updateDevice` silently 404 otherwise.
- **Divergences (allowanceWarnPercent default, MeterUpdate legacy clear semantics)** — surface in user-visible lints or runtime warnings so future devs don't reintroduce the bug.
- **i18n keys** — Vue locale has ~80 keys; Flutter l10n is separate. Batch-add all in 85-10; don't trickle per-screen.