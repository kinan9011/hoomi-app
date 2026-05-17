# Phase 16: Maintenance — CRUD and Global Screen - Context

**Gathered:** 2026-05-15
**Status:** Ready for planning

<domain>
## Phase Boundary

Add a global maintenance screen to the app navigation reachable from the module drawer. The screen shows all maintenance entries (scheduled and completed) across all items, with tab-based status filtering. From the global screen users can mark entries complete, delete entries, and navigate to the parent item detail. Full CRUD (create/edit) for individual entries remains on the item detail maintenance tab.

</domain>

<decisions>
## Implementation Decisions

### Global Screen Layout
- Card list: `Card` widget per entry (matching items list density)
- Entry fields displayed: name, scheduled date, cost, parent item name as tappable chip
- Filter UI: `TabBar` with Scheduled / Completed tabs (matches ROADMAP spec)
- Empty state: icon + "No maintenance entries" message per tab

### Navigation Placement
- Add to `pinnedModuleDestinations` (alongside Inventory, Locations)
- Icon: `Icons.build_outlined`
- Route: `/maintenance` as a `GoRoute` inside branch 0 of `StatefulShellRoute` in `app_router.dart` (alongside `/pantry`, `/chores`, etc. — NOT a new StatefulShellBranch, which would break AdaptiveShell index alignment since all 5 branches map 1:1 to primaryDestinations)
- l10n key: `maintenanceModule`

### Global CRUD Scope
- Global screen supports: read + mark-complete + delete (no create from global — create belongs on item detail)
- Reuse existing `MaintenanceFormSheet` widget for inline edit (handles update flow)
- Tap entry row → navigate to parent item detail (`AppRoutes.itemDetail(item.id)`)
- New global `MaintenanceController` (separate from item-scoped `MaintenanceTabController`)

### API and Data Layer
- New `MaintenanceRepository` (separate from `ItemsRepository`) using same `_guard` pattern
- Endpoints:
  - `GET /api/v1/maintenance?status=scheduled|completed` → paginated list
  - `DELETE /api/v1/maintenance/{id}` (already exists in ItemsRepository, replicate)
  - `PATCH /api/v1/maintenance/{id}` for mark-complete
- Pagination: page-based (`PaginatedResponse<MaintenanceEntrySummary>`), same as items list
- Status filter passed as query param; controller holds `activeTab` state (scheduled/completed)

### Claude's Discretion
- Exact card layout and spacing within each entry card
- Maintenance entry detail: whether edit is accessible from global screen (edit icon on card) or only via item detail navigation
- Specific l10n key names and string values (follow existing ARB conventions)
- Whether `MaintenanceEntrySummary` needs a `itemName` field addition or if item name is fetched separately

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `MaintenanceTabController` — item-scoped CRUD controller; new global controller should follow same pattern
- `MaintenanceEntrySummary`, `MaintenanceEntryCreate`, `MaintenanceEntryUpdate` — models in `item_models.dart`; may need `itemId`/`itemName` fields verified
- `maintenance_form_sheet.dart` — modal form sheet for create/edit; reusable from global screen for edit
- `navigation_destinations.dart` — `pinnedModuleDestinations` list to extend
- `app_router.dart` — `StatefulShellRoute.indexedStack` branches to add new branch

### Established Patterns
- `_guard<T>()` pattern in `ItemsRepository` for all API calls — replicate in `MaintenanceRepository`
- `StateNotifierProvider.family` pattern (item-scoped) → `StateNotifierProvider` (global, no family needed)
- `PaginatedResponse<T>` for paginated list responses — `items_repository.dart` fetchItems
- `TabBar` + `TabBarView` pattern — used in item detail tabs (`item_detail_screen.dart`)
- `ScaffoldMessenger.showSnackBar` for transient feedback (delete confirmation, error)

### Integration Points
- `navigation_destinations.dart`: add `maintenance` to `pinnedModuleDestinations`
- `app_router.dart`: add `StatefulShellBranch` with `/maintenance` route
- `app_router.dart` `AppRoutes`: add `static const maintenance = '/maintenance'`
- New feature directory: `lib/features/maintenance/`
  - `data/maintenance_repository.dart`
  - `data/maintenance_controller.dart`
  - `models/` — may reuse item_models.dart or add `itemName` to summary
  - `ui/maintenance_screen.dart`
  - `ui/widgets/maintenance_entry_card.dart`

</code_context>

<specifics>
## Specific Ideas

No specific UI references provided — follow existing Hoomi Material 3 design system conventions.

</specifics>

<deferred>
## Deferred Ideas

- Create new maintenance entry from global screen (FAB with item picker) — out of scope for this phase; create belongs on item detail.

</deferred>
