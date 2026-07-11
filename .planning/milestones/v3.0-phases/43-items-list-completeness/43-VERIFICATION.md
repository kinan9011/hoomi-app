---
phase: 43-items-list-completeness
verified: 2026-05-20T12:00:00Z
status: human_needed
score: 9/10
overrides_applied: 0
human_verification:
  - test: "Tap info icon in search bar — search tips sheet opens"
    expected: "Bottom sheet with 'Search Tips' title, #assetId tip, keyword tip, filter tip"
    why_human: "UI sheet presentation cannot be verified by grep"
  - test: "Type #ABC123 in search bar — observe snackbar or navigation"
    expected: "Either navigates to item detail or shows 'No item found for asset ID' snackbar"
    why_human: "Requires running app + a real asset ID"
  - test: "Open filter sheet — observe negate-tags toggle and custom-field rows"
    expected: "SwitchListTile labeled 'Exclude selected tags' appears below tags picker; 'Add field filter' button present; custom-field dropdown loads field names"
    why_human: "UI rendering and API fetch cannot be verified statically"
  - test: "Add a custom-field filter row, select a field, enter a value, tap Apply"
    expected: "ActiveFilterChips shows a chip labeled 'fieldName=value'; items list re-queries"
    why_human: "End-to-end flow requires running app"
  - test: "Select tags, enable 'Exclude selected tags', tap Apply"
    expected: "Tag chips in ActiveFilterChips show 'NOT: tagName' prefix; items excluded from results"
    why_human: "Requires running app with live data"
  - test: "Long-press an item to enter selection mode, tap three-dot menu on ItemCard"
    expected: "PopupMenuButton hidden when isSelectionMode == true"
    why_human: "UI visibility conditional cannot be observed statically"
  - test: "Tap more_vert on ItemCard (non-selection mode) — tap 'Save as Template'"
    expected: "SnackBar shows 'Template saved.' on success, or error message on failure"
    why_human: "Requires running app + API call"
  - test: "Tap more_vert on ItemCard — tap 'Duplicate Item'"
    expected: "DuplicateItemDialog opens with options checkboxes; on confirm, list refreshes and SnackBar shows"
    why_human: "Requires running app"
  - test: "Enter selection mode (long-press), tap 'Choose action', observe Export button in BulkActionSheet"
    expected: "OutlinedButton labeled 'Export selected' visible below Apply button; tapping triggers share sheet with CSV file"
    why_human: "Sheet rendering + file I/O + share sheet require device/emulator"
---

# Phase 43: Items List Completeness — Verification Report

**Phase Goal:** The items list matches all web /items filter, sort, and action capabilities — #assetId search syntax, custom-field filters, negate tags, photo presence filters, sort options, reset, per-item export and save-as-template, and query syntax tips.
**Verified:** 2026-05-20T12:00:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

All truths derived from ROADMAP.md Success Criteria and plan must_haves.

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | SC1: Typing `#ABC123` parses as asset-ID lookup and navigates or shows feedback | VERIFIED | `_onSearchSubmitted` checks `value.startsWith('#')`, calls `controller.lookupByAssetId`, navigates or shows `itemsAssetIdNotFound` snackbar — `items_list_screen.dart:410-426` |
| 2 | SC2a: Filter panel supports custom-field filter rows (select field + value + add/remove) | VERIFIED | `ItemsFilterSheet` has `_customFieldFilters` list, `_buildCustomFieldRow` with `DropdownButtonFormField` + `TextField` + remove `IconButton`; "Add field filter" `TextButton.icon` — `items_filter_sheet.dart:147-156` |
| 3 | SC2b: Negate-tags toggle excludes items with selected tags | VERIFIED | `SwitchListTile` labeled `l10n.itemsExcludeSelectedTags` at `items_filter_sheet.dart:140-145`; `negateTags: true` passed via `onApply`; `ActiveFilterChips` shows `'NOT: tagName'` prefix at `active_filter_chips.dart:47-53`; `toQueryParameters()` emits `negateTags: true` alongside `tags` when both non-empty |
| 4 | SC3a: Filter includes "only with photo" / "only without photo" | VERIFIED | `SegmentedButton<PhotoFilter>` with `withPhoto`/`withoutPhoto` segments in `ItemsFilterSheet`; `toQueryParameters()` emits `onlyWithPhoto`/`onlyWithoutPhoto` |
| 5 | SC3b: Sort selector (name, created date, updated date) | VERIFIED | `ItemsSearchField` has `onSortSelected` wired to `controller.applySort`; `ItemsSort` enum has `newest`, `updated`, `name`, `valueHigh`, `valueLow`; `ItemsTableView` also has `onSort` — `items_list_screen.dart:162,251` |
| 6 | SC4: Single reset action clears all filter and sort state | VERIFIED | `ActiveFilterChips.onClearAll` wired to `controller.clearFilters()` which resets search, locationIds, tagIds, includeArchived, photoFilter, sort, page, pageSize, negateTags, customFieldFilters — `items_controller.dart:235-250` |
| 7 | SC5a: Per-item popup has Save as Template + Duplicate (with options) | VERIFIED | `ItemCard` `PopupMenuButton<_ItemCardAction>` with `saveAsTemplate` and `duplicate` actions, hidden when `isSelectionMode` — `item_card.dart:190-218`; `DuplicateItemDialog` has full options (copyMaintenance, copyAttachments, etc.) |
| 8 | SC5b: Export selected rows (CSV) | VERIFIED | `BulkActionSheet` has `OutlinedButton.icon` labeled `l10n.itemsBulkExportSelected`; wired via `onExport: () => _onExportSelected(context)` in list screen; `_onExportSelected` calls `controller.exportSelected()` and triggers `Share.shareXFiles` with CSV — `items_list_screen.dart:476-497` |
| 9 | SC5c: Tips popover explains query syntax | VERIFIED | `ItemsSearchField.onInfoTap` present; `_showSearchTipsSheet` opens `ItemsSearchTipsSheet` with `itemsSearchTipsAssetId`, `itemsSearchTipsKeyword`, `itemsSearchTipsFilter` tips — `items_list_screen.dart:164,396-407` |
| 10 | SC5d: Export JSON option | FAILED | Only CSV export implemented. `_ItemCardAction` enum has only `saveAsTemplate` + `duplicate`, no export per row. BulkActionSheet export is CSV only. ROADMAP SC5 says "Export CSV and Export JSON". CONTEXT.md decision: "Format: always CSV — consistent with existing exportItems()". ITEMS-07 text says "CSV or JSON" (OR) — ITEMS-07 is satisfied by CSV. SC5 "and Export JSON" is not satisfied. |

**Score:** 9/10 truths verified

### Deferred Items

None.

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/items/models/item_models.dart` | ItemsQuery with negateTags + customFieldFilters | VERIFIED | `negateTags` at line 244, `customFieldFilters` at line 245; `toQueryParameters()` gates `negateTags` on `tagIds.isNotEmpty` |
| `lib/features/items/models/item_models.freezed.dart` | Regenerated freezed code | VERIFIED | Commits 94396bb confirm regeneration ran cleanly (801 outputs) |
| `lib/features/items/ui/widgets/duplicate_item_dialog.dart` | DuplicateItemDialog with optional onSuccess | VERIFIED | `this.onSuccess` at line 15; `_onConfirm` calls `onSuccess!()` when non-null |
| `lib/features/items/data/items_repository.dart` | fetchCustomFieldNames, exportItems with itemIds | VERIFIED | `fetchCustomFieldNames()` at line 220 calls `GET /api/v1/items/fields`; `exportItems({List<String>? itemIds})` at line 207 |
| `lib/features/items/data/items_controller.dart` | applyFilters extended, saveAsTemplate, exportSelected | VERIFIED | `applyFilters` at line 208 with `negateTags`+`customFieldFilters`; `saveAsTemplate` at line 408; `exportSelected` at line 403 |
| `lib/features/items/ui/widgets/items_filter_sheet.dart` | negate toggle + custom field rows | VERIFIED | `SwitchListTile` at line 140; `_buildCustomFieldRow` at line 237; `_loadFieldNames` at line 78; `onApply` includes `negateTags`+`customFieldFilters` |
| `lib/features/items/ui/widgets/active_filter_chips.dart` | NOT prefix + custom field chips | VERIFIED | `'NOT: ${tagNames[tagId]}'` at line 49; custom field chips loop at line 55-61 |
| `lib/l10n/app_en.arb` | 5 new l10n keys | VERIFIED | All 5 keys at lines 250-254: `itemsExcludeSelectedTags`, `itemsCustomFieldName`, `itemsCustomFieldValue`, `itemsAddCustomFieldFilter`, `itemsBulkExportSelected` |
| `lib/features/items/ui/widgets/item_card.dart` | PopupMenuButton with 2 actions | VERIFIED | `_ItemCardAction` enum; `PopupMenuButton<_ItemCardAction>` at line 192; guarded by `!isSelectionMode` |
| `lib/features/items/ui/widgets/bulk_action_sheet.dart` | Export selected button | VERIFIED | `onExport` param at line 16; `OutlinedButton.icon` with `itemsBulkExportSelected` at line 182-191 |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `ItemsFilterSheet.onApply` | `ItemsController.applyFilters()` | `_showFilterSheet` in items_list_screen.dart | WIRED | `_showFilterSheet` closure at line 356-375 passes `negateTags` and `customFieldFilters` |
| `ItemsController.exportSelected()` | `ItemsRepository.exportItems(itemIds: [...])` | `state.selectedItemIds` | WIRED | `items_controller.dart:403-406` |
| `ItemsController.saveAsTemplate()` | `ItemsRepository.saveAsTemplate()` | direct delegation | WIRED | `items_controller.dart:408-415` |
| `ItemCard.onSaveAsTemplate` | `ItemsController.saveAsTemplate()` | `ItemsResultsGrid._buildCard` | WIRED | `items_results_grid.dart:71-84` |
| `BulkActionSheet Export button` | `_onExportSelected()` | `onExport` callback in items_list_screen.dart | WIRED | `items_list_screen.dart:390-393` |
| `ActiveFilterChips.onRemoveCustomFieldFilter` | `ItemsController.applyFilters(customFieldFilters:)` | items_list_screen.dart | WIRED | `items_list_screen.dart:215-221` |
| `ItemsQuery.toQueryParameters()` | `GET /api/v1/items` | `ItemsRepository.fetchItems()` | WIRED | query params include `negateTags`, `fields` when applicable |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|--------------------|--------|
| `ItemsFilterSheet` | `_availableFieldNames` | `repository.fetchCustomFieldNames()` → `GET /api/v1/items/fields` | Yes (network, with empty fallback on error) | FLOWING |
| `ActiveFilterChips` | `query.customFieldFilters` | `ItemsState.query` from `ItemsController._applyQuery()` | Yes — flows from filter apply through state | FLOWING |
| `ItemsResultsGrid` | `items` | `state.items` from `repository.fetchItems(query)` | Yes — real DB query result | FLOWING |

### Behavioral Spot-Checks

Step 7b: SKIPPED — Flutter app requires device/emulator to run; no runnable headless entry points.

### Probe Execution

Step 7c: No probe scripts found in `scripts/*/tests/probe-*.sh`. SKIPPED.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|-------------|-------------|--------|----------|
| ITEMS-01 | pre-existing | #assetId search syntax with feedback | SATISFIED | `_onSearchSubmitted` in items_list_screen.dart; pre-existing per CONTEXT.md |
| ITEMS-02 | 43-01, 43-02, 43-03 | Custom-field filters | SATISFIED | `ItemsFilterSheet` custom-field rows; `ItemsQuery.customFieldFilters`; controller wired end-to-end |
| ITEMS-03 | 43-01, 43-02, 43-03 | Negate tags filter | SATISFIED | `negateTags` field in model; `SwitchListTile` in filter sheet; `NOT:` prefix in chips |
| ITEMS-04 | pre-existing | Photo presence filters | SATISFIED | `PhotoFilter` enum; `SegmentedButton` in filter sheet; pre-existing per CONTEXT.md |
| ITEMS-05 | pre-existing | Sort options (name, created, updated) | SATISFIED | `ItemsSort` enum with 5 values; `applySort` in controller; pre-existing per CONTEXT.md |
| ITEMS-06 | pre-existing | Reset all filter/sort state | SATISFIED | `clearFilters()` resets all fields including new negateTags + customFieldFilters; pre-existing core, extended in plan 01 |
| ITEMS-07 | 43-02, 43-04 | Export selected rows as CSV or JSON | SATISFIED | `exportSelected()` → `exportItems(itemIds:)` → share CSV; requirement says "CSV or JSON" — CSV satisfied |
| ITEMS-08 | 43-02, 43-04 | Save item as template from list | SATISFIED | `ItemCard` popup → `onSaveAsTemplate` → `controller.saveAsTemplate()` → SnackBar |
| ITEMS-09 | 43-01, 43-04 | Duplicate item from list | SATISFIED | `ItemCard` popup → `onDuplicate` → `DuplicateItemDialog(onSuccess:)` → refresh list |
| ITEMS-10 | pre-existing | Query syntax tips | SATISFIED | `ItemsSearchTipsSheet` with asset-ID, keyword, filter tips; `onInfoTap` wired in search field; pre-existing per CONTEXT.md |

### Anti-Patterns Found

| File | Pattern | Severity | Impact |
|------|---------|----------|--------|
| None found | — | — | — |

No TBD/FIXME/XXX markers in modified files. No stub returns. No empty handlers.

### Human Verification Required

All automated checks passed. The following 9 items require device/emulator testing:

**1. #assetId search flow**
Test: Type `#ABC123` in search bar, press enter
Expected: Either navigation to item detail or snackbar "No item found for asset ID ABC123"
Why human: Requires running app + network + real or fake asset ID

**2. Search tips sheet**
Test: Tap the info icon (question mark) in the search bar
Expected: Bottom sheet opens with "Search Tips" title, 3 tip rows including one about `#` syntax
Why human: Sheet presentation requires rendering

**3. Custom-field filter UI**
Test: Tap filter icon → observe custom-field section → tap "Add field filter" → select field from dropdown → enter value → tap Apply
Expected: Loading spinner while fetching field names; dropdown populates; chip appears in ActiveFilterChips; results re-filtered
Why human: Requires running app + API call for field names

**4. Negate tags flow**
Test: Select tags in filter sheet → toggle "Exclude selected tags" ON → Apply
Expected: Tag chips show "NOT: tagName" prefix; items excluded from results
Why human: Requires running app with real tag data

**5. ItemCard PopupMenuButton hidden in selection mode**
Test: Long-press item to enter selection mode → observe ItemCard trailing area
Expected: No more_vert icon visible
Why human: UI rendering conditional

**6. Save as Template from ItemCard**
Test: Tap more_vert → "Save as Template"
Expected: SnackBar "Template saved." within 2s
Why human: Requires API call + network

**7. Duplicate from ItemCard**
Test: Tap more_vert → "Duplicate Item" → confirm with options
Expected: DuplicateItemDialog shows with checkboxes; on confirm, list refreshes; SnackBar "Duplicate"
Why human: Requires API call + dialog interaction

**8. Export selected via BulkActionSheet**
Test: Long-press item → "Choose action" → observe Export button → tap Export selected
Expected: Share sheet opens with a CSV file named `hoomi-selected-export.csv`
Why human: File I/O + OS share sheet cannot be verified statically

**9. Photo filter and sort**
Test: Open filter sheet → change photo filter to "Only with photo" → Apply; and sort items by Name
Expected: List updates to show only items with photos; sort order changes to alphabetical
Why human: Requires running app with data

### Gaps Summary

**SC5 Export JSON gap:** ROADMAP SC5 states "Export CSV and Export JSON for the selected row". The implementation provides CSV-only export via BulkActionSheet (not per-item popup). CONTEXT.md explicitly decided CSV-only ("Format: always CSV — consistent with existing exportItems()"). ITEMS-07 requirement says "CSV or JSON" (or = either), which is satisfied by CSV. The JSON format gap is a SC5 deviation but not an ITEMS-07 violation.

This looks intentional. To accept this deviation, add to VERIFICATION.md frontmatter:

```yaml
overrides:
  - must_have: "SC5 Export JSON option in per-item or bulk action"
    reason: "Planning decision (CONTEXT.md): CSV-only export consistent with existing import/export pattern; ITEMS-07 requirement uses 'or' not 'and'"
    accepted_by: "{your name}"
    accepted_at: "{ISO timestamp}"
```

If accepted, score becomes 10/10 and status can be re-evaluated after human verification completes.

---

_Verified: 2026-05-20T12:00:00Z_
_Verifier: Claude (gsd-verifier)_
