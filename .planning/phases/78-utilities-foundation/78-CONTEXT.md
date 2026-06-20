# Phase 78: Utilities Foundation - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 78 delivers the Utilities module data layer and meters CRUD UI. Users can view a list of their meters grouped by type, create new meters (name, type, unit, icon, notes), edit meters, and delete with confirmation. Full English and Arabic localization. Backend API already live — Flutter frontend only. Does NOT include contracts, readings, cost engine, or dashboard widget (Phases 79–80).

</domain>

<decisions>
## Implementation Decisions

### Navigation & Shell Integration
- Add `utilities` as a new shell tab after Printing in `StatefulShellRoute.indexedStack`
- Tab icon: `Icons.electrical_services` (matches utilities/electricity domain)
- Route root: `/utilities` with nested sub-routes matching pantry/printing pattern
- AppRoutes class gets `utilities` constant and helper methods

### Meter List Layout
- Meters grouped by type (electricity, gas, water, heating, other) — matches UTIL-01 success criteria
- Each meter card shows: name, type icon, unit of measure, optional notes preview
- FAB (FloatingActionButton) triggers create-meter bottom sheet or navigates to form screen
- Empty state: illustration + "Add your first meter" CTA

### Meter Form Design
- Meter types as enum: electricity, gas, water, heating, other
- Icon auto-suggested from type (electricity→bolt, gas→local_fire_department, water→water_drop, heating→thermostat, other→devices_other); user can override from predefined icon grid
- Inline validation on field blur (name required, unit required, type required)
- Delete via confirmation bottom sheet (not inline swipe) — matches app-wide pattern

### Data Layer
- API-only (no Drift/local cache) — v7.0 is frontend-only, backend already live
- `AsyncNotifierProvider` pattern for list state; `StateNotifierProvider` for form controller
- Standard `AsyncValue` for loading/error/data states in UI
- Repository interface + implementation with Dio (mirrors printing/items pattern)

### Claude's Discretion
- Meter type icons exact mapping; utility sub-screen scaffold names; exact API endpoint paths (infer from backend naming conventions); snackbar vs dialog for success feedback

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `HoomiColors` — design tokens for all theming (colors, shadows, spacing)
- `AppRoutes` class in `app_router.dart` — add utilities constants here
- `StatefulShellRoute.indexedStack` at line ~239 in app_router.dart — add tab here
- Printing repository pattern (`printing_repository.dart`) — direct analog for utilities_repository
- Printing models pattern (`printing_models.dart`) — @freezed + JSON, direct analog
- Printing controllers (`printing_filaments_controller.dart`, `printing_spools_controller.dart`) — controller pattern

### Established Patterns
- `@freezed` models with `.fromJson`/`.toJson` in `lib/features/{name}/models/{name}_models.dart`
- `@riverpod` StateNotifier controllers in `lib/features/{name}/data/{name}_controller.dart`
- Repository: abstract class + implementation using `ref.watch(dioProvider)`
- ConsumerWidget screens with `ref.watch(provider).when(...)` for AsyncValue handling
- `build_runner build` required after all @freezed/@riverpod changes

### Integration Points
- `lib/core/routing/app_router.dart` — add utilities tab + routes
- `lib/core/routing/app_router.dart` AppRoutes class — add route constants
- Shell branch nav widget (wherever bottom nav tabs are defined) — add Utilities entry
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` — add all utilities string keys

</code_context>

<specifics>
## Specific Ideas

- Meters grouped by type with sticky section headers (electricity, gas, water, heating, other)
- Type enum maps to both display label (localized) and Material icon
- Navigation follows same pattern as Printing: dashboard screen as entry, sub-screens pushed on top

</specifics>

<deferred>
## Deferred Ideas

- Contracts management (Phase 79)
- Readings entry and history (Phase 79)
- Device management per meter (Phase 79)
- Cost engine, stats, dashboard widget (Phase 80)
- HomeAssistant ingestion display (Phase 80)

</deferred>
