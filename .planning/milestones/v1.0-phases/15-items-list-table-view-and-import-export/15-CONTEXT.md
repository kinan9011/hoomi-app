# Phase 15: Items List — Table View and Import/Export - Context

**Gathered:** 2026-05-15
**Status:** Ready for planning

<domain>
## Phase Boundary

Add table view mode and CSV import/export to the existing items list screen. The screen already has card grid, filter/sort, bulk-select, and pagination. This phase adds: (1) a DataTable view as an alternative to the card grid, with a persistent toggle, (2) CSV import via file picker and CSV export via share sheet, (3) search tips modal and asset ID (`#`) shortcut routing.

</domain>

<decisions>
## Implementation Decisions

### Table View Design
- Columns: name, category, location, value, condition — five core inventory fields
- Row tap navigates to item detail — same behavior as card tap
- Column header tap toggles ascending/descending sort, reusing existing `applySort` controller method
- Compact row density (standard DataTable default — more items visible per screen)

### View Mode Toggle
- Toggle placed in `_ItemsHeader` row as two `IconButton`s (grid icon / table icon) with selected-state highlight — does not crowd the search bar
- Persistence via `SharedPreferences` key `items_view_mode` — survives app restarts
- Table view available on all screen sizes (phone, tablet, desktop) — user's choice
- Two `IconButton`s with visual highlight for active mode (simpler than `SegmentedButton`)

### Import/Export UX
- Entry point: overflow menu (`...`) in AppBar — avoids cluttering main toolbar
- Import flow: file picker → loading dialog → dismiss on completion → success/error snackbar
- Export flow: GET /items/export → immediate share sheet via `share_plus` (consistent with attachment download pattern)
- Error handling: snackbar for both malformed CSV import errors and export network errors

### Search Tips and Asset ID
- Search tips trigger: info icon `(i)` as trailing icon in `ItemsSearchField`
- Tips display: modal bottom sheet — consistent with filter/sort sheets on this screen
- Asset ID: auto-detect `#` prefix on search submit, bypass list search and navigate directly to item detail via asset lookup
- Asset ID not found: snackbar "No item found with asset ID #X" — user stays on items list

### Claude's Discretion
- Exact column widths and flex ratios in DataTable
- Specific search tips content / wording
- Asset ID API endpoint path (use existing items repository pattern)
- Localization string names and values (follow existing ARB key conventions)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `ItemsResultsGrid` — existing card grid widget to keep alongside new table widget
- `ItemsSearchField` — has `controller`, `onChanged`, `onFilterTap`, `onSortSelected`, `selectedSort` params; add `onInfoTap` for tips
- `_ItemsHeader` — private widget in `items_list_screen.dart`; add view-mode toggle icon buttons here
- `items_controller.dart` / `ItemsState` — add `viewMode` field (enum: grid/table); add `setViewMode` action
- `items_repository.dart` — add `importItems(File)` and `exportItems()` methods using existing `_guard` pattern
- `file_picker: ^8.0.3` — already in pubspec for CSV file picking
- `share_plus: ^10.1.4` — already in pubspec for share sheet
- `shared_preferences: ^2.3.5` — already in pubspec for view mode persistence

### Established Patterns
- `_guard<T>()` pattern in `items_repository.dart` for all API calls — use for import/export
- `showModalBottomSheet` with `RoundedRectangleBorder` and `isScrollControlled: true` — used for filter/sort sheets, reuse for tips sheet
- `ScaffoldMessenger.of(context).showSnackBar()` — used throughout for transient feedback
- `SharedPreferences` already used in settings features — same read/write pattern
- `AppRoutes.itemDetail(itemId)` — existing route for navigation from row tap

### Integration Points
- `ItemsSearchField` widget: add optional `onInfoTap` callback parameter
- `_ItemsHeader` in `items_list_screen.dart`: add `viewMode` + `onViewModeChanged` params, render toggle icons
- `ItemsControllerProvider` / `ItemsState`: add `ItemsViewMode` enum and `viewMode` field; add `setViewMode(ItemsViewMode)` method; load persisted value on init
- `items_repository.dart`: add `importItems` (POST /items/import multipart) and `exportItems` (GET /items/export returning bytes)
- New widget: `ItemsTableView` — `DataTable` with sortable column headers, compact rows, row tap callback
- New widget: `ItemsSearchTipsSheet` — modal bottom sheet with syntax help and asset ID tip
- `items_list_screen.dart`: wire `viewMode` to show either `ItemsResultsGrid` or `ItemsTableView`; add AppBar with overflow menu for import/export actions

</code_context>

<specifics>
## Specific Ideas

No specific UI references provided — follow existing Hoomi Material 3 design system conventions.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
