---
phase: 15-items-list-table-view-and-import-export
verified: 2026-05-15T00:00:00Z
status: human_needed
score: 6/6 must-haves verified
overrides_applied: 0
human_verification:
  - test: "View toggle — navigate to Items screen, tap table icon in header, verify DataTable with 5 columns renders. Tap grid icon, verify card grid restores. Close and reopen app, verify mode persisted."
    expected: "Table view shows DataTable with Name/Category/Location/Value/Condition columns. Grid view shows card grid. Mode persists after app restart."
    why_human: "UI rendering and SharedPreferences round-trip require a live device."
  - test: "DataTable sort — in table view, tap Name column header, verify items reorder alphabetically. Tap Value column header, verify items reorder by value."
    expected: "Sort arrows update and items reorder accordingly."
    why_human: "Sort interaction requires running app."
  - test: "DataTable row tap — tap any row in table view."
    expected: "Navigates to item detail screen for that item."
    why_human: "Navigation requires running app."
  - test: "Search tips sheet — in search field (text empty), tap the (i) icon."
    expected: "Modal bottom sheet opens with 'Search Tips' title and 3 tip rows (keyword, filter, asset ID tips). Drag handle visible at top."
    why_human: "Visual rendering and sheet behavior require running app."
  - test: "Asset ID shortcut — type '#ABC-001' (or a known asset ID) in search field, press Enter/submit."
    expected: "If item found: navigates to item detail. If not found: snackbar 'No item found with asset ID #...' appears."
    why_human: "Requires live backend or mock data and navigation."
  - test: "Import CSV — tap overflow '...' menu, tap 'Import CSV', select a CSV file."
    expected: "Loading dialog appears. On success: dialog dismissed, snackbar 'Import complete — N items added'. On error: dialog dismissed, snackbar 'Import failed. Check CSV format and try again.'"
    why_human: "Requires file picker, network call, and dialog lifecycle on device."
  - test: "Export CSV — tap overflow '...' menu, tap 'Export CSV'."
    expected: "Native OS share sheet appears with hoomi-export.csv. On network error: snackbar 'Export failed. Check your connection and try again.'"
    why_human: "Requires share sheet and network call on device."
---

# Phase 15: Items List — Table View and Import/Export Verification Report

**Phase Goal:** Add table view mode and CSV import/export to the existing items list screen.
**Verified:** 2026-05-15T00:00:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | DataTable view with 5 columns (name, category, location, value, condition) as alternative to card grid | VERIFIED | `items_table_view.dart` defines `ItemsTableView` with 5 `DataColumn` entries (Name, Category, Location, Value numeric, Condition); wrapped in `SingleChildScrollView(scrollDirection: Axis.horizontal)`. Row data from `ItemSummary` fields. |
| 2 | View mode toggle (grid/table) persisted to SharedPreferences | VERIFIED | `ItemsViewMode` enum in `items_controller.dart` (line 16). `_loadViewMode()` reads `Env.itemsViewModeKey` via `SharedPreferencesAsync`. `setViewMode()` writes `mode.name`. Provider chains `.._loadViewMode()` on init. `_ItemsHeader` wired at line 161 with `viewMode: state.viewMode, onViewModeChanged: controller.setViewMode`. |
| 3 | CSV import via file picker with loading dialog and success/error snackbar | VERIFIED | `_onImportCsv()` in screen (line 391): FilePicker with `allowedExtensions: ['csv']`, non-dismissible `AlertDialog` loading dialog, `controller.importItems(file)` delegates to `_repository.importItems()` (multipart POST `/api/v1/items/import`). Dialog dismissed in both try and catch branches. |
| 4 | CSV export via share sheet (share_plus) | VERIFIED | `_onExportCsv()` (line 438): `controller.exportItems()` delegates to `_repository.exportItems()` (GET `/api/v1/items/export`, `ResponseType.bytes`). Bytes written to `getTemporaryDirectory()/hoomi-export.csv`, shared via `Share.shareXFiles([XFile(...)])`. Error snackbar in catch. |
| 5 | Search tips modal bottom sheet triggered by info icon in search field | VERIFIED | `ItemsSearchField` extended with optional `onInfoTap` (line 18, 30). Suffix logic: text.isNotEmpty → clear; text.isEmpty && onInfoTap != null → `Icons.info_outline` button. Screen wires `onInfoTap: () => _showSearchTipsSheet(context)`. `ItemsSearchTipsSheet` has drag handle + title + 3 `_TipRow` widgets. |
| 6 | Asset ID shortcut: search query starting with '#' routes directly to item detail | VERIFIED | `_onSearchSubmitted()` (line 371): checks `value.startsWith('#')`, strips prefix, calls `lookupByAssetId(assetId)` → `_repository.getItemByAssetId()` (GET `/api/v1/items?assetId=...&pageSize=1`). Found → `context.go(AppRoutes.itemDetail(item.id))`; not found → snackbar with `l10n.itemsAssetIdNotFound(assetId)`. |

**Score:** 6/6 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/core/env.dart` | `itemsViewModeKey` constant | VERIFIED | Line 36: `static const String itemsViewModeKey = 'items_view_mode';` with doc comment |
| `lib/features/items/data/items_repository.dart` | `importItems`, `exportItems`, `getItemByAssetId` methods | VERIFIED | Lines 193–226: all three methods present with `_guard()` wrapper, correct endpoints and response parsing |
| `lib/features/items/data/items_controller.dart` | `ItemsViewMode` enum, `viewMode` state field, `setViewMode`, `lookupByAssetId` | VERIFIED | `enum ItemsViewMode { grid, table }` at line 16; `viewMode` in `ItemsState` with `copyWith`; all four controller methods present |
| `lib/features/items/ui/widgets/items_table_view.dart` | DataTable view of `ItemSummary` list | VERIFIED | New file, 98 lines, substantive: 5 columns, sort logic, `onSelectChanged` fires `onRowTap(item.id)`, horizontal scroll wrapper |
| `lib/features/items/ui/widgets/items_search_tips_sheet.dart` | Modal bottom sheet with search syntax tips | VERIFIED | New file, 90 lines: drag handle + title + 3 `_TipRow` widgets with correct icons and localized labels |
| `lib/features/items/ui/widgets/items_search_field.dart` | Extended with `onInfoTap` and `onSubmitted` | VERIFIED | Both optional params added (lines 18–19, 30–31); suffix icon logic correctly branches; `onSubmitted` wired to `TextField` |
| `lib/features/items/ui/items_list_screen.dart` | Screen wiring: AppBar, toggle, import, export, asset ID, tips | VERIFIED | `_AppBarAction` enum, `PopupMenuButton`, `_ItemsHeader` with view toggles, conditional `ItemsTableView`/`ItemsResultsGrid`, all four private methods present |
| `lib/l10n/app_en.arb` | 17 new ARB keys | VERIFIED | grep count: 36 lines matching Phase 15 keys (17 keys + @descriptors × 2) |
| `lib/l10n/app_ar.arb` | 17 Arabic translations | VERIFIED | Same count: 36 matching lines |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `items_controller.dart` | `items_repository.dart` | `_repository.importItems / exportItems / getItemByAssetId` | WIRED | Lines 391, 393, 395–396: direct delegation |
| `items_controller.dart` | `env.dart` | `Env.itemsViewModeKey` in `_loadViewMode` / `setViewMode` | WIRED | Lines 375, 386 |
| `items_list_screen.dart` | `items_controller.dart` | `importItems`, `exportItems`, `lookupByAssetId`, `setViewMode` | WIRED | Lines 161, 174–175, 219–220, 378, 422, 443 |
| `items_list_screen.dart` | `items_table_view.dart` | `ItemsTableView` in conditional rendering when `viewMode == ItemsViewMode.table` | WIRED | Lines 29, 215–222 |
| `items_list_screen.dart` | `items_search_tips_sheet.dart` | `showModalBottomSheet` builder with `ItemsSearchTipsSheet` | WIRED | Lines 28, 367 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|--------------------|--------|
| `ItemsTableView` | `items: List<ItemSummary>` | `state.items` (from `itemsControllerProvider`) populated by `_repository.fetchItems()` via GET `/api/v1/items` | Yes — real API call, pagination, sort | FLOWING |
| `ItemsSearchTipsSheet` | Static content (l10n strings) | ARB localization keys — no dynamic data | Static by design | FLOWING (static content, not a stub) |

### Behavioral Spot-Checks

Step 7b: SKIPPED — Flutter mobile/desktop app requires a running device; no standalone entry points testable via CLI commands.

### Probe Execution

Step 7c: SKIPPED — No probe scripts declared in PLANs or found at `scripts/*/tests/probe-*.sh`.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|----------|
| ITEM-02 | 15-01, 15-03 | Items repository calls backend listing endpoint with search/filter params | SATISFIED | Pre-existing in Phase 5; Phase 15 adds `importItems`/`exportItems`/`getItemByAssetId` which use same `_guard`/Dio pattern |
| ITEM-04 | 15-02, 15-03 | Items screen shows searchable/filterable/sortable grid or list cards | SATISFIED | Phase 15 adds table view mode as additional display option alongside existing card grid |

No orphaned requirements — REQUIREMENTS.md does not map additional IDs specifically to Phase 15.

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| None | — | — | — | — |

Scanned all 7 modified files for: TBD/FIXME/XXX (blockers), TODO/HACK/PLACEHOLDER, empty returns, console-only implementations. None found.

**Notable implementation detail:** `_onExportCsv` uses `try/catch/finally` (finally deletes temp file). This is safe because the finally block only deletes the file, not a dialog dismiss — no throw risk. The plan's anti-pattern warning was specifically about dialog dismiss in finally; this usage is correct.

**Notable deviation:** `ItemsTableView` imports `ItemsSort` from `../../models/item_models.dart` (where it actually lives), not `../../data/items_controller.dart` as the plan suggested. This is correct — `ItemsSort` is defined in `item_models.dart` (line 218), not `items_controller.dart`. Plan reference was inaccurate; implementation is correct.

### Human Verification Required

### 1. View Mode Toggle and Persistence

**Test:** Open Items screen. Tap the table rows icon in the header. Then tap the grid icon. Close and reopen the app. Navigate back to Items.
**Expected:** Table view shows DataTable with 5 column headers (Name, Category, Location, Value, Condition). Grid view shows card grid. After restart, last selected mode is restored.
**Why human:** UI rendering, SharedPreferences round-trip, and app restart require a live device.

### 2. DataTable Sort and Row Tap

**Test:** In table view, tap the "Name" column header, then the "Value" column header. Then tap any data row.
**Expected:** Sort arrows update, items reorder. Row tap navigates to item detail screen.
**Why human:** Sort interaction and navigation require a running app.

### 3. Search Tips Sheet

**Test:** Ensure search field is empty, tap the (i) icon on the right of the search field.
**Expected:** Modal bottom sheet slides up with "Search Tips" title and 3 rows: keyword tip, filter tip, asset ID tip (#prefix). Drag handle visible at top.
**Why human:** Visual rendering and modal sheet behavior require running app.

### 4. Asset ID Shortcut

**Test:** Type `#` followed by a valid asset ID in the search field, press Enter/Submit.
**Expected:** Navigates to item detail. With unknown ID: snackbar "No item found with asset ID #...".
**Why human:** Requires live backend or mock and navigation stack.

### 5. Import CSV Flow

**Test:** Tap `...` overflow menu → "Import CSV" → select a .csv file from system picker.
**Expected:** Loading dialog appears (not dismissible). On success: dialog dismissed, snackbar with count. On error: dialog dismissed, error snackbar. Dialog must never remain open.
**Why human:** File picker, network, and dialog lifecycle require a device.

### 6. Export CSV Flow

**Test:** Tap `...` overflow menu → "Export CSV".
**Expected:** Native OS share sheet appears with hoomi-export.csv. On network failure: error snackbar.
**Why human:** Share sheet and network require device.

### 7. Arabic Localization

**Test:** Switch app locale to Arabic, navigate to Items screen.
**Expected:** All 17 new strings display in Arabic (header labels, column headers, snackbar messages, tips).
**Why human:** RTL rendering and locale switching require running app.

### Gaps Summary

No automated gaps found. All 6 must-have truths are verified by code inspection:
- Data layer (Plan 01): complete and wired
- Widgets (Plan 02): substantive, non-stub
- Screen wiring (Plan 03): complete, all methods present and connected

7 human verification items remain for UI/UX, device behavior, and end-to-end flows.

---

_Verified: 2026-05-15T00:00:00Z_
_Verifier: Claude (gsd-verifier)_
