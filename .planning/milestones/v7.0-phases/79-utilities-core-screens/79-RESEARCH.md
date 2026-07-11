# Phase 79: Utilities Core Screens — Research

**Researched:** 2026-06-20
**Domain:** Flutter / Riverpod / GoRouter — nested resource CRUD screens
**Confidence:** HIGH (codebase verified, patterns confirmed in-repo)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Contracts, reading history, and devices each get a dedicated push route nested under `/utilities/meters/:id`
- Entry points are action rows with chevrons in the meter detail body (matches items/locations pattern)
- Contract form is a full push screen (`/utilities/meters/:id/contracts/create` and `.../contracts/:cid/edit`)
- Reading entry is a modal bottom sheet — quick single-form action, not a full nav destination
- Reading history is a separate push screen `/utilities/meters/:id/readings`
- Cost tier rules stored as `String` (raw JSON passthrough from backend) — no local parsing
- `allowanceUnit` is a separate `String` field on contract
- Reading mode enum: `cumulative` / `delta` (exact backend casing)
- Timestamp granularity: DateTime (date + time)
- Device model: `name` (required String) + `powerWatts` (nullable double) + `notes` (optional String)
- Add via FAB on devices screen; rename via inline dialog (tap item); delete via swipe-to-delete or dialog confirm
- Device entry point: action row in meter detail → push route `/utilities/meters/:id/devices`

### Claude's Discretion
- Pagination strategy for readings — use page+limit matching food/items pattern
- Exact l10n key naming — follow `utilities` prefix convention from Phase 78
- Error/empty state copy — follow Phase 78 utilities tone

### Deferred Ideas (OUT OF SCOPE)
- Cost engine panel and prepayment balance display (Phase 80)
- Usage trends chart and anomaly flags (Phase 80)
- CSV export for readings (Phase 80)
- HomeAssistant ingestion device breakdown (Phase 80)
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| UTIL-03 | User can add, edit, and delete contracts for a meter (allowance units, cost tier rules, standing charge, prepayment amount, billing cycle) | MeterContract* @freezed models + ContractListController (family) + push routes |
| UTIL-04 | User can record a new reading in cumulative or delta mode with timestamp picker; saved and history updates immediately | MeterReading* models + ReadingFormController + modal bottom sheet + invalidate history provider |
| UTIL-05 | User can scroll through paginated reading history log (timestamp, value, mode per entry) | ReadingHistoryController with page+limit pagination (ActivityTabController pattern) + push screen |
| UTIL-06 | User can add, rename, and remove devices associated with a meter | MeterDevice* models + DeviceListController (family) + FAB add + inline rename dialog + swipe-to-delete |
</phase_requirements>

---

## API Endpoints

No backend API documentation was found in the repo. Endpoints are inferred from the existing `UtilitiesApiPaths` pattern (`/api/v1/utilities/meters`, `/api/v1/utilities/meters/{id}`) and standard REST conventions for nested resources. [ASSUMED]

```
# Contracts (nested under meter)
GET    /api/v1/utilities/meters/{meterId}/contracts
POST   /api/v1/utilities/meters/{meterId}/contracts
GET    /api/v1/utilities/meters/{meterId}/contracts/{contractId}
PUT    /api/v1/utilities/meters/{meterId}/contracts/{contractId}
DELETE /api/v1/utilities/meters/{meterId}/contracts/{contractId}

# Readings (paginated)
GET    /api/v1/utilities/meters/{meterId}/readings?page={n}&limit={m}
POST   /api/v1/utilities/meters/{meterId}/readings
DELETE /api/v1/utilities/meters/{meterId}/readings/{readingId}

# Devices
GET    /api/v1/utilities/meters/{meterId}/devices
POST   /api/v1/utilities/meters/{meterId}/devices
PUT    /api/v1/utilities/meters/{meterId}/devices/{deviceId}
DELETE /api/v1/utilities/meters/{meterId}/devices/{deviceId}
```

**`UtilitiesApiPaths` additions** (in `lib/core/api/utilities_api_paths.dart`):

```dart
// Contracts
static String contracts(String meterId) =>
    '/api/v1/utilities/meters/$meterId/contracts';
static String contract(String meterId, String contractId) =>
    '/api/v1/utilities/meters/$meterId/contracts/$contractId';

// Readings
static String readings(String meterId) =>
    '/api/v1/utilities/meters/$meterId/readings';
static String reading(String meterId, String readingId) =>
    '/api/v1/utilities/meters/$meterId/readings/$readingId';

// Devices
static String devices(String meterId) =>
    '/api/v1/utilities/meters/$meterId/devices';
static String device(String meterId, String deviceId) =>
    '/api/v1/utilities/meters/$meterId/devices/$deviceId';
```

**Landmine:** If the backend uses a different nesting style (e.g. `/api/v1/contracts?meterId=...`) the paths above must be updated. The _guard pattern in the repository will surface 404s clearly.

---

## Data Models

All models go in `lib/features/utilities/models/utilities_models.dart` (alongside existing Meter* models). Run `flutter pub run build_runner build` after adding.

### Enums

```dart
enum BillingCycle { monthly, quarterly, annual, custom }

enum ReadingMode { cumulative, delta }
```

### MeterContract

```dart
@freezed
class MeterContractCreate with _$MeterContractCreate {
  const factory MeterContractCreate({
    required double allowanceAmount,
    required String allowanceUnit,
    @Default('') String costTierRules,   // raw JSON string, opaque to frontend
    @Default(0.0) double standingCharge,
    double? prepaymentAmount,
    required BillingCycle billingCycle,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
  }) = _MeterContractCreate;
  factory MeterContractCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractCreateFromJson(json);
}

@freezed
class MeterContractUpdate with _$MeterContractUpdate {
  const factory MeterContractUpdate({
    double? allowanceAmount,
    String? allowanceUnit,
    String? costTierRules,
    double? standingCharge,
    double? prepaymentAmount,
    BillingCycle? billingCycle,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
  }) = _MeterContractUpdate;
  factory MeterContractUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractUpdateFromJson(json);
}

@freezed
class MeterContractOut with _$MeterContractOut {
  const factory MeterContractOut({
    required String id,
    required String meterId,
    required double allowanceAmount,
    required String allowanceUnit,
    @Default('') String costTierRules,
    @Default(0.0) double standingCharge,
    double? prepaymentAmount,
    required BillingCycle billingCycle,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? startDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? endDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _MeterContractOut;
  factory MeterContractOut.fromJson(Map<String, dynamic> json) =>
      _$MeterContractOutFromJson(json);
}
```

### MeterReading

```dart
@freezed
class MeterReadingCreate with _$MeterReadingCreate {
  const factory MeterReadingCreate({
    required double value,
    required ReadingMode mode,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    required DateTime recordedAt,
    @Default('') String notes,
  }) = _MeterReadingCreate;
  factory MeterReadingCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingCreateFromJson(json);
}

@freezed
class MeterReadingOut with _$MeterReadingOut {
  const factory MeterReadingOut({
    required String id,
    required String meterId,
    required double value,
    required ReadingMode mode,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    required DateTime recordedAt,
    @Default('') String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
  }) = _MeterReadingOut;
  factory MeterReadingOut.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingOutFromJson(json);
}
```

Note: No `MeterReadingUpdate` — readings are append-only (delete + re-add). [ASSUMED — confirm if backend supports PATCH on readings.]

### MeterDevice

```dart
@freezed
class MeterDeviceCreate with _$MeterDeviceCreate {
  const factory MeterDeviceCreate({
    required String name,
    double? powerWatts,
    @Default('') String notes,
  }) = _MeterDeviceCreate;
  factory MeterDevingCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceCreateFromJson(json);
}

@freezed
class MeterDeviceUpdate with _$MeterDeviceUpdate {
  const factory MeterDeviceUpdate({
    String? name,
    double? powerWatts,
    String? notes,
  }) = _MeterDeviceUpdate;
  factory MeterDeviceUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceUpdateFromJson(json);
}

@freezed
class MeterDeviceOut with _$MeterDeviceOut {
  const factory MeterDeviceOut({
    required String id,
    required String meterId,
    required String name,
    double? powerWatts,
    @Default('') String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _MeterDeviceOut;
  factory MeterDeviceOut.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceOutFromJson(json);
}
```

**Serialization helpers:** Reuse `_nullableDateTimeFromJson` / `_nullableDateTimeToJson` already defined in `utilities_models.dart`. [VERIFIED: codebase]

**Landmine:** Freezed requires `part` directives to be regenerated after adding new classes. `build_runner build` must run between Plan 79-01 merge and any plan that imports these models.

---

## Controller Architecture

All new controllers follow `StateNotifierProvider.autoDispose.family<Controller, State, String>` parameterized by `meterId`. This matches `ActivityTabController`, `ConditionHistoryTabController`, `ItemDetailController` — all verified in-repo. [VERIFIED: codebase]

### Pattern Template (verified from activity_tab_controller.dart)

```dart
final xyzControllerProvider =
    StateNotifierProvider.autoDispose.family<XyzController, XyzState, String>(
  (ref, meterId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return XyzController(
      repository: ref.read(utilitiesRepositoryProvider),
      meterId: meterId,
      cancelToken: cancelToken,
    )..load();
  },
);
```

### ContractListController
- **Provider:** `contractListControllerProvider` (autoDispose.family, key: meterId)
- **State:** `ContractListState` — status enum (initial/loading/loaded/empty/failure), `List<MeterContractOut> contracts`, `Object? error`
- **Methods:** `load()`, `refresh()`, `add(MeterContractCreate)`, `update(String cid, MeterContractUpdate)`, `delete(String cid)` — optimistic list splice on delete
- **File:** `lib/features/utilities/data/utilities_contract_list_controller.dart`

### ContractFormController
- **Provider:** `contractFormControllerProvider` (autoDispose, no family — form is transient)
- **State:** `ContractFormState` — status enum (idle/submitting/success/failure), `Object? error`
- **Methods:** `submit(String meterId, MeterContractCreate)`, `submitUpdate(String meterId, String cid, MeterContractUpdate)`
- **File:** `lib/features/utilities/data/utilities_contract_form_controller.dart`

### ReadingFormController
- **Provider:** `readingFormControllerProvider` (autoDispose — modal is transient)
- **State:** `ReadingFormState` — status (idle/submitting/success/failure), `Object? error`
- **Methods:** `submit(String meterId, MeterReadingCreate)` → on success: `ref.invalidate(readingHistoryControllerProvider(meterId))`
- **File:** `lib/features/utilities/data/utilities_reading_form_controller.dart`

### ReadingHistoryController
- **Provider:** `readingHistoryControllerProvider` (autoDispose.family, key: meterId)
- **State:** `ReadingHistoryState` — status, `List<MeterReadingOut> readings`, `int currentPage`, `int totalCount`, `int pageSize`, `bool isLoadingMore`, `bool isLoadingMoreError`
- **Pagination:** page+limit (page=1, limit=25) — matches ActivityTabController exactly. `hasMore = readings.length < totalCount`
- **Methods:** `load()`, `loadMore()`, `refresh()`
- **File:** `lib/features/utilities/data/utilities_reading_history_controller.dart`

### DeviceListController
- **Provider:** `deviceListControllerProvider` (autoDispose.family, key: meterId)
- **State:** `DeviceListState` — status, `List<MeterDeviceOut> devices`, `Object? error`
- **Methods:** `load()`, `refresh()`, `add(MeterDeviceCreate)`, `rename(String did, MeterDeviceUpdate)`, `delete(String did)` — optimistic splice
- **File:** `lib/features/utilities/data/utilities_device_list_controller.dart`

---

## Repository Extensions

Add to `UtilitiesRepository` in `lib/features/utilities/data/utilities_repository.dart`:

```dart
// ─── Contracts ───────────────────────────────────────────────────────────────

Future<List<MeterContractOut>> fetchContracts(String meterId, {CancelToken? cancelToken}) async { ... }
Future<MeterContractOut> createContract(String meterId, MeterContractCreate request, {CancelToken? cancelToken}) async { ... }
Future<MeterContractOut> updateContract(String meterId, String contractId, MeterContractUpdate request, {CancelToken? cancelToken}) async { ... }
Future<void> deleteContract(String meterId, String contractId, {CancelToken? cancelToken}) async { ... }

// ─── Readings ─────────────────────────────────────────────────────────────────

Future<ReadingsPage> fetchReadings(String meterId, {int page = 1, int limit = 25, CancelToken? cancelToken}) async { ... }
Future<MeterReadingOut> createReading(String meterId, MeterReadingCreate request, {CancelToken? cancelToken}) async { ... }
Future<void> deleteReading(String meterId, String readingId, {CancelToken? cancelToken}) async { ... }

// ─── Devices ──────────────────────────────────────────────────────────────────

Future<List<MeterDeviceOut>> fetchDevices(String meterId, {CancelToken? cancelToken}) async { ... }
Future<MeterDeviceOut> createDevice(String meterId, MeterDeviceCreate request, {CancelToken? cancelToken}) async { ... }
Future<MeterDeviceOut> updateDevice(String meterId, String deviceId, MeterDeviceUpdate request, {CancelToken? cancelToken}) async { ... }
Future<void> deleteDevice(String meterId, String deviceId, {CancelToken? cancelToken}) async { ... }
```

`ReadingsPage` is a simple non-@freezed class: `{ List<MeterReadingOut> readings, int total }`. Use the same pattern as `FoodItemsPage` / `ItemsPage` already in the codebase. [VERIFIED: codebase pattern]

---

## Route Plan

### New AppRoutes constants (in `AppRoutes` class, app_router.dart)

```dart
static String utilitiesContracts(String id) => '/utilities/meters/$id/contracts';
static String utilitiesContractCreate(String id) => '/utilities/meters/$id/contracts/create';
static String utilitiesContractEdit(String id, String cid) => '/utilities/meters/$id/contracts/$cid/edit';
static String utilitiesReadings(String id) => '/utilities/meters/$id/readings';
static String utilitiesDevices(String id) => '/utilities/meters/$id/devices';
```

### GoRoute additions nested under `meters/:id`

```dart
GoRoute(
  path: 'meters/:id',
  builder: (c, s) => UtilitiesMeterDetailScreen(meterId: s.pathParameters['id']!),
  routes: [
    GoRoute(path: 'edit', builder: ...),   // existing

    // New in Phase 79:
    GoRoute(
      path: 'contracts',
      builder: (c, s) => UtilitiesContractListScreen(meterId: s.pathParameters['id']!),
      routes: [
        GoRoute(
          path: 'create',
          builder: (c, s) => UtilitiesContractFormScreen(meterId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: ':cid/edit',
          builder: (c, s) => UtilitiesContractFormScreen(
            meterId: s.pathParameters['id']!,
            contractId: s.pathParameters['cid']!,
          ),
        ),
      ],
    ),
    GoRoute(
      path: 'readings',
      builder: (c, s) => UtilitiesReadingHistoryScreen(meterId: s.pathParameters['id']!),
    ),
    GoRoute(
      path: 'devices',
      builder: (c, s) => UtilitiesDeviceListScreen(meterId: s.pathParameters['id']!),
    ),
  ],
),
```

**Note:** Reading entry (modal bottom sheet) has no route — triggered from `UtilitiesReadingHistoryScreen` FAB via `showModalBottomSheet`. [VERIFIED: locked decision]

### Allowlist additions

The router has an allowlist array near line 1002. Add all new path patterns there:
```dart
AppRoutes.utilitiesContracts(''),   // or the full pattern variants
AppRoutes.utilitiesReadings(''),
AppRoutes.utilitiesDevices(''),
```
Check exact allowlist format in app_router.dart around line 1000 before writing.

---

## L10n Keys

All new keys use `utilities` prefix. Add to both `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`.

### Contracts

```
utilitiesContractsTitle           = "Contracts"
utilitiesContractsEmpty           = "No contracts yet"
utilitiesContractsEmptyBody       = "Add a contract to track allowances and billing."
utilitiesAddContractCta           = "Add Contract"
utilitiesAddContractTitle         = "Add Contract"
utilitiesEditContractTitle        = "Edit Contract"
utilitiesContractAllowanceAmount  = "Allowance amount"
utilitiesContractAllowanceUnit    = "Allowance unit"
utilitiesContractAllowanceHint    = "e.g. 500"
utilitiesContractStandingCharge   = "Standing charge"
utilitiesContractPrepayment       = "Prepayment amount"
utilitiesContractBillingCycle     = "Billing cycle"
utilitiesContractBillingMonthly   = "Monthly"
utilitiesContractBillingQuarterly = "Quarterly"
utilitiesContractBillingAnnual    = "Annual"
utilitiesContractBillingCustom    = "Custom"
utilitiesContractStartDate        = "Start date"
utilitiesContractEndDate          = "End date"
utilitiesContractCostTierRules    = "Cost tier rules (JSON)"
utilitiesContractSave             = "Save Contract"
utilitiesContractSaveChanges      = "Save Changes"
utilitiesContractSavedSuccess     = "Contract saved"
utilitiesContractUpdatedSuccess   = "Changes saved"
utilitiesContractSaveError        = "Could not save contract. Try again."
utilitiesDeleteContractTitle      = "Delete contract?"
utilitiesDeleteContractBody       = "This cannot be undone."
utilitiesDeleteContractConfirm    = "Delete Contract"
utilitiesDeleteContractCancel     = "Keep Contract"
utilitiesDeleteContractSuccess    = "Contract deleted"
utilitiesDeleteContractError      = "Could not delete contract. Try again."
utilitiesContractLoadError        = "Could not load contracts. Try again."
```

### Readings

```
utilitiesReadingsTitle          = "Reading History"
utilitiesReadingsEmpty          = "No readings yet"
utilitiesReadingsEmptyBody      = "Record your first reading to start tracking usage."
utilitiesAddReadingTooltip      = "Record reading"
utilitiesAddReadingTitle        = "Record Reading"
utilitiesReadingValue           = "Value"
utilitiesReadingValueHint       = "e.g. 12345.6"
utilitiesReadingValueRequired   = "Value is required"
utilitiesReadingMode            = "Mode"
utilitiesReadingModeCumulative  = "Cumulative"
utilitiesReadingModeDelta       = "Delta (usage since last)"
utilitiesReadingTimestamp       = "Recorded at"
utilitiesReadingNotes           = "Notes"
utilitiesReadingNotesHint       = "Optional notes"
utilitiesReadingSave            = "Save Reading"
utilitiesReadingSavedSuccess    = "Reading recorded"
utilitiesReadingSaveError       = "Could not save reading. Try again."
utilitiesDeleteReadingConfirm   = "Delete Reading"
utilitiesDeleteReadingSuccess   = "Reading deleted"
utilitiesDeleteReadingError     = "Could not delete reading. Try again."
utilitiesReadingsLoadError      = "Could not load readings. Try again."
utilitiesReadingsLoadingMore    = "Loading more…"
```

### Devices

```
utilitiesDevicesTitle         = "Devices"
utilitiesDevicesEmpty         = "No devices yet"
utilitiesDevicesEmptyBody     = "Add devices connected to this meter."
utilitiesAddDeviceTooltip     = "Add device"
utilitiesDeviceNameLabel      = "Name"
utilitiesDeviceNameHint       = "e.g. Washing machine"
utilitiesDeviceNameRequired   = "Name is required"
utilitiesDevicePowerLabel     = "Power (watts)"
utilitiesDevicePowerHint      = "e.g. 2000"
utilitiesDeviceNotesLabel     = "Notes"
utilitiesDeviceNotesHint      = "Optional notes"
utilitiesDeviceAddTitle       = "Add Device"
utilitiesDeviceRenameTitle    = "Rename Device"
utilitiesDeviceSave           = "Save Device"
utilitiesDeviceSaveError      = "Could not save device. Try again."
utilitiesDeleteDeviceTitle    = "Remove device?"
utilitiesDeleteDeviceBody     = "This cannot be undone."
utilitiesDeleteDeviceConfirm  = "Remove Device"
utilitiesDeleteDeviceCancel   = "Keep Device"
utilitiesDeleteDeviceSuccess  = "Device removed"
utilitiesDeleteDeviceError    = "Could not remove device. Try again."
utilitiesDevicesLoadError     = "Could not load devices. Try again."
```

### Meter Detail Action Rows (additions to detail screen)

```
utilitiesContractsRowLabel   = "Contracts"
utilitiesReadingsRowLabel    = "Reading History"
utilitiesDevicesRowLabel     = "Devices"
```

---

## Plan Decomposition

### Plan 79-01: Models + API Paths + Repository (UTIL-03, UTIL-04, UTIL-05, UTIL-06 data layer)
- Add `BillingCycle`, `ReadingMode` enums
- Add `MeterContractCreate/Update/Out`, `MeterReadingCreate/Out`, `MeterDeviceCreate/Update/Out` @freezed models to `utilities_models.dart`
- Add `ReadingsPage` plain class
- Extend `UtilitiesApiPaths` with contracts/readings/devices path helpers
- Extend `UtilitiesRepository` with all 11 new methods
- Run `flutter pub run build_runner build`
- Run `flutter analyze` — must be clean

### Plan 79-02: Contracts screens + controller + routes (UTIL-03)
- `utilities_contract_list_controller.dart` — ContractListController (autoDispose.family)
- `utilities_contract_form_controller.dart` — ContractFormController (autoDispose)
- `ui/utilities_contract_list_screen.dart` — list with FAB, swipe-to-delete
- `ui/utilities_contract_form_screen.dart` — push screen for add/edit
- Add routes in `app_router.dart` (contracts, contracts/create, contracts/:cid/edit)
- Add AppRoutes constants
- Add action row in `UtilitiesMeterDetailScreen`
- Add l10n keys (contracts section above)
- Run `flutter gen-l10n`, `flutter analyze`

### Plan 79-03: Reading modal + history screen + controller + routes (UTIL-04, UTIL-05)
- `utilities_reading_form_controller.dart` — ReadingFormController (autoDispose)
- `utilities_reading_history_controller.dart` — ReadingHistoryController paginated (autoDispose.family)
- `ui/utilities_reading_history_screen.dart` — paginated list, FAB opens modal
- `ui/widgets/utilities_reading_form_sheet.dart` — modal bottom sheet widget (NOT a screen)
- Add route `/utilities/meters/:id/readings` in `app_router.dart`
- Add AppRoutes constant `utilitiesReadings`
- Add action row in `UtilitiesMeterDetailScreen`
- Add l10n keys (readings section above)
- Run `flutter gen-l10n`, `flutter analyze`

### Plan 79-04: Device list screen + controller + routes (UTIL-06)
- `utilities_device_list_controller.dart` — DeviceListController (autoDispose.family)
- `ui/utilities_device_list_screen.dart` — list with FAB, swipe-to-delete, inline rename dialog
- Add route `/utilities/meters/:id/devices` in `app_router.dart`
- Add AppRoutes constant `utilitiesDevices`
- Add action row in `UtilitiesMeterDetailScreen`
- Add l10n keys (devices section above)
- Run `flutter gen-l10n`, `flutter analyze`

### Plan 79-05: Meter detail action rows + integration sweep + smoke test
- Finalize all three action rows in `UtilitiesMeterDetailScreen` (if not done incrementally in 79-02/03/04)
- Add action row l10n keys (`utilitiesContractsRowLabel`, etc.)
- Run full `flutter pub run build_runner build`
- Run `flutter gen-l10n`
- Run `flutter analyze` — expect clean
- Run `flutter test test/app_smoke_test.dart`

**Note:** Action rows can be added incrementally at the end of each plan (79-02 adds contracts row, 79-03 adds readings row, 79-04 adds devices row). Plan 79-05 becomes a final integration/sweep plan only. If each plan adds its own row, 79-05 shrinks to just the build/analyze/test gate.

---

## Implementation Notes / Landmines

### 1. build_runner must run BEFORE any plan uses the new models
Plan 79-01 must be fully merged and `build_runner build` run successfully before Plans 79-02 through 79-04 can compile. If parallel development is attempted, the `.freezed.dart` and `.g.dart` files for the new models won't exist.

### 2. `_nullableDateTimeFromJson` is a file-level private function
It exists in `utilities_models.dart` and will be accessible to all @freezed classes in that same file. Do NOT copy it — just use it. The `@JsonKey` annotation on new DateTime fields must reference the same function names exactly as the Meter models do. [VERIFIED: codebase]

### 3. Typo in model code above — fix before use
In `MeterDeviceCreate.fromJson`, the factory name has a typo (`MeterDevingCreate`) — this was a research-file transcription error. The actual implementation must use `MeterDeviceCreate.fromJson`.

### 4. Router allowlist
The `app_router.dart` near line 1002 has an allowlist array. All new paths must be added there or navigation will be blocked silently. Verify the exact format before writing. [VERIFIED: line 1002 confirmed by grep]

### 5. `showModalBottomSheet` usage for reading entry
The reading modal must be invoked with `context.mounted` guard before calling `showModalBottomSheet` after any async gap. Use the same pattern as `_showDeleteSheet` in `UtilitiesMeterDetailScreen`. [VERIFIED: codebase pattern]

### 6. Pagination query params for readings
The food controller uses `offset`+`limit`; the items controller uses `page`+`pageSize`. CONTEXT.md says "use page+limit matching food/items pattern." Use `page` + `limit` as query param names (most common in this codebase). Confirm actual backend param names when first testing. [ASSUMED — backend param names not documented in repo]

### 7. Reading history: reverse chronological order
Readings should display newest-first. The sort order must be specified in the API request (`?orderBy=recordedAt&order=desc` or equivalent) if the backend doesn't default to it. Add this as a query param in `fetchReadings`. [ASSUMED]

### 8. Dart analyzer has 402 existing issues
Prior observation (Jun 20) notes 402 analyzer issues project-wide. Plans must run `flutter analyze` and treat only NEW issues as blockers — do not attempt to fix pre-existing issues in Phase 79 scope.

### 9. BillingCycle / ReadingMode JSON serialization
Freezed's default enum JSON serialization uses the enum `.name` property (e.g. `"monthly"`, `"cumulative"`). If the backend sends different casing (e.g. `"MONTHLY"`, `"CUMULATIVE"`), add `@JsonValue('monthly')` annotations to enum variants. [ASSUMED — verify against backend response]

### 10. No update endpoint for readings (assumption)
Readings are assumed append-only (create + delete, no PUT). If the backend does support updates, add `MeterReadingUpdate` model and repository method. [ASSUMED]

---

## Sources

- [VERIFIED: codebase] `lib/features/utilities/` — all existing utilities files read directly
- [VERIFIED: codebase] `lib/features/items/data/activity_tab_controller.dart` — pagination + autoDispose.family pattern
- [VERIFIED: codebase] `lib/features/food/data/food_controller.dart` — offset+limit pagination pattern
- [VERIFIED: codebase] `lib/core/routing/app_router.dart` lines 480–511 — existing utilities routes
- [VERIFIED: codebase] `lib/core/api/utilities_api_paths.dart` — base path structure
- [VERIFIED: codebase] `lib/l10n/app_en.arb` lines 2429–2492 — existing utilities l10n keys
- [ASSUMED] All API endpoint paths — inferred from REST conventions, no backend spec in repo
