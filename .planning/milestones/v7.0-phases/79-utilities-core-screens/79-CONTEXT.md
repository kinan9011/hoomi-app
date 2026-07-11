# Phase 79: Utilities Core Screens - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 79 delivers the operational data screens for utility meters: contracts CRUD, reading entry (modal), reading history (paginated list), and device management per meter. Users can fully manage contracts (allowance, tiers, standing charge, prepayment, billing cycle), record readings in cumulative or delta mode with DateTime picker, browse a paginated reading history log, and add/rename/delete devices from a dedicated devices screen. Frontend only — backend APIs already live.

</domain>

<decisions>
## Implementation Decisions

### Screen Navigation Structure
- Contracts, reading history, and devices each get a dedicated push route nested under `/utilities/meters/:id`
- Entry points are action rows with chevrons in the meter detail body (matches items/locations pattern)
- Contract form is a full push screen (`/utilities/meters/:id/contracts/create` and `.../contracts/:cid/edit`)
- Reading entry is a modal bottom sheet — quick single-form action, not a full nav destination
- Reading history is a separate push screen `/utilities/meters/:id/readings`

### Contract & Reading Data Model
- Cost tier rules stored as `String` (raw JSON passthrough from backend) — no local parsing needed; Phase 80 cost engine interprets it
- `allowanceUnit` is a separate `String` field on contract (may differ from meter unit, e.g. meter=kWh, allowance=£)
- Reading mode enum: `cumulative` / `delta` (exact backend casing)
- Timestamp granularity: DateTime (date + time) — readings can be multiple per day

### Device List UX
- Device model: `name` (required String) + `powerWatts` (nullable double) + `notes` (optional String)
- Add via FAB on devices screen; rename via inline dialog (tap item); delete via swipe-to-delete or dialog confirm
- Entry point: action row in meter detail → push route `/utilities/meters/:id/devices`

### Claude's Discretion
- Pagination strategy for readings (page/limit vs cursor) — use page+limit matching food/items pattern
- Exact l10n key naming — follow `utilities` prefix convention from Phase 78
- Error/empty state copy — follow Phase 78 utilities tone

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `HoomiColors`, `HoomiSpacing` — all theming/layout tokens
- `UtilitiesRepository` in `data/utilities_repository.dart` — extend with contract/reading/device methods
- `UtilitiesApiPaths` in `core/api/utilities_api_paths.dart` — add new path constants here
- `utilities_models.dart` — add new @freezed models here (MeterContract*, MeterReading*, MeterDevice*)
- `UtilitiesMeterDetailScreen` — add action rows here to link to new screens
- `AppRoutes` class — add new route path constants
- `ErrorView`, `LoadingView` — existing shared widgets for async states
- `ConfirmDeleteSheet` pattern (from items/printing) — reuse for contract/device delete confirmation

### Established Patterns
- `@freezed` models with `.fromJson`/`.toJson` in `utilities_models.dart`
- `StateNotifierProvider` controllers with `_guard` in repository
- `FutureProvider.autoDispose.family` for detail fetches (see `_meterDetailProvider`)
- `ConsumerWidget` screens with `ref.watch(provider).when(loading/error/data)`
- `build_runner build` required after all @freezed model additions
- `flutter gen-l10n` required after ARB additions

### Integration Points
- `utilities_repository.dart` — new contract/reading/device CRUD methods
- `utilities_api_paths.dart` — new path constants for each resource
- `app_router.dart` — nested GoRoute entries under `/utilities/meters/:id`
- `app_en.arb` + `app_ar.arb` — new l10n keys with `utilities` prefix
- `utilities_meter_detail_screen.dart` — add 3 action rows linking to new screens

</code_context>

<specifics>
## Specific Ideas

No specific UI references provided — use established Hoomi design system patterns (HoomiColors, card-based layout, FAB for primary add action, swipe-to-delete for list items).

</specifics>

<deferred>
## Deferred Ideas

- Cost engine panel and prepayment balance display (Phase 80)
- Usage trends chart and anomaly flags (Phase 80)
- CSV export for readings (Phase 80)
- HomeAssistant ingestion device breakdown (Phase 80)

</deferred>
