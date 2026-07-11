# Phase 62: 3D Printing Models & Data Layer - Context

**Gathered:** 2026-05-22
**Status:** Ready for planning

<domain>
## Phase Boundary

Build the complete data layer for the 3D Printing module: API path constants, Freezed models, repository, and all Riverpod controllers. No UI screens in this phase — only models, repository, controllers, and route wiring.

Reference implementation: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing`

### Deliverables

1. **API path constants** — `lib/core/api/printing_api_paths.dart`
2. **Freezed models** — `lib/features/printing/models/printing_models.dart`
3. **Repository** — `lib/features/printing/data/printing_repository.dart`
4. **Controllers** (5 files):
   - `printing_spools_controller.dart` — paginated spool list with search/filter
   - `printing_spool_detail_controller.dart` — family provider by spool ID, weight adjust, job CRUD
   - `printing_filaments_controller.dart` — material library CRUD list
   - `printing_analytics_controller.dart` — analytics dashboard state
   - `printing_stats_provider.dart` — FutureProvider for dashboard widget
5. **Route registration** — modify `app_router.dart` to replace placeholder with nested routes + premium gate
6. **Localization keys** — add ~50 printing-related keys to `app_en.arb` and `app_ar.arb`

### Backend API Endpoints (all under /api/v1/)

**Filaments/Materials CRUD:**
- GET/POST `/printing/filaments` — list/create
- GET/PUT/DELETE `/printing/filaments/{id}` — get/update/delete

**Spools CRUD:**
- GET/POST `/printing/spools` — list/create
- GET `/printing/spools/low` — low-stock spools (<10% remaining)
- GET/PUT/DELETE `/printing/spools/{id}` — get/update/delete
- PATCH `/printing/spools/{id}/adjust-weight` — manual weight adjustment

**Print Jobs (nested under spool):**
- GET/POST `/printing/spools/{spool_id}/jobs` — list/create jobs for spool
- GET/PUT/DELETE `/printing/jobs/{id}` — get/update/delete job

**Analytics/Stats:**
- GET `/printing/stats` — job statistics
- GET `/printing/analytics/summary` — KPI summary
- GET `/printing/analytics/consumption?months=N` — monthly consumption
- GET `/printing/analytics/breakdown` — material breakdown + quarterly spend

**Label:**
- GET `/labelmaker/spool/{id}` — spool label PNG

### Data Models

**Filament** (DB: materials): name, material (PLA/ABS/PETG/TPU/Nylon/PC/ASA/HIPS/PVA/Wood/Carbon/Metal/Generic + resin types), type (filament|resin), manufacturer, colorName, colorHex, diameter, density, printTempMin/Max, bedTempMin/Max, resin fields (wavelength, exposureTime, bottomExposureTime, viscosity). Has many Spools.

**Spool** (DB: spools): weightTotal, weightUsed, volumeTotal/Used (nullable, resin), price, purchaseDate, openedAt, archived, lotNumber, notes, materialId (FK→Filament), locationId (FK→Location, nullable). Has many PrintJobs.

**PrintJob** (DB: print_jobs): name, weightUsed, durationMins, status (completed|failed|cancelled), printedAt, printerName, notes, spoolId (FK→Spool).

**Analytics DTOs:** AnalyticsSummary, ConsumptionMonth, MaterialBreakdown, QuarterlySpend.

</domain>

<decisions>
## Implementation Decisions

### File Organization
- **D-01:** Single model file `printing_models.dart` with all ~18 models. Follows `supplies_models.dart` pattern.
- **D-02:** Separate API paths file `printing_api_paths.dart` (new file, not added to `pantry_api_paths.dart` since printing is a different domain).

### Controller Architecture
- **D-03:** SpoolsController uses paginated list pattern from `food_controller.dart` with search debounce and filter state.
- **D-04:** SpoolDetailController uses family provider pattern from `supplies_detail_controller.dart` keyed by spool ID.
- **D-05:** FilamentsController is simpler non-paginated list (material library rarely exceeds 50 items).
- **D-06:** AnalyticsController loads summary/consumption/breakdown in parallel via `Future.wait`.

### Routing
- **D-07:** Replace placeholder at `app_router.dart:434-438` with nested routes. Premium subscription gate redirect (same pattern as pantry at line ~300).
- **D-08:** Route constants: `threeDPrintingCreate`, `threeDPrintingMaterials`, `threeDPrintingDetail(id)`.

### Claude's Discretion
- DateTime fields: use `_nullableDateTimeFromJson` helper for Go zero-value handling
- Nullable num fields (price, volume): use `_nullableNumFromJson` for string/num coercion
- `FilamentMaterial` enum values use `@JsonValue('PLA')` etc. for Go backend compatibility
- Spool's nested `FilamentOut` and `PrintingLocationSummary` default to null

</decisions>

<existing_patterns>
## Key Reference Files

| Purpose | Path |
|---------|------|
| Freezed model pattern | `lib/features/supplies/models/supplies_models.dart` |
| Repository pattern | `lib/features/supplies/data/supplies_repository.dart` |
| List controller pattern | `lib/features/food/data/food_controller.dart` |
| Detail controller (family) | `lib/features/supplies/data/supplies_detail_controller.dart` |
| API paths pattern | `lib/core/api/pantry_api_paths.dart` |
| Router placeholder | `lib/core/routing/app_router.dart:434-438` |
| Premium gate pattern | `lib/core/routing/app_router.dart:298-302` |
| Stats provider pattern | `lib/features/food/data/food_stats_provider.dart` |

</existing_patterns>
