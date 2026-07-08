# Location Detail Screen — Search, Filter, Sort, View Mode, Bulk Actions, Label

**Status:** approved 2026-07-09
**Scope:** `lib/features/locations/ui/location_detail_screen.dart` and surrounding controller / widgets.

## Goal

Make `LocationDetailScreen` a first-class list page: searchable, filterable, sortable, with grid/list view modes, multi-select bulk actions (move / edit / tags / maintenance / duplicate / delete / export), and a printable location QR label.

## Non-Goals

- No new backend endpoints (no `/labelmaker/location/{id}`, no bulk-delete, no bulk-duplicate, no bulk-maintenance).
- No bulk operations on **sub-locations** — items only.
- No saved filters, no drag-reorder, no tag autocomplete in maintenance sheet.

## Files

**New**
- `lib/features/locations/ui/widgets/location_label_dialog.dart`
- `lib/features/locations/ui/widgets/location_bulk_action_sheet.dart`
- `lib/features/locations/ui/widgets/location_bulk_progress_dialog.dart`
- `lib/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart`
- `lib/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart`
- `lib/features/locations/ui/widgets/location_items_header.dart`

**Modified**
- `lib/features/locations/data/location_detail_controller.dart`
- `lib/features/locations/ui/location_detail_screen.dart`
- `lib/l10n/app_en.arb`, `app_ar.arb`, regenerated `app_localizations*.dart`

No new dependencies — `qr_flutter`, `printing`, `pdf`, `share_plus` already in pubspec.

## State

`LocationDetailState` (extended):
```
items: List<ItemSummary>
total: int
page: int
isLoadingMore: bool
query: ItemsQuery                  // locationIds locked to [locationId]
viewMode: ItemsViewMode            // grid (default) | table; persisted
selectedItemIds: Set<String>       // empty when not in selection mode
bulkProgress: BulkProgress?        // {done, total, currentLabel, isCancelling}
bulkEditStatus / lastBulkEditResult / bulkEditError  // mirror items
error / appendError / isRefreshing
```

`BulkProgress { done, total, currentLabel, isCancelling }`

`state.isSelectionMode = selectedItemIds.isNotEmpty`.

`LocationDetailController` (new methods):
- `updateSearch(String)` — debounce 250 ms via `Timer`, cancels in-flight, `_loadPage(query.copyWith(search: s, page: 1))`.
- `applyFilters({tagIds, includeArchived, photoFilter, pageSize, negateTags, customFieldFilters})` — ignores `locationIds` (locked), resets page.
- `applySort(ItemsSort)` — `_loadPage(query.copyWith(sort: s, page: 1))`.
- `setViewMode(ItemsViewMode)` — persist to `Env.keyItemsViewMode` (shared with items screen).
- `enterSelection(String id)`, `toggleSelection(String id)`, `clearSelection()`.
- `bulkDelete()` — confirm → progress → loop `itemsRepo.deleteItem` → `_loadPage(query)` + refetch `getLocation` → clear selection.
- `bulkDuplicate({count, namePattern})` — loop `itemsRepo.duplicateItem`, progress.
- `bulkCreateMaintenance(MaintenanceEntryCreate body)` — loop `itemsRepo.createMaintenanceEntry`, progress.
- `_loadPage(ItemsQuery)` — internal, replaces `load`. Uses `_requestId` for stale-response discard. Client-side sort for `name|valueHigh|valueLow` via extracted helper from items controller.

## UI layout

```
AppBar
  leading: back
  title: location name (with QR icon → LocationLabelDialog)
  actions:
    [QR icon] [popup menu: edit / delete / print label / download label]

AppBar.bottom (PreferredSize 56):
  ItemsSearchField (max-width 800, centered)

Body (CustomScrollView, slivers):
  1. Header sliver — AnimatedSwitcher:
       default → LocationItemsHeader (counter + view-mode toggle if !compact)
       selection → BulkSelectionBar
  2. ActiveFilterChips
  3. Inline error if any
  4. Main content (AnimatedSwitcher):
       - empty (filtered)  → EmptyStateView noResults
       - empty (no filter) → EmptyStateView no items
       - table view (>= medium + viewMode==table) → ItemsTableView
       - else → ItemsResultsGrid (auto-list on compact)
  5. ItemsPaginationFooter

FAB ("Create item here"): AnimatedScale(scale: 0 in selection mode)
```

`LocationItemsHeader` mirrors `_ItemsHeader` in items screen; view toggle icons only render when `breakpoint != compact`.

`ItemsResultsGrid` and `ItemsTableView` accept `selectedItemIds` + `isSelectionMode` already — reuse unchanged.

## Bulk action sheet

`LocationBulkActionSheet` (dropdown + body + submit + export):

| Action            | Path                                              | UI                              |
|-------------------|---------------------------------------------------|---------------------------------|
| Move to location  | server `BulkEditAction.setLocation`               | `LocationSingleSelectPicker`    |
| Add tags          | server `BulkEditAction.addTags`                   | `TagMultiSelectPicker`          |
| Remove tags       | server `BulkEditAction.removeTags`                | `TagMultiSelectPicker`          |
| Set field         | server `BulkEditAction.setField`                  | quantity input                  |
| Create maintenance| client loop `createMaintenanceEntry`              | opens `LocationBulkMaintenanceSheet` |
| Duplicate         | client loop `duplicateItem`                       | opens `LocationBulkDuplicateSheet`   |
| Delete            | client loop `deleteItem`                          | inline confirm dialog           |
| Export CSV        | server `exportItems(itemIds: ids)`                | share sheet                     |

For server-bulk: existing `applyBulkEdit` semantics; sheet closes on success; refresh list.

For client-loop: sheet closes, `LocationBulkProgressDialog` opens with `LinearProgressIndicator(value: done/total)`, current item name, **Cancel** button. Cancel sets `isCancelling = true`; loop checks flag between iterations; in-flight requests still complete. On finish: toast with counts, close dialog, clear selection, refresh.

## Location label dialog

`LocationLabelDialog.show(context, {required location, required breadcrumb, required itemCount})`:

Renders a PDF (`pw.Document`):
- Title: location name (18pt bold)
- Subtitle: breadcrumb path (12pt muted)
- Centered `QrImageView` (240dp) encoding `hoomi://location/{id}` via `qr_flutter`, converted to PNG bytes for `pw.MemoryImage`
- Footer: item count + "Hoomi" branding (10pt muted)

Dialog actions (not PDF):
- **Download PNG** — share QR-only PNG via `share_plus.shareXFiles`.
- **Print** — `Printing.layoutPdf(name: 'location-{id}-label', onLayout: …)`.
- **Close**.

Entry points:
- QR icon in app bar (always visible).
- Popup-menu items: "Print location label", "Download location label".

## Error / edge cases

- Search debounce + `_requestId` cancellation mirror items controller.
- Bulk progress partially cancellable (stops new dispatches); in-flight finish.
- After any mutation: `_loadPage(query)` + `getLocation` refetch (refreshes `itemCount`).
- Stale-filter listener: not needed — `locationIds` is locked.
- Empty filtered results → `EmptyStateView` with `state.hasActiveQuery ? noResults : empty`.

## Localization

Add to `app_en.arb` and `app_ar.arb` (then regenerate):
- `locationSearchHint`, `locationFilterTooltip`, `locationSortTooltip`
- `locationViewToggleGrid`, `locationViewToggleTable`
- `locationLabelDialogTitle`, `locationLabelDownloadAction`, `locationLabelPrintAction`
- `locationBulkMaintenanceTitle`, `locationBulkDuplicateTitle`, `locationBulkDeleteConfirm(count)`, `locationBulkProgressLabel(done, total)`, `locationBulkCancel`, `locationBulkDone(count)`, `locationBulkPartial(done, failed)`

Reuse: `itemsSelectedCount`, `itemsClearSelection`, `itemsBulkChooseAction`, `itemsBulkExportSelected`, `labelMaker*`.

## Tests (TDD)

`location_detail_controller_test.dart`:
- search debounces + cancels prior request
- applyFilters resets page; locks `locationIds` to [locationId]
- applySort triggers `_loadPage` and client-sorts name/valueHigh/valueLow
- setViewMode persists to `Env.keyItemsViewMode`
- enterSelection / toggleSelection / clearSelection correct set ops
- bulkDelete loops + cancels on flag + refetches
- bulkDuplicate loops with namePattern
- bulkCreateMaintenance loops with same body
- selection is preserved across pagination; cleared after bulk success

`location_detail_screen_test.dart`:
- search field appears under app bar
- long-press enters selection, FAB hides, BulkSelectionBar shows
- compact breakpoint hides view-mode toggle
- bulk "Move" calls bulk-edit once (verify single request)

Manual QA: PDF label prints, QR scans back to deep link.