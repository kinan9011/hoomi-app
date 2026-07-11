# Phase 80: Utilities Advanced - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning
**Mode:** Auto-generated (--auto flag, all recommended answers accepted)

<domain>
## Phase Boundary

Phase 80 completes the Utilities module with advanced analytics and integration features: cost engine panel (consumption/cost/prepayment/projection), usage stats screen with fl_chart trends and anomaly flags, a home dashboard widget for primary meter summary, CSV export for readings, and HomeAssistant ingestion device breakdown on meter detail. Backend API is live; Flutter frontend only.

Does NOT include: any changes to contracts, readings entry, or device management (Phase 79 scope).

</domain>

<decisions>
## Implementation Decisions

### Cost Engine Panel (UTIL-07)
- Dedicated `UtilitiesCostEngineScreen` accessible from MeterDetailScreen via new action row
- Text-based metric display using `_DetailRow` pattern inside `HoomiCard` tiles
- Prepayment balance color-coded: positive → `colors.success` green, depleted/negative → `colors.danger` red
- Projection displayed as "~X days remaining" text + estimated end-of-period balance

### Stats Screen (UTIL-08)
- `LineChart` from fl_chart (time series — cleaner than bar for readings)
- Period selector: 4 fixed tabs — 7D / 1M / 3M / 1Y (no custom range picker)
- Anomaly-flagged readings shown in dedicated section at top of screen, highlighted in `colors.warning` amber
- Layout: chart at top (full width) → anomalies section → all readings list

### Dashboard Widget (UTIL-09)
- `HoomiCard`-based self-contained `ConsumerWidget` matching `SubscriptionTrackerWidget` / `PrintingSpoolsWidget` pattern
- Auto-selects first electricity-type meter (or first meter of any type if no electricity meter)
- Tap anywhere → navigate to that meter's detail screen
- Hide widget entirely when no meters exist (no placeholder noise on dashboard)

### CSV Export & HomeAssistant (UTIL-10, UTIL-11)
- CSV export triggered via `PopupMenuButton` in AppBar of `UtilitiesReadingHistoryScreen` (keeps FAB clean)
- Export scope: all readings for that meter (no date range picker — YAGNI)
- CSV generated client-side from readings list; shared via `Share.shareXFiles([XFile(file.path)])` static API (NOT `SharePlus.instance.share` — codebase uses static form per RESEARCH.md findings)
- HomeAssistant ingestion section rendered in `UtilitiesMeterDetailScreen` as a dedicated card section
- Hide HA section entirely when API returns null or empty data

### Claude's Discretion
- API path naming for new endpoints (cost-engine, stats, ha-ingestion)
- Exact l10n key names — follow `utilities` prefix convention
- Error/empty state copy — match Phase 78/79 utilities tone
- Stats screen provider naming and state shape

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `fl_chart: ^0.70.2` — already in pubspec, ready to use
- `share_plus: ^10.1.4` — already in pubspec, ready to use
- `HoomiCard`, `HoomiColors`, `HoomiSpacing` — all design tokens available
- `SubscriptionTrackerWidget` / `PrintingSpoolsWidget` — exact dashboard widget patterns to follow
- `_DetailRow`, `_MeterTypeChip` — private widgets in `utilities_meter_detail_screen.dart` to reuse style
- `UtilitiesApiPaths` — extend with cost-engine, stats, ha-ingestion paths
- `utilities_models.dart` — add new @freezed models here
- `utilities_repository.dart` — add fetch methods (cost engine, stats, HA data)
- `UtilitiesMeterDetailScreen` — add "Cost Engine" and "Stats" action rows + HA section
- `UtilitiesReadingHistoryScreen` — add AppBar `PopupMenuButton` for CSV export
- `ErrorView`, `LoadingView` — existing shared widgets
- `AppRoutes` — add new route constants

### Established Patterns
- `@freezed` models with `.fromJson`/`.toJson` in `utilities_models.dart`
- `_guard` pattern in `UtilitiesRepository` for all API calls
- `FutureProvider.autoDispose.family<T, String>` for per-meter data fetches
- `ConsumerWidget` screens with `.when(loading/error/data)`
- `StateNotifier` for mutable state (not needed for cost engine/stats — FutureProvider sufficient)
- `build_runner build` required after @freezed model additions
- `flutter gen-l10n` required after ARB additions
- Dashboard widgets: self-contained `ConsumerWidget`, `HoomiCard` wrapper, own `FutureProvider`/`AutoDisposeProvider`

### Integration Points
- `UtilitiesApiPaths` — add: `costEngine(meterId)`, `meterStats(meterId)`, `haIngestion(meterId)`
- `utilities_models.dart` — add: `CostEngineOut`, `MeterStatsOut`, `MeterStatsPeriod` enum, `HaIngestionOut`, `HaDeviceBreakdown`
- `utilities_repository.dart` — add: `fetchCostEngine`, `fetchMeterStats`, `fetchHaIngestion`
- `app_router.dart` — add routes: `/utilities/meters/:id/cost-engine`, `/utilities/meters/:id/stats`
- `utilities_meter_detail_screen.dart` — add action rows for cost engine + stats; add HA ingestion section
- `utilities_reading_history_screen.dart` — add AppBar `PopupMenuButton` with CSV export action
- `dashboard_screen.dart` — add `UtilitiesDashboardWidget` section (new import + section block)
- `app_en.arb` + `app_ar.arb` — new l10n keys with `utilities` prefix

</code_context>

<specifics>
## Specific Ideas

No specific UI mockups requested — open to standard approaches following established utilities patterns.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
