# Phase 43: Items List Completeness - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Items list screen gains all remaining web `/items` filter, sort, and action capabilities: custom-field filters (ITEMS-02), negate-tags toggle (ITEMS-03), per-item action popup with Save as Template and Duplicate (ITEMS-08/09), and export of selected table-view rows (ITEMS-07). ITEMS-01 (#assetId search), ITEMS-04 (photo filter), ITEMS-05 (sort), ITEMS-06 (reset), and ITEMS-10 (search tips) are already implemented.

</domain>

<decisions>
## Implementation Decisions

### Custom-Field Filter UI (ITEMS-02)
- Rows appear inside existing `ItemsFilterSheet` — consistent with other filters, no fragmentation
- Field list fetched from API on filter sheet open (e.g. `GET /api/v1/collections/{id}/custom-fields`), with loading indicator
- Value input is a plain text field for all field types — simpler, can upgrade to dropdown later
- Unlimited rows with "Add filter" button — matches web behavior

### Negate Tags (ITEMS-03)
- `SwitchListTile(title: "Exclude selected tags")` appears directly below the tags `TaxonomyPickerField` in `ItemsFilterSheet`
- Model: add `negateTags: bool` to `ItemsQuery` (freezed) — negates the whole `tagIds` selection
- `ActiveFilterChips`: when `negateTags` is true, display tag chips with "NOT: " prefix
- API param: send `tagIds` as `negateTagIds` query param when `negateTags` is true

### Per-Item Actions Popup (ITEMS-08, ITEMS-09)
- `PopupMenuButton` (three-dot `Icons.more_vert`) on each `ItemCard` — discoverable, standard mobile pattern
- Actions: "Save as Template" + "Duplicate" only (phase scope; delete stays on item detail)
- Duplicate: opens `DuplicateItemDialog` (built in Phase 42) — consistent with item detail behavior
- Save as Template: calls repository immediately → shows "Template saved" `SnackBar` on success

### Export Selected Rows (ITEMS-07)
- "Export" action added to `BulkActionSheet` alongside existing bulk actions (setLocation, addTags, etc.)
- Format: always CSV — consistent with existing `exportItems()` and import (CSV-only)
- API: pass `itemIds` as comma-separated query param to existing `GET /api/v1/items/export`
- Post-export: share sheet via `share_plus` — consistent with `_onExportCsv` in `ItemsListScreen`

### Claude's Discretion
- `BulkEditAction` enum: add `export` variant, or handle export separately outside the enum if it doesn't fit the `applyBulkEdit(action, value)` pattern (export has no "value" string)
- Custom fields API endpoint path — use whatever the backend exposes; if unknown, check existing API call patterns in repositories

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `ItemsFilterSheet` — existing bottom sheet for location/tag/photo/archived/pageSize filters; extend with custom-field rows and negate-tags toggle
- `ActiveFilterChips` — existing chip row; extend to show "NOT: " prefix on tag chips when `negateTags` is true
- `BulkActionSheet` — existing bottom sheet for set-location/add-tags/remove-tags/set-field bulk actions; add export action
- `BulkSelectionBar` — existing toolbar showing selection count; no change needed
- `DuplicateItemDialog` — built in Phase 42 at `lib/features/items/ui/widgets/duplicate_item_dialog.dart`; reuse directly
- `TaxonomyPickerField` — reuse for custom-field row layout reference
- `share_plus` — already imported in `items_list_screen.dart` for `_onExportCsv`

### Established Patterns
- `ItemsQuery` uses freezed with `@Default` — add `negateTags`, `customFieldFilters` fields there
- `ItemsController.applyFilters()` — extend with `negateTags` and `customFieldFilters` params
- `ItemsController.clearFilters()` — extend to reset new fields
- `ItemsRepository.exportItems()` — extend to accept optional `List<String>? itemIds` and append as `itemIds` query param
- Controllers are `StateNotifier`-based with `ConsumerStatefulWidget` screens
- Snackbar feedback pattern: `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(...)))`
- Bottom sheets: `showModalBottomSheet` with `isScrollControlled: true`

### Integration Points
- `ItemsQuery` freezed model → add fields → regenerate with `build_runner`
- `ItemCard`: add `PopupMenuButton` — needs `onSaveAsTemplate` and `onDuplicate` callbacks; callers in `ItemsResultsGrid` and `ItemsTableView` wire them
- `ItemsFilterSheet.onApply` callback signature — extend to include `negateTags` and `customFieldFilters`
- `ItemsRepository`: may need `saveAsTemplate(String itemId)` → `POST /api/v1/items/{id}/templates` (check existing repo for similar calls)

</code_context>

<specifics>
## Specific Ideas

No specific requirements — open to standard approaches. Phase 42's `DuplicateItemDialog` is the reference for the duplicate flow from the list.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
