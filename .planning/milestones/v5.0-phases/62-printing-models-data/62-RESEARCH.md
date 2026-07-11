# Phase 62: 3D Printing Models & Data - Research

**Researched:** 2026-05-22
**Domain:** Flutter data layer (Freezed models, Riverpod controllers, Dio repository, GoRouter routes)
**Confidence:** HIGH

## Summary

Phase 62 builds the complete data layer for the 3D Printing module. The Go backend is fully implemented with 22 API endpoints across filament CRUD, spool CRUD, print job CRUD, stats, analytics, and labelmaker. The Flutter app already has mature patterns in `supplies` and `food` modules that map directly to the printing domain.

The work is purely mechanical: replicate existing Freezed model, repository, controller, and routing patterns while mapping them to the backend's Go struct JSON tags. No new libraries, no architectural decisions -- just faithful replication of proven patterns with different field names.

**Primary recommendation:** Copy the supplies module structure verbatim, substituting printing-domain fields. Use the Go repo DTOs as the canonical source of truth for JSON keys and types.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Single model file `printing_models.dart` with all ~18 models. Follows `supplies_models.dart` pattern.
- **D-02:** Separate API paths file `printing_api_paths.dart` (new file, not added to `pantry_api_paths.dart` since printing is a different domain).
- **D-03:** SpoolsController uses paginated list pattern from `food_controller.dart` with search debounce and filter state.
- **D-04:** SpoolDetailController uses family provider pattern from `supplies_detail_controller.dart` keyed by spool ID.
- **D-05:** FilamentsController is simpler non-paginated list (material library rarely exceeds 50 items).
- **D-06:** AnalyticsController loads summary/consumption/breakdown in parallel via `Future.wait`.
- **D-07:** Replace placeholder at `app_router.dart:434-438` with nested routes. Premium subscription gate redirect (same pattern as pantry at line ~300).
- **D-08:** Route constants: `threeDPrintingCreate`, `threeDPrintingMaterials`, `threeDPrintingDetail(id)`.

### Claude's Discretion
- DateTime fields: use `_nullableDateTimeFromJson` helper for Go zero-value handling
- Nullable num fields (price, volume): use `_nullableNumFromJson` for string/num coercion
- `FilamentMaterial` enum values use `@JsonValue('PLA')` etc. for Go backend compatibility
- Spool's nested `FilamentOut` and `PrintingLocationSummary` default to null

### Deferred Ideas (OUT OF SCOPE)
None specified.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| PRNT-01 | Freezed models for Filament, Spool, PrintJob, analytics DTOs matching backend Go schemas | Go struct field mapping tables below; JSON helpers pattern from supplies_models.dart |
| PRNT-02 | PrintingRepository with typed methods for all 22+ printing API endpoints | Repository _guard pattern from supplies_repository.dart; API paths from routes_printing.go |
| PRNT-03 | Riverpod controllers for spools list (paginated), spool detail (family), filaments list, analytics state | Controller patterns from food_controller.dart and supplies_detail_controller.dart |
| PRNT-04 | Routes registered in GoRouter with premium subscription gate | Placeholder at app_router.dart:434-438; premium gate pattern at line 296-302 |
</phase_requirements>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Freezed models + JSON serialization | Frontend (Dart) | -- | Pure data classes mirroring Go backend DTOs |
| Repository (API calls) | Frontend (Dart/Dio) | -- | HTTP client layer; backend already built |
| Controllers (state management) | Frontend (Riverpod) | -- | List/detail state machines for UI consumption |
| Route registration | Frontend (GoRouter) | -- | Navigation wiring; premium gate check |
| Localization keys | Frontend (ARB/intl) | -- | String resources for future UI phase |
| API endpoints | Backend (Go) | -- | Already implemented; not modified in this phase |

## Backend Go Model -> Dart Freezed Field Mapping

### FilamentCreate (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Name | `name` | `string` | `String` | required, max 255 |
| Material | `material` | `string` | `String` | required; enum string values (PLA, ABS, PETG, etc.) |
| Manufacturer | `manufacturer` | `string` | `String` | default empty |
| ColorName | `colorName` | `string` | `String` | default empty |
| ColorHex | `colorHex` | `string` | `String` | max 7, hex color |
| Diameter | `diameter` | `*float64` | `double?` | nullable |
| PrintTempMin | `printTempMin` | `*int` | `int?` | nullable |
| PrintTempMax | `printTempMax` | `*int` | `int?` | nullable |
| BedTempMin | `bedTempMin` | `*int` | `int?` | nullable |
| BedTempMax | `bedTempMax` | `*int` | `int?` | nullable |
| Density | `density` | `float64` | `double` | default 1.24 |
| Type | `type` | `string` | `String` | "filament" or "resin" |
| Wavelength | `wavelength` | `*int` | `int?` | resin only |
| ExposureTime | `exposureTime` | `*float64` | `double?` | resin only |
| BottomExposureTime | `bottomExposureTime` | `*float64` | `double?` | resin only |
| Viscosity | `viscosity` | `*float64` | `double?` | resin only |

[VERIFIED: Go backend source `repo/repo_filament.go`]

### FilamentOut (Go -> Dart)

Same fields as FilamentCreate plus:

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| ID | `id` | `uuid.UUID` | `String` | required |
| CreatedAt | `createdAt` | `time.Time` | `DateTime?` | use `_nullableDateTimeFromJson` for Go zero-value |
| UpdatedAt | `updatedAt` | `time.Time` | `DateTime?` | use `_nullableDateTimeFromJson` for Go zero-value |

[VERIFIED: Go backend source `repo/repo_filament.go`]

### SpoolCreate (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| WeightTotal | `weightTotal` | `float64` | `double` | required, gt 0; use `_numFromJson`/`_numToJson` |
| Price | `price` | `float64` | `double` | default 0; use `_numFromJson`/`_numToJson` |
| PurchaseDate | `purchaseDate` | `*time.Time` | `DateTime?` | use `_nullableDateTimeFromJson` |
| LotNumber | `lotNumber` | `*string` | `String?` | nullable |
| Notes | `notes` | `string` | `String` | default empty |
| Visibility | `visibility` | `string` | `String` | default "home" if empty |
| MaterialID | `materialId` | `uuid.UUID` | `String` | required FK |
| LocationID | `locationId` | `*uuid.UUID` | `String?` | nullable FK |
| VolumeTotal | `volumeTotal` | `*float64` | `double?` | resin only; use `_nullableNumFromJson` |

[VERIFIED: Go backend source `repo/repo_spool.go`]

### SpoolUpdate (Go -> Dart)

All fields nullable (PATCH semantics):

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| WeightTotal | `weightTotal` | `*float64` | `double?` | `_nullableNumFromJson` |
| Price | `price` | `*float64` | `double?` | `_nullableNumFromJson` |
| PurchaseDate | `purchaseDate` | `*time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| OpenedAt | `openedAt` | `*time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| Archived | `archived` | `*bool` | `bool?` | |
| LotNumber | `lotNumber` | `*string` | `String?` | |
| Notes | `notes` | `*string` | `String?` | |
| Visibility | `visibility` | `*string` | `String?` | |
| MaterialID | `materialId` | `*uuid.UUID` | `String?` | |
| LocationID | `locationId` | `*uuid.UUID` | `String?` | PUT semantics: nil clears |
| VolumeTotal | `volumeTotal` | `*float64` | `double?` | `_nullableNumFromJson` |
| VolumeUsed | `volumeUsed` | `*float64` | `double?` | `_nullableNumFromJson` |

[VERIFIED: Go backend source `repo/repo_spool.go`]

### SpoolOut (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| ID | `id` | `uuid.UUID` | `String` | required |
| WeightTotal | `weightTotal` | `float64` | `double` | `_numFromJson` |
| WeightUsed | `weightUsed` | `float64` | `double` | `_numFromJson` |
| WeightRemaining | `weightRemaining` | `float64` | `double` | computed server-side; `_numFromJson` |
| PercentRemaining | `percentRemaining` | `float64` | `double` | computed server-side; `_numFromJson` |
| Price | `price` | `float64` | `double` | `_numFromJson` |
| PurchaseDate | `purchaseDate` | `*time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| OpenedAt | `openedAt` | `*time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| Archived | `archived` | `bool` | `bool` | |
| LotNumber | `lotNumber` | `*string` | `String?` | |
| Notes | `notes` | `string` | `String` | |
| Visibility | `visibility` | `string` | `String` | |
| Filament | `filament` | `*FilamentOut` | `FilamentOut?` | nested, nullable (omitempty) |
| LocationID | `locationId` | `*uuid.UUID` | `String?` | |
| VolumeTotal | `volumeTotal` | `*float64` | `double?` | `_nullableNumFromJson` |
| VolumeUsed | `volumeUsed` | `*float64` | `double?` | `_nullableNumFromJson` |
| VolumeRemaining | `volumeRemaining` | `*float64` | `double?` | computed server-side; `_nullableNumFromJson` |
| CreatedAt | `createdAt` | `time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| UpdatedAt | `updatedAt` | `time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |

[VERIFIED: Go backend source `repo/repo_spool.go`]

### SpoolQuery (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Archived | `archived` | `*bool` | `bool?` | query param |

**Note:** The Go backend uses `schema:"archived"` (gorilla/schema query binding). Dart side uses `toQueryParameters()` method, same as `SupplyItemQuery`. The spool list is NOT paginated on the backend (returns all, filtered by archived). Spool list controller (D-03) adds client-side search/filter on top. [VERIFIED: Go backend `HandleSpoolsGetAll` uses `adapters.Query` returning `[]SpoolOut`]

### WeightAdjustment (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| WeightUsed | `weightUsed` | `float64` | `double` | required, gte 0 |

[VERIFIED: Go backend source `repo/repo_spool.go`]

### PrintJobCreate (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Name | `name` | `string` | `String` | required, max 255 |
| WeightUsed | `weightUsed` | `float64` | `double` | required, gte 0; `_numFromJson` |
| DurationMins | `durationMins` | `int` | `int` | default 0 |
| Status | `status` | `string` | `String` | "completed", "failed", or "cancelled" |
| PrintedAt | `printedAt` | `time.Time` | `DateTime` | required; `_nullableDateTimeFromJson` on Out model |
| PrinterName | `printerName` | `string` | `String` | default empty |
| Notes | `notes` | `string` | `String` | default empty |

[VERIFIED: Go backend source `repo/repo_print_job.go`]

### PrintJobUpdate (Go -> Dart)

All fields nullable:

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Name | `name` | `*string` | `String?` | |
| DurationMins | `durationMins` | `*int` | `int?` | |
| Status | `status` | `*string` | `String?` | |
| PrintedAt | `printedAt` | `*time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| PrinterName | `printerName` | `*string` | `String?` | |
| Notes | `notes` | `*string` | `String?` | |

**Note:** `WeightUsed` is NOT in PrintJobUpdate -- it's immutable after creation. [VERIFIED: Go backend source]

### PrintJobOut (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| ID | `id` | `uuid.UUID` | `String` | required |
| Name | `name` | `string` | `String` | |
| WeightUsed | `weightUsed` | `float64` | `double` | `_numFromJson` |
| DurationMins | `durationMins` | `int` | `int` | |
| Status | `status` | `string` | `String` | enum: completed/failed/cancelled |
| PrintedAt | `printedAt` | `time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| PrinterName | `printerName` | `string` | `String` | |
| Notes | `notes` | `string` | `String` | |
| SpoolID | `spoolId` | `uuid.UUID` | `String` | FK |
| CreatedAt | `createdAt` | `time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |
| UpdatedAt | `updatedAt` | `time.Time` | `DateTime?` | `_nullableDateTimeFromJson` |

[VERIFIED: Go backend source `repo/repo_print_job.go`]

### PrintingStats (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| TotalJobs | `totalJobs` | `int` | `int` | |
| CompletedJobs | `completedJobs` | `int` | `int` | |
| FailedJobs | `failedJobs` | `int` | `int` | |
| TotalWeight | `totalWeight` | `float64` | `double` | `_numFromJson` |
| SuccessRate | `successRate` | `float64` | `double` | `_numFromJson` |

[VERIFIED: Go backend source `repo/repo_print_job.go`]

### AnalyticsSummary (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| TotalSpools | `totalSpools` | `int` | `int` | |
| ActiveSpools | `activeSpools` | `int` | `int` | |
| TotalSpend | `totalSpend` | `float64` | `double` | `_numFromJson` |
| TotalVolumeMl | `totalVolumeMl` | `float64` | `double` | `_numFromJson` |
| TotalWeightG | `totalWeightG` | `float64` | `double` | `_numFromJson` |
| TotalJobs | `totalJobs` | `int` | `int` | |
| CompletedJobs | `completedJobs` | `int` | `int` | |
| FailedJobs | `failedJobs` | `int` | `int` | |
| SuccessRate | `successRate` | `float64` | `double` | `_numFromJson` |

[VERIFIED: Go backend source `repo/repo_printing_analytics.go`]

### ConsumptionMonth (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Month | `month` | `string` | `String` | format "2006-01" |
| WeightUsedG | `weightUsedG` | `float64` | `double` | `_numFromJson` |
| VolumeUsedMl | `volumeUsedMl` | `float64` | `double` | `_numFromJson` |

[VERIFIED: Go backend source `repo/repo_printing_analytics.go`]

### ConsumptionResponse (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Months | `months` | `[]ConsumptionMonth` | `List<ConsumptionMonth>` | default empty list |

### MaterialBreakdown (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Material | `material` | `string` | `String` | |
| SpoolCount | `spoolCount` | `int` | `int` | |
| WeightG | `weightG` | `float64` | `double` | `_numFromJson` |

[VERIFIED: Go backend source `repo/repo_printing_analytics.go`]

### QuarterlySpend (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| Quarter | `quarter` | `string` | `String` | format "2024-Q3" |
| Amount | `amount` | `float64` | `double` | `_numFromJson` |

[VERIFIED: Go backend source `repo/repo_printing_analytics.go`]

### BreakdownResponse (Go -> Dart)

| Go Field | JSON Key | Go Type | Dart Type | Notes |
|----------|----------|---------|-----------|-------|
| ByMaterial | `byMaterial` | `[]MaterialBreakdown` | `List<MaterialBreakdown>` | default empty list |
| SpendByQuarter | `spendByQuarter` | `[]QuarterlySpend` | `List<QuarterlySpend>` | default empty list |

### Total Freezed Model Count: ~18 classes

1. `FilamentCreate`
2. `FilamentUpdate`
3. `FilamentOut`
4. `SpoolCreate`
5. `SpoolUpdate`
6. `SpoolOut`
7. `SpoolQuery`
8. `WeightAdjustment`
9. `PrintJobCreate`
10. `PrintJobUpdate`
11. `PrintJobOut`
12. `PrintingStats`
13. `AnalyticsSummary`
14. `ConsumptionMonth`
15. `ConsumptionResponse`
16. `MaterialBreakdown`
17. `QuarterlySpend`
18. `BreakdownResponse`

## Full API Endpoint Inventory

| # | Method | Path | Request Body | Response | Handler |
|---|--------|------|-------------|----------|---------|
| 1 | GET | `/api/v1/printing/filaments` | -- | `List<FilamentOut>` | `HandleFilamentsGetAll` |
| 2 | POST | `/api/v1/printing/filaments` | `FilamentCreate` | `FilamentOut` (201) | `HandleFilamentCreate` |
| 3 | GET | `/api/v1/printing/filaments/{id}` | -- | `FilamentOut` | `HandleFilamentGet` |
| 4 | PUT | `/api/v1/printing/filaments/{id}` | `FilamentUpdate` | `FilamentOut` | `HandleFilamentUpdate` |
| 5 | DELETE | `/api/v1/printing/filaments/{id}` | -- | 204 void | `HandleFilamentDelete` |
| 6 | GET | `/api/v1/printing/spools` | query: `archived` | `List<SpoolOut>` | `HandleSpoolsGetAll` |
| 7 | POST | `/api/v1/printing/spools` | `SpoolCreate` | `SpoolOut` (201) | `HandleSpoolCreate` |
| 8 | GET | `/api/v1/printing/spools/low` | -- | `List<SpoolOut>` | `HandleSpoolsGetLow` |
| 9 | GET | `/api/v1/printing/spools/{id}` | -- | `SpoolOut` | `HandleSpoolGet` |
| 10 | PUT | `/api/v1/printing/spools/{id}` | `SpoolUpdate` | `SpoolOut` | `HandleSpoolUpdate` |
| 11 | DELETE | `/api/v1/printing/spools/{id}` | -- | 204 void | `HandleSpoolDelete` |
| 12 | PATCH | `/api/v1/printing/spools/{id}/adjust-weight` | `WeightAdjustment` | `SpoolOut` | `HandleSpoolAdjustWeight` |
| 13 | GET | `/api/v1/printing/spools/{spool_id}/jobs` | -- | `List<PrintJobOut>` | `HandlePrintJobsBySpoolGetAll` |
| 14 | POST | `/api/v1/printing/spools/{spool_id}/jobs` | `PrintJobCreate` | `PrintJobOut` (201) | `HandlePrintJobCreate` |
| 15 | GET | `/api/v1/printing/jobs/{id}` | -- | `PrintJobOut` | `HandlePrintJobGet` |
| 16 | PUT | `/api/v1/printing/jobs/{id}` | `PrintJobUpdate` | `PrintJobOut` | `HandlePrintJobUpdate` |
| 17 | DELETE | `/api/v1/printing/jobs/{id}` | -- | 204 void | `HandlePrintJobDelete` |
| 18 | GET | `/api/v1/printing/stats` | -- | `PrintingStats` | `HandlePrintingStats` |
| 19 | GET | `/api/v1/printing/analytics/summary` | -- | `AnalyticsSummary` | `HandlePrintingAnalyticsSummary` |
| 20 | GET | `/api/v1/printing/analytics/consumption` | query: `months` (1-12, default 6) | `ConsumptionResponse` | `HandlePrintingAnalyticsConsumption` |
| 21 | GET | `/api/v1/printing/analytics/breakdown` | -- | `BreakdownResponse` | `HandlePrintingAnalyticsBreakdown` |
| 22 | GET | `/api/v1/labelmaker/spool/{id}` | query: `print` | PNG binary | `HandleGetSpoolLabel` |

[VERIFIED: Go backend source `routes_printing.go` and `v1_ctrl_printing.go`]

**Note on endpoint 22 (labelmaker):** Returns `image/png`, NOT JSON. The repository method should return `Uint8List` (raw bytes), using `Dio.get<ResponseBody>(path, options: Options(responseType: ResponseType.bytes))`.

## Standard Stack

No new packages required. This phase uses only what is already in `pubspec.yaml`:

| Library | Version | Purpose | Already Installed |
|---------|---------|---------|-------------------|
| freezed_annotation | ^2.4.4 | Freezed model annotations | Yes |
| json_annotation | ^4.9.0 | JSON serialization annotations | Yes |
| freezed | ^2.5.7 | Code generation (dev) | Yes |
| json_serializable | ^6.8.0 | JSON codegen (dev) | Yes |
| build_runner | ^2.4.13 | Code generation runner (dev) | Yes |
| dio | (existing) | HTTP client | Yes |
| flutter_riverpod | (existing) | State management | Yes |
| go_router | (existing) | Routing | Yes |

## Package Legitimacy Audit

No new packages to install. All dependencies are existing. Audit not required.

## Architecture Patterns

### System Architecture Diagram

```
User Interaction (future Phase 63)
        |
        v
  [GoRouter Routes]  --premium gate--> [PaywallScreen]
        |
        v
  [Riverpod Controllers]
    |        |          |          |          |
    v        v          v          v          v
  Spools   Spool     Filaments  Analytics  Stats
  List     Detail    List       Controller Provider
    |        |          |          |          |
    +--------+----------+----------+----------+
                        |
                        v
              [PrintingRepository]
                        |
                        v
                  [Dio HTTP Client]
                        |
                        v
              [Go Backend API /api/v1/printing/*]
```

### Recommended Project Structure

```
lib/features/printing/
  models/
    printing_models.dart          # All 18 Freezed classes
    printing_models.freezed.dart  # Generated
    printing_models.g.dart        # Generated
  data/
    printing_repository.dart      # All 22 API methods
    printing_spools_controller.dart
    printing_spool_detail_controller.dart
    printing_filaments_controller.dart
    printing_analytics_controller.dart
    printing_stats_provider.dart

lib/core/api/
    printing_api_paths.dart       # New file (D-02)
```

### Pattern 1: API Paths (from `pantry_api_paths.dart`)

```dart
// Source: lib/core/api/pantry_api_paths.dart
abstract final class PrintingApiPaths {
  // Filaments
  static const String filaments = '/api/v1/printing/filaments';
  static String filament(String id) => '/api/v1/printing/filaments/$id';

  // Spools
  static const String spools = '/api/v1/printing/spools';
  static const String spoolsLow = '/api/v1/printing/spools/low';
  static String spool(String id) => '/api/v1/printing/spools/$id';
  static String spoolAdjustWeight(String id) => '/api/v1/printing/spools/$id/adjust-weight';

  // Print Jobs (nested under spool)
  static String spoolJobs(String spoolId) => '/api/v1/printing/spools/$spoolId/jobs';
  // Print Jobs (direct access)
  static String printJob(String id) => '/api/v1/printing/jobs/$id';

  // Stats & Analytics
  static const String stats = '/api/v1/printing/stats';
  static const String analyticsSummary = '/api/v1/printing/analytics/summary';
  static const String analyticsConsumption = '/api/v1/printing/analytics/consumption';
  static const String analyticsBreakdown = '/api/v1/printing/analytics/breakdown';

  // Labelmaker
  static String spoolLabel(String id) => '/api/v1/labelmaker/spool/$id';
}
```

### Pattern 2: Repository with _guard (from `supplies_repository.dart`)

```dart
// Source: lib/features/supplies/data/supplies_repository.dart
final printingRepositoryProvider = Provider<PrintingRepository>((ref) {
  return PrintingRepository(ref.read(dioProvider));
});

class PrintingRepository {
  const PrintingRepository(this._dio);
  final Dio _dio;

  Future<List<FilamentOut>> fetchFilaments() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PrintingApiPaths.filaments),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FilamentOut.fromJson)
        .toList(growable: false);
  }

  // ... same pattern for all 22 endpoints ...

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[PrintingRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
```

### Pattern 3: Paginated List Controller (from `food_controller.dart`)

```dart
// Source: lib/features/food/data/food_controller.dart
// Key features to replicate:
// - StateNotifierProvider (not .family)
// - FoodState class with status enum, items, total, isRefreshing, isLoadingMore
// - _requestId for stale request cancellation
// - _searchDebounce Timer
// - copyWith pattern with clearError flags
// - load(), refresh(), retry(), loadMore(), applyFilters(), clearFilters()
// - createItem() with FoodMutationStatus

// Note: The Go spool endpoint returns ALL spools (not paginated).
// But D-03 says "paginated list pattern from food_controller.dart".
// Implementation: fetch all from backend, implement client-side pagination/filtering.
// OR: treat the list as non-paginated (no loadMore needed) but keep search/filter.
```

### Pattern 4: Family Detail Controller (from `supplies_detail_controller.dart`)

```dart
// Source: lib/features/supplies/data/supplies_detail_controller.dart
// Key features to replicate:
// - StateNotifierProvider.family<Controller, State, String> keyed by ID
// - SuppliesDetailState with status enum, detail model, mutation statuses
// - load(), refresh(), retry() for fetch
// - deleteItem() with mutation status
// - Nested operations: addBatch/updateBatch/deleteBatch -> _runBatchMutation helper
// - _loadDetail() private helper with NotFoundException handling

// For SpoolDetailController:
// - load/refresh/retry for spool detail
// - delete spool
// - adjustWeight (mutation)
// - Print job CRUD (addJob, updateJob, deleteJob) -> _runJobMutation helper
```

### Pattern 5: Stats FutureProvider (from `food_stats_provider.dart`)

```dart
// Source: lib/features/food/data/food_stats_provider.dart
final printingStatsProvider = FutureProvider.autoDispose<PrintingStats>((ref) {
  return ref.watch(printingRepositoryProvider).fetchStats();
});
```

### Pattern 6: Premium Gate Route (from `app_router.dart:296-302`)

```dart
// Source: lib/core/routing/app_router.dart lines 296-302
GoRoute(
  path: AppRoutes.threeDPrinting,
  redirect: (context, state) {
    final container = ProviderScope.containerOf(context, listen: false);
    final tier = container.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
    if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
      return AppRoutes.subscriptions;
    }
    return null;
  },
  builder: (context, state) => const PrintingDashboardPlaceholder(), // placeholder until Phase 63
  routes: [
    GoRoute(
      path: 'create',
      builder: (c, s) => _buildPlaceholderScreen(c, '${AppRoutes.threeDPrinting}/create'),
    ),
    GoRoute(
      path: 'materials',
      builder: (c, s) => _buildPlaceholderScreen(c, '${AppRoutes.threeDPrinting}/materials'),
    ),
    GoRoute(
      path: ':id',
      builder: (c, s) => _buildPlaceholderScreen(c, '${AppRoutes.threeDPrinting}/${s.pathParameters["id"]}'),
    ),
  ],
),
```

### Pattern 7: JSON Helpers (from `supplies_models.dart`)

```dart
// Source: lib/features/supplies/models/supplies_models.dart lines 326-376
// These helpers handle Go zero-value DateTime (0001-01-01T00:00:00Z) and string/num coercion.
// They are defined as file-private functions (_) within the models file.
// MUST be duplicated in printing_models.dart (they are private to file scope).

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') {
      return null;
    }
    return DateTime.parse(trimmed);
  }
  return null;
}

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();

num? _nullableNumFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return num.tryParse(trimmed);
  }
  return null;
}

Object? _nullableNumToJson(num? value) => value;
num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;
Object _numToJson(num value) => value;
```

### Anti-Patterns to Avoid

- **Don't make helpers public:** JSON helpers are file-private (`_` prefix) per project convention. Duplicating them across model files is intentional -- they cannot be imported.
- **Don't use `@JsonValue` for material strings:** The Go backend sends material as raw strings ("PLA", "ABS"). Use `String` type in Dart, NOT a Dart enum. Dart enum would break if backend adds new materials. [VERIFIED: Go backend uses `field.String("material")` not an enum type]
- **Don't paginate the filaments list controller:** D-05 says non-paginated. The backend returns all filaments at once.
- **Don't use `dio.patch` for spool update:** The Go backend uses `PUT` for spool update (`HandleSpoolUpdate`), not PATCH. Use `_dio.put()`. Weight adjustment is the only PATCH endpoint.
- **Don't forget `@JsonSerializable(explicitToJson: true)`:** Required on Create/Update models that contain nested objects (e.g., if toJson needs to serialize nested Freezed classes). For simple flat models, it's not needed but doesn't hurt.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| JSON serialization | Manual `toJson`/`fromJson` | `freezed` + `json_serializable` codegen | 18 models with nested types; manual is error-prone |
| Go DateTime zero-value handling | Custom per-field logic | `_nullableDateTimeFromJson` helper | Already solved in supplies module |
| Go num/string coercion | Inline casting | `_numFromJson` / `_nullableNumFromJson` helpers | Go sends floats as strings sometimes |
| State management boilerplate | Custom streams | Riverpod StateNotifier pattern | Matches all existing controllers |
| API error mapping | try-catch per call | `_guard()` + `ApiErrorMapper.map()` | Consistent error handling across app |

## Common Pitfalls

### Pitfall 1: Go Zero-Value DateTime
**What goes wrong:** Go's `time.Time` zero value is `0001-01-01T00:00:00Z`, not `null`. `DateTime.parse` parses it successfully, creating a date from year 0001.
**Why it happens:** Go sends non-nil zero-value `time.Time` for unset optional time fields.
**How to avoid:** Use `_nullableDateTimeFromJson` on ALL DateTime fields. It converts Go zero-values to Dart `null`.
**Warning signs:** Dates showing as "January 1, 0001" in the UI.

### Pitfall 2: Spool List is NOT Server-Paginated
**What goes wrong:** Implementing `loadMore()` that sends offset/limit params to a backend that doesn't support pagination returns the same data repeatedly.
**Why it happens:** The Go `HandleSpoolsGetAll` uses `adapters.Query` binding `SpoolQuery{Archived *bool}` -- no offset/limit fields.
**How to avoid:** The controller should fetch all spools in one call. Client-side filtering/search is fine. If D-03's "paginated" refers to virtual scrolling UX, that's a Phase 63 UI concern; the controller just fetches all and exposes the list.
**Warning signs:** Duplicate items in list.

### Pitfall 3: Filament Update uses PUT, not PATCH
**What goes wrong:** Sending partial updates via PUT overwrites all fields with defaults.
**Why it happens:** `HandleFilamentUpdate` uses `PUT` with `FilamentUpdate` which has the same fields as `FilamentCreate`. It's a full replacement. `SpoolUpdate` also uses `PUT` (`HandleSpoolUpdate`).
**How to avoid:** `FilamentUpdate` and `SpoolUpdate` in Dart should be full objects (not partial). Only `PrintJobUpdate` has nullable fields for partial update semantics.
**Warning signs:** Fields resetting to defaults after edit.

### Pitfall 4: PrintJobCreate lacks spoolId field
**What goes wrong:** Adding `spoolId` to `PrintJobCreate` body when it's actually a URL path parameter.
**Why it happens:** The route is `/printing/spools/{spool_id}/jobs`. The `spoolId` comes from the URL, not the request body. The Go `PrintJobCreate` struct has no `SpoolID` field.
**How to avoid:** Repository method signature: `createPrintJob(String spoolId, PrintJobCreate body)`. The `spoolId` goes in the URL path.
**Warning signs:** 400 errors or unknown field warnings from backend.

### Pitfall 5: Label endpoint returns PNG, not JSON
**What goes wrong:** Dio tries to decode binary PNG as JSON and throws.
**Why it happens:** Default Dio response type is JSON.
**How to avoid:** Use `Options(responseType: ResponseType.bytes)` for the label endpoint. Return type is `Uint8List`.
**Warning signs:** `FormatException` on label fetch.

### Pitfall 6: Missing route constants in AppRoutes
**What goes wrong:** D-08 requires new route constants but forgetting to add them to `AppRoutes` class.
**Why it happens:** The placeholder only has `threeDPrinting`. Need to add `threeDPrintingCreate`, `threeDPrintingMaterials`, `threeDPrintingDetail(String id)`.
**How to avoid:** Add all new constants to `AppRoutes` class in `app_router.dart`.
**Warning signs:** Compile error referencing undefined constants.

### Pitfall 7: build_runner must be run after model changes
**What goes wrong:** Freezed models compile but `fromJson`/`toJson` don't exist at runtime.
**Why it happens:** Generated `.freezed.dart` and `.g.dart` files are stale or missing.
**How to avoid:** Run `dart run build_runner build --delete-conflicting-outputs` after creating/modifying Freezed models.
**Warning signs:** `MissingPluginException` or unresolved method errors.

## Code Examples

### Freezed Model with JSON Helpers (FilamentOut)

```dart
// Source: pattern from lib/features/supplies/models/supplies_models.dart
@freezed
class FilamentOut with _$FilamentOut {
  const factory FilamentOut({
    required String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
    required String name,
    required String material,
    @Default('') String manufacturer,
    @Default('') String colorName,
    @Default('') String colorHex,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(1.24) double density,
    @Default('filament') String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
  }) = _FilamentOut;

  factory FilamentOut.fromJson(Map<String, dynamic> json) =>
      _$FilamentOutFromJson(json);
}
```

### Repository List-returning Method (fetch list returning `List<T>`)

```dart
// Source: pattern from lib/features/supplies/data/supplies_repository.dart
Future<List<SpoolOut>> fetchSpools({bool? archived}) async {
  final queryParams = <String, dynamic>{};
  if (archived != null) queryParams['archived'] = archived;
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      PrintingApiPaths.spools,
      queryParameters: queryParams.isNotEmpty ? queryParams : null,
    ),
  );
  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(SpoolOut.fromJson)
      .toList(growable: false);
}
```

### Repository Single-item Method (fetch single `T`)

```dart
// Source: pattern from lib/features/supplies/data/supplies_repository.dart
Future<SpoolOut> fetchSpool(String id) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.spool(id)),
  );
  return SpoolOut.fromJson(response.data ?? const {});
}
```

### Repository Create Method

```dart
Future<SpoolOut> createSpool(SpoolCreate request) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PrintingApiPaths.spools,
      data: request.toJson(),
    ),
  );
  return SpoolOut.fromJson(response.data ?? const {});
}
```

### Repository Nested Resource Create (PrintJob under Spool)

```dart
Future<PrintJobOut> createPrintJob(String spoolId, PrintJobCreate request) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PrintingApiPaths.spoolJobs(spoolId),
      data: request.toJson(),
    ),
  );
  return PrintJobOut.fromJson(response.data ?? const {});
}
```

### Repository Binary Response (Label PNG)

```dart
Future<Uint8List> fetchSpoolLabel(String id) async {
  final response = await _guard(
    () => _dio.get<List<int>>(
      PrintingApiPaths.spoolLabel(id),
      options: Options(responseType: ResponseType.bytes),
    ),
  );
  return Uint8List.fromList(response.data ?? const []);
}
```

### Analytics Controller with Future.wait (D-06)

```dart
// Pattern: load 3 independent API calls in parallel
class PrintingAnalyticsController extends StateNotifier<PrintingAnalyticsState> {
  Future<void> load() async {
    state = state.copyWith(status: PrintingAnalyticsStatus.loading);
    try {
      final results = await Future.wait([
        _repository.fetchAnalyticsSummary(),
        _repository.fetchConsumption(),
        _repository.fetchBreakdown(),
      ]);
      state = state.copyWith(
        status: PrintingAnalyticsStatus.loaded,
        summary: results[0] as AnalyticsSummary,
        consumption: results[1] as ConsumptionResponse,
        breakdown: results[2] as BreakdownResponse,
      );
    } catch (error) {
      state = state.copyWith(status: PrintingAnalyticsStatus.failure, error: error);
    }
  }
}
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Riverpod code generation | Manual StateNotifier | Project convention | This project uses manual StateNotifier, not riverpod_generator for controllers |
| `@JsonEnum` for string enums | Raw String fields | Project convention | Material type is a plain String, not Dart enum, to handle backend extensibility |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `PrintingDashboardPlaceholder` widget name for the temporary route builder | Route Pattern | Low -- just a placeholder name; will be replaced in Phase 63 |
| A2 | Spool list controller needs client-side search/filter since backend is not paginated | Pitfall 2 | Medium -- D-03 says "paginated"; if backend adds pagination later, controller needs adjustment |
| A3 | `_nullableDateTimeFromJson` helpers must be duplicated (file-private) | JSON Helpers | Low -- this is proven pattern from supplies and food modules |

## Open Questions

1. **Spool "paginated" controller vs. non-paginated backend**
   - What we know: Go backend returns all spools at once (no offset/limit). D-03 says "paginated list pattern from food_controller.dart".
   - What's unclear: Does "paginated" mean client-side virtual scrolling, or does the planner expect server-side pagination?
   - Recommendation: Implement the food_controller pattern structure (status enum, loadMore capability, search debounce) but fetch all from backend in one call. `loadMore()` can be a no-op or omitted. The pattern is reusable if backend adds pagination later.

2. **PrintingLocationSummary model**
   - What we know: CONTEXT.md mentions "PrintingLocationSummary default to null" in Spool. But SpoolOut in Go only has `locationId *uuid.UUID`, not a nested location object.
   - What's unclear: Is there a plan to add embedded location data to the spool response?
   - Recommendation: Only include `locationId` (String?) in SpoolOut. Skip `PrintingLocationSummary` unless the backend is updated. This reduces model count to ~17-18.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | pubspec.yaml (test dependencies section) |
| Quick run command | `flutter test test/features/printing/` |
| Full suite command | `flutter test` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| PRNT-01 | Freezed models serialize/deserialize correctly | unit | `flutter test test/features/printing/models/printing_models_test.dart -x` | Wave 0 |
| PRNT-02 | Repository methods call correct endpoints | unit | `flutter test test/features/printing/data/printing_repository_test.dart -x` | Wave 0 |
| PRNT-03 | Controllers manage state transitions | unit | `flutter test test/features/printing/data/` | Wave 0 |
| PRNT-04 | Routes registered and premium gate works | unit | `flutter test test/core/routing/printing_route_test.dart -x` | Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/features/printing/`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `test/features/printing/models/printing_models_test.dart` -- covers PRNT-01
- [ ] `test/features/printing/data/printing_repository_test.dart` -- covers PRNT-02
- [ ] `test/features/printing/data/printing_controllers_test.dart` -- covers PRNT-03
- [ ] `test/core/routing/printing_route_test.dart` -- covers PRNT-04

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Handled by existing Dio interceptors + auth token |
| V3 Session Management | no | Handled by existing auth layer |
| V4 Access Control | yes | Premium gate redirect in GoRouter; backend enforces group-level access |
| V5 Input Validation | yes | Freezed models enforce types; backend validates with `validate` tags |
| V6 Cryptography | no | No crypto in data layer |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| API path injection via string interpolation | Tampering | UUID validation on backend; Dart String type prevents injection |
| Premium feature bypass | Elevation | Client-side gate is UX only; backend enforces subscription check |

## Sources

### Primary (HIGH confidence)
- Go backend source: `modules/printing/backend/repo/repo_filament.go` -- FilamentCreate/Update/Out structs
- Go backend source: `modules/printing/backend/repo/repo_spool.go` -- SpoolCreate/Update/Out, WeightAdjustment structs
- Go backend source: `modules/printing/backend/repo/repo_print_job.go` -- PrintJobCreate/Update/Out, PrintingStats structs
- Go backend source: `modules/printing/backend/repo/repo_printing_analytics.go` -- AnalyticsSummary, ConsumptionMonth/Response, MaterialBreakdown, QuarterlySpend, BreakdownResponse structs
- Go backend source: `modules/printing/backend/app/api/routes_printing.go` -- all 22 route registrations
- Go backend source: `modules/printing/backend/handlers/v1_ctrl_printing.go` -- handler request/response types
- Flutter codebase: `lib/features/supplies/models/supplies_models.dart` -- Freezed model + JSON helper pattern
- Flutter codebase: `lib/features/supplies/data/supplies_repository.dart` -- Repository _guard pattern
- Flutter codebase: `lib/features/food/data/food_controller.dart` -- Paginated list controller pattern
- Flutter codebase: `lib/features/supplies/data/supplies_detail_controller.dart` -- Family detail controller pattern
- Flutter codebase: `lib/core/api/pantry_api_paths.dart` -- API path constants pattern
- Flutter codebase: `lib/core/routing/app_router.dart` -- Route registration + premium gate

### Secondary (MEDIUM confidence)
None needed -- all information sourced from project codebase.

### Tertiary (LOW confidence)
None.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH -- no new libraries; all existing
- Architecture: HIGH -- direct replication of proven patterns from supplies/food modules
- Pitfalls: HIGH -- derived from concrete Go struct definitions and handler implementations
- Field mappings: HIGH -- verified against actual Go source code

**Research date:** 2026-05-22
**Valid until:** 2026-06-22 (stable -- backend API is implemented and unlikely to change)
