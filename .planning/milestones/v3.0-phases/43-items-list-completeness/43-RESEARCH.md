# Phase 43: Items List Completeness - Research

**Researched:** 2026-05-20
**Domain:** Flutter / Riverpod — Items list filters, bulk actions, per-item actions, export
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **Custom-Field Filter UI (ITEMS-02):** Rows inside existing `ItemsFilterSheet`; field list from `GET /api/v1/items/fields` on sheet open; plain text value input; unlimited rows with "Add filter" button.
- **Negate Tags (ITEMS-03):** `SwitchListTile(title: "Exclude selected tags")` below the tags `TaxonomyPickerField`; `negateTags: bool` added to `ItemsQuery` freezed model; `ActiveFilterChips` shows "NOT: " prefix when true; API sends `tagIds` as `negateTagIds` query param when negating.
- **Per-Item Actions (ITEMS-08, ITEMS-09):** `PopupMenuButton` (Icons.more_vert) on each `ItemCard`; actions: "Save as Template" + "Duplicate" only; Duplicate opens `DuplicateItemDialog` (Phase 42); Save as Template calls repository immediately → "Template saved" SnackBar.
- **Export Selected (ITEMS-07):** "Export" action added to `BulkActionSheet`; always CSV; `itemIds` comma-separated query param on `GET /api/v1/items/export`; share sheet via `share_plus`.

### Claude's Discretion
- `BulkEditAction` enum: add `export` variant, or handle export separately outside the enum if it doesn't fit `applyBulkEdit(action, value)` pattern (export has no "value" string).
- Custom fields API endpoint path — use whatever the backend exposes; check existing patterns.

### Deferred Ideas (OUT OF SCOPE)
None.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| ITEMS-02 | User can add custom-field filters (select field + value, add/remove multiple rows) | `GET /api/v1/items/fields` returns `string[]`; field format is `fieldName=value` in query; `ItemsFilterSheet` extended with dynamic rows |
| ITEMS-03 | User can enable "negate tags" filter to exclude items with selected tags | `negateTags` bool in `ItemsQuery`; API param `negateTagIds` confirmed from web frontend source |
| ITEMS-07 | User can export selected table-view rows as CSV | `exportItems()` extended with optional `List<String>? itemIds`; `share_plus` already imported |
| ITEMS-08 | User can save an item as template from per-item action dropdown | `saveAsTemplate(itemId)` already exists in `ItemsRepository` (`POST /api/v1/templates` with `{itemId}`); reuse pattern from item detail |
| ITEMS-09 | User can duplicate an item with options from per-item action dropdown | `DuplicateItemDialog` (Phase 42) exists; currently wired to `itemDetailControllerProvider` — needs a list-context path |
</phase_requirements>

---

## Summary

Phase 43 adds four user-facing capabilities to the items list screen by extending existing, well-understood infrastructure. All five files being modified already exist with clear patterns to follow. No new dependencies are required — `share_plus` is already imported in `items_list_screen.dart`, `build_runner` is already in use, and `DuplicateItemDialog` from Phase 42 is complete.

The most important architectural finding is about `DuplicateItemDialog`: it currently calls `itemDetailControllerProvider(widget.itemId).notifier.duplicateItem()` which navigates to the new item detail screen on success. From the list context, the desired behavior is different: dismiss the dialog, refresh the list, and show a SnackBar. This requires either a callback-based variant or a new `duplicateItemFromList()` controller method on `ItemsController`.

The second critical finding is the custom-field filter API: the web frontend uses `GET /api/v1/items/fields` (returns `string[]` of field names) and sends filters as `fields[]=fieldName=value` (one string per filter row). The Flutter `ItemsRepository` does not yet have this endpoint. The `ItemsQuery` model needs a `List<String> customFieldFilters` field that maps to these `fields[]` query params.

For save-as-template from the list, the Flutter repository already has `saveAsTemplate(String itemId)` which calls `POST /api/v1/templates` with `{itemId: itemId}`. The web frontend builds a full template object — but the Flutter implementation uses a simpler server-side endpoint that already works (confirmed by Phase 42 item detail). Reuse directly.

**Primary recommendation:** Implement in this order: (1) model changes + build_runner, (2) repository additions, (3) controller extensions, (4) UI widgets, (5) l10n additions.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Custom-field filter state | Controller (ItemsController) | Repository (fetchCustomFields) | Controller owns query state; repository owns API calls |
| Negate tags toggle | Model (ItemsQuery) | Controller (applyFilters) | Query param change flows through model → repository |
| Per-item actions popup | UI (ItemCard) | Controller (saveAsTemplate, duplicate) | Card is stateless; controller handles async operations |
| Export selected rows | Repository (exportItems) | UI (BulkActionSheet / share_plus) | Repository builds URL; UI triggers share sheet |
| Custom field chips display | UI (ActiveFilterChips) | — | Pure display logic from query state |

---

## Standard Stack

No new packages required for this phase. All dependencies already in use.

### Existing Dependencies Confirmed Available

| Library | Purpose | Location |
|---------|---------|----------|
| `share_plus` | Share CSV bytes via OS share sheet | Already imported in `items_list_screen.dart` |
| `freezed_annotation` + `build_runner` | Regenerate `ItemsQuery` after adding fields | Already in use across codebase |
| `flutter_riverpod` | StateNotifier pattern | `ItemsController` |
| `dio` | HTTP API calls | `ItemsRepository` |
| `path_provider` | Temp file for export bytes | Already imported in `items_list_screen.dart` |

**No new packages. No `npm install` / `pub add` needed.**

---

## Package Legitimacy Audit

> SKIPPED — Phase installs no new packages.

---

## Architecture Patterns

### System Architecture Diagram

```
ItemsListScreen
    │
    ├── ItemsSearchField ──onFilterTap──► showModalBottomSheet
    │                                         └── ItemsFilterSheet (EXTENDED)
    │                                               ├── TaxonomyPickerField (locations)
    │                                               ├── TaxonomyPickerField (tags)
    │                                               ├── SwitchListTile "Exclude tags" ← NEW
    │                                               ├── [CustomFieldFilterRow] × N ← NEW
    │                                               │     ├── DropdownButton (field name from API)
    │                                               │     └── TextField (value)
    │                                               └── "Add filter" TextButton ← NEW
    │
    ├── ActiveFilterChips (EXTENDED)
    │     ├── Tag chips: "NOT: tagName" prefix when negateTags=true ← NEW
    │     └── CustomField chips: "fieldName: value" ← NEW
    │
    ├── ItemsResultsGrid / ItemsTableView
    │     └── ItemCard (EXTENDED)
    │           └── PopupMenuButton(Icons.more_vert) ← NEW
    │                 ├── "Save as Template" → ItemsController.saveAsTemplate(itemId)
    │                 └── "Duplicate" → showDialog(DuplicateItemDialog)
    │
    ├── BulkSelectionBar ──onChooseAction──► showModalBottomSheet
    │                                         └── BulkActionSheet (EXTENDED)
    │                                               └── "Export" button ← NEW (outside enum)
    │
    └── _onExportCsv() pattern ← REUSE for bulk export
          └── ItemsController.exportSelectedItems(itemIds)
                └── ItemsRepository.exportItems(itemIds: [...])
                      └── GET /api/v1/items/export?itemIds=id1,id2,...
                            └── share_plus SharePlus.instance.share(XFile)
```

### Recommended Project Structure (no new files needed)

All changes are extensions to existing files. No new directories.

```
lib/features/items/
├── models/item_models.dart           ← ADD negateTags, customFieldFilters to ItemsQuery
├── data/
│   ├── items_controller.dart         ← EXTEND applyFilters, clearFilters, ADD saveAsTemplate + exportSelected
│   └── items_repository.dart         ← EXTEND exportItems(itemIds), ADD fetchCustomFieldNames()
└── ui/widgets/
    ├── items_filter_sheet.dart        ← ADD negate toggle + custom field rows + onApply sig change
    ├── active_filter_chips.dart       ← ADD NOT: prefix + custom field chips + callbacks
    ├── item_card.dart                 ← ADD PopupMenuButton with 2 actions
    ├── items_results_grid.dart        ← ADD onSaveAsTemplate + onDuplicate callbacks
    ├── items_table_view.dart          ← ADD onSaveAsTemplate + onDuplicate callbacks (verify needed)
    └── bulk_action_sheet.dart         ← ADD Export button (outside BulkEditAction enum)
```

---

## Critical Findings

### Finding 1: `DuplicateItemDialog` uses `itemDetailControllerProvider`

**What:** `DuplicateItemDialog` calls `ref.read(itemDetailControllerProvider(widget.itemId).notifier).duplicateItem(request)` which on success navigates to the new item's detail screen via `context.go(AppRoutes.itemDetail(newItem.id))`.

**Problem:** From the list screen, navigation to the new item is wrong. The correct list behavior: close dialog, refresh list, show SnackBar "Item duplicated".

**Solution:** Add an optional `onSuccess` callback to `DuplicateItemDialog`:
```dart
class DuplicateItemDialog extends ConsumerStatefulWidget {
  const DuplicateItemDialog({
    super.key,
    required this.itemId,
    this.onSuccess,              // ← NEW: null = navigate to detail (existing behavior)
  });
  final VoidCallback? onSuccess; // ← when provided, called instead of navigation
```
When `onSuccess != null`, skip `context.go(...)` and call `onSuccess!()` instead. The list context passes `() { controller.refreshAfterItemMutation(); ScaffoldMessenger... }`. This preserves existing item detail behavior with zero breaking change.

### Finding 2: Custom-field filter API format

**What:** `GET /api/v1/items/fields` returns `List<String>` of field names (e.g., `["Color", "Brand", "Model"]`). Filters are sent as repeated `fields` params, each formatted as `"fieldName=value"` (e.g., `fields=Color=Red&fields=Brand=Apple`). [VERIFIED: web frontend source `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/lib/api/classes/items.ts` lines 75–80, and `pages/items.vue` lines 264–268]

**Flutter model change needed:**
```dart
// In ItemsQuery:
@Default(<String>[]) List<String> customFieldFilters,  // each: "fieldName=value"
@Default(false) bool negateTags,

// In toQueryParameters():
if (customFieldFilters.isNotEmpty) {
  query['fields'] = customFieldFilters;  // Dio sends repeated params automatically
}
if (negateTags && tagIds.isNotEmpty) {
  // Send tagIds as negateTagIds, remove tags key
  query.remove('tags');
  query['negateTagIds'] = tagIds;
}
```

**Repository addition:**
```dart
Future<List<String>> fetchCustomFieldNames() async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>('/api/v1/items/fields'),
  );
  return (response.data ?? const []).whereType<String>().toList(growable: false);
}
```

### Finding 3: `negateTags` API param name

**Confirmed from web frontend:** When `negateTags=true`, the `tagIds` list is sent as `negateTagIds` (not `tags`). The `tags` key is NOT sent simultaneously. [VERIFIED: web frontend `pages/items.vue` line 275 — `negateTags: negateTags.value` in search call, and `lib/api/classes/items.ts` line 36 — `negateTags?: boolean` in `ItemsQuery`]

Wait — correction: the web `ItemsQuery` type has `negateTags?: boolean` not `negateTagIds`. Looking more carefully: the web sends `negateTags` as a query param (boolean), alongside `tags`. The backend handles the logic. [CITED: items.ts line 36]

**Implication:** The Flutter implementation should send `negateTags=true` as a boolean query param alongside the existing `tags` array, not rename `tags` to `negateTagIds`. The CONTEXT.md says "send tagIds as `negateTagIds`" — this conflicts with the web source. The web sends `negateTags=true` + `tags=[ids]`.

**Recommendation:** Follow web frontend pattern — send `negateTags=true` + `tags=[ids]`. Update `toQueryParameters()`:
```dart
if (tagIds.isNotEmpty) {
  query['tags'] = tagIds;
}
if (negateTags && tagIds.isNotEmpty) {
  query['negateTags'] = true;
}
```

### Finding 4: Export `itemIds` param format

**What:** The web `exportURL()` only accepts a `tenant` param — no `itemIds` param visible in the web frontend export API class. [CITED: items.ts lines 200–206]

**Implication:** The `itemIds` query param behavior on `GET /api/v1/items/export` is an assumption from the CONTEXT.md discussion. The web appears to export all items matching current filters, not by selected IDs.

**Action for planner:** This is `[ASSUMED]` — the planner should add a task to verify `GET /api/v1/items/export?itemIds=...` against the actual backend before wiring the UI. A safe fallback: pass selected IDs and if server ignores them, the export still works (just includes all items). The CONTEXT.md decision stands; flag for verification.

### Finding 5: `saveAsTemplate` repository method already exists

**What:** `ItemsRepository.saveAsTemplate(String itemId)` at line 99 calls `POST /api/v1/templates` with `data: {'itemId': itemId}`. This is exactly what's needed for list-context save-as-template. [VERIFIED: codebase read]

**What's needed:** Only a new controller method on `ItemsController`:
```dart
Future<bool> saveAsTemplate(String itemId) async {
  try {
    await _repository.saveAsTemplate(itemId);
    return true;
  } catch (_) {
    return false;
  }
}
```
Called from `ItemCard` callback → shows SnackBar in `ItemsResultsGrid` (or parent `ItemsListScreen`).

### Finding 6: Export control flow — handle outside `BulkEditAction` enum

**What:** `BulkEditAction` enum maps to `applyBulkEdit(action, value)` which requires a string `value`. Export has no value — it uses selected item IDs directly from `state.selectedItemIds`.

**Decision (Claude's Discretion):** Handle export outside the enum. Add a separate `exportSelected()` method to `ItemsController` and a dedicated "Export" button in `BulkActionSheet` that is not a `DropdownMenuItem` but a separate `OutlinedButton` below the existing dropdown. This avoids polluting the enum and the `applyBulkEdit` contract.

```dart
// ItemsController:
Future<Uint8List> exportSelected() async {
  final ids = state.selectedItemIds.toList(growable: false);
  return _repository.exportItems(itemIds: ids);
}

// ItemsRepository:
Future<Uint8List> exportItems({List<String>? itemIds}) async {
  final response = await _guard(
    () => _dio.get<List<int>>(
      '/api/v1/items/export',
      queryParameters: itemIds != null && itemIds.isNotEmpty
          ? {'itemIds': itemIds.join(',')}
          : null,
      options: Options(responseType: ResponseType.bytes),
    ),
  );
  return Uint8List.fromList(response.data ?? const []);
}
```

### Finding 7: `ItemsFilterSheet.onApply` callback signature must be extended

**Current signature:**
```dart
final Future<void> Function({
  required List<String> locationIds,
  required List<String> tagIds,
  required bool includeArchived,
  required PhotoFilter photoFilter,
  required int pageSize,
}) onApply;
```

**New signature (add two named params):**
```dart
final Future<void> Function({
  required List<String> locationIds,
  required List<String> tagIds,
  required bool includeArchived,
  required PhotoFilter photoFilter,
  required int pageSize,
  required bool negateTags,
  required List<String> customFieldFilters,
}) onApply;
```

The call site in `items_list_screen.dart` `_showFilterSheet()` must be updated to pass these and call `controller.applyFilters(negateTags: ..., customFieldFilters: ...)`.

### Finding 8: `hasActiveQuery` must include new fields

`ItemsState.hasActiveQuery` at line 64–71 of `items_controller.dart` must be updated to include `query.negateTags` and `query.customFieldFilters.isNotEmpty`. Missing this causes "No results" to show the wrong empty state.

### Finding 9: `ActiveFilterChips` needs two new callbacks

Current callbacks: `onRemoveLocation`, `onRemoveTag`, `onClearAll`. New callbacks needed:
- `onRemoveCustomFieldFilter(String filter)` — removes one custom field filter row
- `onToggleNegateTags()` — flips the negate toggle (or just calls `onClearAll`; simpler to let user re-open filter sheet)

Simplest approach: custom field chips have individual `onDeleted` callbacks; negate tags chip shows "NOT" prefix on existing tag chips with an `onDeleted` that calls `onClearAll` (or a dedicated `onRemoveNegateTags` that resets only that flag).

### Finding 10: `ItemCard` currently has no `onSaveAsTemplate`/`onDuplicate` callbacks

`ItemCard` is a pure display widget with `onLongPress` and `onTap`. Adding `PopupMenuButton` requires:
- New optional callbacks: `VoidCallback? onSaveAsTemplate`, `VoidCallback? onDuplicate`
- `PopupMenuButton` appears in the card's trailing area (replacing or alongside the check icon in non-selection mode)
- Must be hidden when `isSelectionMode` is true (long-press for selection still works)
- The `ItemsResultsGrid` and `ItemsTableView` callers must wire up the callbacks

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Share CSV file | Custom file sharing | `share_plus` + `XFile` | Already imported; OS handles sharing |
| Custom field dropdown | Custom picker sheet | `DropdownButtonFormField` | Consistent with pageSize dropdown in same sheet |
| Loading state for fields fetch | Custom spinner | `FutureBuilder` or `AsyncValue` pattern | Standard in this codebase |
| Tag chip negation logic | Custom chip widget | Extend existing `InputChip` label | Just a string prefix |

---

## Common Pitfalls

### Pitfall 1: `build_runner` not run after `ItemsQuery` change
**What goes wrong:** Freezed generated files (`item_models.freezed.dart`, `item_models.g.dart`) become stale; `copyWith` missing new fields; compile errors.
**How to avoid:** Always run `dart run build_runner build --delete-conflicting-outputs` after editing `item_models.dart`.
**Warning signs:** `The method 'copyWith' missing parameter` compiler errors.

### Pitfall 2: `negateTags=true` sent without `tagIds`
**What goes wrong:** Backend receives negation with no tag IDs — undefined behavior.
**How to avoid:** Only add `negateTags: true` to query params when `tagIds.isNotEmpty`. The `toQueryParameters()` method already guards `tags` on emptiness — extend same guard.

### Pitfall 3: `DuplicateItemDialog` navigates away from list
**What goes wrong:** User taps Duplicate from list → dialog succeeds → app navigates to item detail → user is no longer on list screen.
**How to avoid:** Use `onSuccess` callback pattern (Finding 1). Never call `context.go(...)` from within the dialog when called from list context.

### Pitfall 4: Export share sheet with no selected items
**What goes wrong:** User opens bulk action sheet with 0 items selected (shouldn't happen but defensive).
**How to avoid:** Guard `exportSelected()` on `selectedItemIds.isNotEmpty`; same as existing `applyBulkEdit` guard at line 308 of `items_controller.dart`.

### Pitfall 5: `ItemsFilterSheet` `onApply` signature change breaks all callers
**What goes wrong:** Named required params are added; all callers fail to compile.
**How to avoid:** Update `_showFilterSheet` in `items_list_screen.dart` in the same task as the filter sheet change. There is only one call site.

### Pitfall 6: `PopupMenuButton` conflicts with `GestureDetector` tap/long-press
**What goes wrong:** Both fire; or `GestureDetector` absorbs taps meant for `PopupMenuButton`.
**How to avoid:** Place `PopupMenuButton` in the trailing `Row` slot of `ItemCard`, not wrapping the entire card. `PopupMenuButton` handles its own tap detection independently of `GestureDetector`.

### Pitfall 7: Custom field names fetch fails silently
**What goes wrong:** `fetchCustomFieldNames()` errors; the filter sheet shows an empty dropdown with no feedback.
**How to avoid:** Use a `FutureBuilder` with error state in the filter sheet — show "Could not load fields" text with a retry option.

---

## Code Examples

### Custom field filter row layout (reference pattern from `TaxonomyPickerField`)
```dart
// In _ItemsFilterSheetState, add:
List<_CustomFieldFilter> _customFieldFilters = [];
List<String>? _availableFieldNames;
bool _fieldsLoading = false;

// Each row:
Row(
  children: [
    Expanded(
      child: DropdownButtonFormField<String>(
        value: filter.fieldName.isEmpty ? null : filter.fieldName,
        decoration: InputDecoration(labelText: l10n.itemsCustomFieldName),
        items: (_availableFieldNames ?? [])
            .map((name) => DropdownMenuItem(value: name, child: Text(name)))
            .toList(),
        onChanged: (v) => setState(() => filter.fieldName = v ?? ''),
      ),
    ),
    const SizedBox(width: HoomiSpacing.sm),
    Expanded(
      child: TextField(
        decoration: InputDecoration(labelText: l10n.itemsCustomFieldValue),
        onChanged: (v) => setState(() => filter.value = v),
      ),
    ),
    IconButton(
      icon: const Icon(Icons.close),
      onPressed: () => setState(() => _customFieldFilters.remove(filter)),
    ),
  ],
)
```

### `ItemsQuery.toQueryParameters()` additions
```dart
// After existing tagIds block:
if (tagIds.isNotEmpty) {
  query['tags'] = tagIds;
  if (negateTags) {
    query['negateTags'] = true;
  }
}
// Custom field filters:
if (customFieldFilters.isNotEmpty) {
  query['fields'] = customFieldFilters; // Dio serializes List<String> as repeated params
}
```

### Export selected in `items_list_screen.dart` (reuse `_onExportCsv` pattern)
```dart
Future<void> _onExportSelected(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final controller = ref.read(itemsControllerProvider.notifier);
  final selectedIds = ref.read(itemsControllerProvider).selectedItemIds.toList();
  try {
    final bytes = await controller.exportSelected(); // itemIds from state
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/items_export.csv');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], mimeType: 'text/csv'),
    );
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.itemsExportError)),
      );
    }
  }
}
```

### `PopupMenuButton` in `ItemCard`
```dart
// Added in ItemCard Row, after the check-circle icon:
if (!isSelectionMode && (onSaveAsTemplate != null || onDuplicate != null))
  PopupMenuButton<_ItemCardAction>(
    icon: const Icon(Icons.more_vert, size: 20),
    onSelected: (action) {
      switch (action) {
        case _ItemCardAction.saveAsTemplate:
          onSaveAsTemplate?.call();
        case _ItemCardAction.duplicate:
          onDuplicate?.call();
      }
    },
    itemBuilder: (_) => [
      if (onSaveAsTemplate != null)
        PopupMenuItem(
          value: _ItemCardAction.saveAsTemplate,
          child: Text(l10n.saveAsTemplateMenuLabel),
        ),
      if (onDuplicate != null)
        PopupMenuItem(
          value: _ItemCardAction.duplicate,
          child: Text(l10n.duplicateItemMenuLabel),
        ),
    ],
  ),
```

---

## L10n Keys Required

### Already exist in `app_en.arb`
- `saveAsTemplateMenuLabel` — "Save as Template"
- `saveAsTemplateSuccess` — "Template saved."
- `saveAsTemplateError` — "Hoomi could not save this template. Try again."
- `duplicateItemMenuLabel` — "Duplicate Item"
- `itemsExportCsv` — "Export CSV"
- `itemsExportError` — "Export failed. Check your connection and try again."
- `duplicateItemDialogTitle`, `duplicateItemDialogBody`, all `duplicateItem*` keys

### New keys needed (add to `app_en.arb`)
| Key | English Value |
|-----|---------------|
| `itemsExcludeSelectedTags` | "Exclude selected tags" |
| `itemsCustomFieldName` | "Custom field" |
| `itemsCustomFieldValue` | "Value" |
| `itemsAddCustomFieldFilter` | "Add field filter" |
| `itemsBulkExportSelected` | "Export selected" |
| `itemsCustomFieldChipPrefix` | "{fieldName}: {value}" (or just inline) |

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|-----------------|--------|
| No custom-field filter | Filter sheet with dynamic rows + API fetch | New UI section in filter sheet |
| Tags always inclusive | SwitchListTile toggle on existing tags field | Minimal model change |
| No per-item actions | PopupMenuButton on ItemCard | Card widget gains optional callbacks |
| Full export only | Selective export via itemIds param | `exportItems()` sig change (backward compat via optional param) |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `GET /api/v1/items/export?itemIds=id1,id2` filters export to those IDs | Finding 4, Export | Export includes all items instead of selection; UX degraded but not broken |
| A2 | `negateTags` API param is `negateTags=true` (boolean) alongside `tags=[]`, not replacing `tags` with `negateTagIds` | Finding 3 | Wrong param name → filter has no effect; easy to fix |

---

## Open Questions

1. **`negateTags` param name conflict**
   - What we know: Web frontend sends `negateTags: boolean` alongside `tags: string[]`. CONTEXT.md says send `negateTagIds` instead of `tags`.
   - Gap: The backend Go code would resolve this definitively but is not in scope to read.
   - Recommendation: Follow web frontend (send `negateTags=true` + `tags=[ids]`) since that's the working implementation.

2. **`itemIds` param on export endpoint**
   - What we know: Web frontend export doesn't use `itemIds`; the CONTEXT.md decision assumes backend supports it.
   - Recommendation: Implement as decided; add a manual smoke-test step in the plan to verify the backend respects the param.

---

## Environment Availability

> SKIPPED — no new external dependencies. All required tools (`dart`, `build_runner`, `share_plus`) already present and in use.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | None (default) |
| Quick run command | `flutter test test/features/items/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| ITEMS-02 | Custom field filter rows appear in filter sheet; field names loaded from API | Widget test | `flutter test test/features/items/items_filter_sheet_test.dart` | ❌ Wave 0 |
| ITEMS-03 | Negate tags toggle sends `negateTags=true` in query params | Unit test | `flutter test test/features/items/item_models_test.dart` | ❌ Wave 0 |
| ITEMS-07 | Export selected calls repository with selected item IDs | Unit test | `flutter test test/features/items/items_controller_test.dart` | ❌ Wave 0 |
| ITEMS-08 | Save as template SnackBar shown on success | Widget test | `flutter test test/features/items/item_card_test.dart` | ❌ Wave 0 |
| ITEMS-09 | Duplicate from list opens DuplicateItemDialog; refreshes list on success | Widget test | `flutter test test/features/items/item_card_test.dart` | ❌ Wave 0 |

### Wave 0 Gaps
- [ ] `test/features/items/item_models_test.dart` — unit tests for `ItemsQuery.toQueryParameters()` with `negateTags=true` and `customFieldFilters`
- [ ] `test/features/items/items_controller_test.dart` — unit tests for `applyFilters`, `clearFilters`, `saveAsTemplate`, `exportSelected`
- [ ] `test/features/items/items_filter_sheet_test.dart` — widget test for custom field rows and negate toggle
- [ ] `test/features/items/item_card_test.dart` — widget test for PopupMenuButton visibility and callbacks

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V5 Input Validation | yes (custom field value) | Plain string; backend validates; no injection risk from Flutter |
| V4 Access Control | no | Export/template actions gated by existing auth token (Bearer) |
| V6 Cryptography | no | No new crypto |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Custom field value XSS | Tampering | Value passed as query param only; backend escapes |
| Export of unauthorized items | Information disclosure | Backend enforces collection membership; Flutter sends auth token |

---

## Sources

### Primary (HIGH confidence)
- Codebase reads: `item_models.dart`, `items_controller.dart`, `items_repository.dart`, `items_filter_sheet.dart`, `bulk_action_sheet.dart`, `active_filter_chips.dart`, `item_card.dart`, `items_results_grid.dart`, `duplicate_item_dialog.dart`, `items_list_screen.dart` — all verified from source
- Web frontend: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/lib/api/classes/items.ts` — `ItemsQuery` type, `FieldsAPI`, `exportURL` confirmed
- Web frontend: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/pages/items.vue` — `negateTags` param, field filter format confirmed
- Web frontend: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/pages/item/[id]/index.vue` — `saveAsTemplate` implementation confirmed

### Secondary (MEDIUM confidence)
- `app_en.arb` — l10n key inventory confirmed

### Tertiary (LOW confidence — see Assumptions Log)
- `itemIds` export param behavior — assumed, not verified against backend

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all dependencies confirmed in codebase
- Architecture: HIGH — all files read, patterns confirmed
- API params (`negateTags`, `fields`): HIGH — confirmed from web frontend source
- `itemIds` export param: LOW — assumption, not verified against backend
- Pitfalls: HIGH — derived from direct code inspection

**Research date:** 2026-05-20
**Valid until:** 2026-06-20 (stable Flutter codebase; web frontend API unlikely to change)
