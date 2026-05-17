# Phase 15: Items List — Table View and Import/Export - Research

**Researched:** 2026-05-15
**Domain:** Flutter DataTable, CSV import/export, SharedPreferences persistence, items feature extension
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Table View Design**
- Columns: name, category, location, value, condition — five core inventory fields
- Row tap navigates to item detail — same behavior as card tap
- Column header tap toggles ascending/descending sort, reusing existing `applySort` controller method
- Compact row density (standard DataTable default — more items visible per screen)

**View Mode Toggle**
- Toggle placed in `_ItemsHeader` row as two `IconButton`s (grid icon / table icon) with selected-state highlight
- Persistence via `SharedPreferences` key `items_view_mode` — survives app restarts
- Table view available on all screen sizes
- Two `IconButton`s with visual highlight for active mode (simpler than `SegmentedButton`)

**Import/Export UX**
- Entry point: overflow menu (`...`) in AppBar — avoids cluttering main toolbar
- Import flow: file picker → loading dialog → dismiss on completion → success/error snackbar
- Export flow: GET /items/export → immediate share sheet via `share_plus`
- Error handling: snackbar for both import errors and export network errors

**Search Tips and Asset ID**
- Search tips trigger: info icon `(i)` as trailing icon in `ItemsSearchField`
- Tips display: modal bottom sheet — consistent with filter/sort sheets
- Asset ID: auto-detect `#` prefix on search submit, bypass list search and navigate directly to item detail
- Asset ID not found: snackbar "No item found with asset ID #X"

### Claude's Discretion
- Exact column widths and flex ratios in DataTable
- Specific search tips content / wording
- Asset ID API endpoint path (use existing items repository pattern)
- Localization string names and values (follow existing ARB key conventions)

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| ITEM-04 | Items screen shows searchable/filterable/sortable grid or list item cards | DataTable extends this — sortable column headers reuse `applySort`; grid/table toggle wires both views |
| ITEM-02 | Items repository calls backend listing endpoint with query parameters | Extended with `importItems(File)` via POST /items/import multipart and `exportItems()` via GET /items/export returning bytes |
</phase_requirements>

---

## Summary

Phase 15 extends an already-complete items list screen (`items_list_screen.dart`) with four additive features: a DataTable view mode, CSV import/export, a search tips modal, and asset ID shortcut routing. All required packages (`file_picker`, `share_plus`, `shared_preferences`) are already in `pubspec.yaml` at the versions noted in CONTEXT.md. No new packages are needed.

The existing `ItemsController` / `ItemsState` pair uses plain Dart classes (not Riverpod codegen / freezed), so adding `viewMode` requires a manual field + `copyWith` extension — the same pattern used for every other field in that class. `SharedPreferences` usage in this project uses `SharedPreferencesAsync` via the existing `ServerPreferencesStore` abstraction; the view mode persistence should follow the same pattern (or use `SharedPreferencesAsync` directly as the settings notifiers do).

The import/export API endpoints (`POST /api/v1/items/import`, `GET /api/v1/items/export`) do not yet exist in `items_repository.dart` — both must be added using the `_guard` pattern already used for all other repository methods. The asset ID lookup endpoint is also absent and must be added. The `Share.shareXFiles` pattern is already established in `qr_label_exporter.dart`, providing a verified template for the export share sheet.

**Primary recommendation:** Deliver in three waves — (1) data layer: new repository methods + controller view-mode field + ARB strings; (2) new widgets: `ItemsTableView` + `ItemsSearchTipsSheet` + modified `ItemsSearchField`; (3) screen wiring: AppBar overflow, view toggle in `_ItemsHeader`, asset ID submit handler, persistence on init.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| View mode persistence | Client (SharedPreferences) | — | Pure UI preference; no backend involvement |
| DataTable rendering | UI Widget layer | Controller (sort state) | Widget reads items from existing controller state; sort delegates to existing `applySort` |
| CSV import | Repository (API call) | UI (file picker + dialogs) | Business logic is server-side; client picks file and POSTs multipart |
| CSV export | Repository (API call) | UI (share sheet) | Server returns bytes; client shares via OS sheet |
| Asset ID lookup | Repository (API call) | Controller (search submit) | New repository method; controller intercepts `#`-prefixed submits before debounced search |
| Search tips sheet | UI Widget layer | — | Static content; no controller or API involvement |

---

## Standard Stack

### Core (all already in pubspec.yaml)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| Flutter Material 3 `DataTable` | SDK | Table view widget | Built-in; no extra dep; sortable columns via `DataColumn.onSort` |
| `shared_preferences` | ^2.3.5 | View mode persistence | Already used via `SharedPreferencesAsync` for theme/locale/notifications |
| `file_picker` | ^8.0.3 | CSV file selection | Already used in `attachment_source_sheet.dart` (Phase 14) |
| `share_plus` | ^10.1.4 | Export share sheet | Already used in `qr_label_exporter.dart` (Phase 10) |
| `dio` | existing | Import/export HTTP calls | All repository methods use existing Dio client via `_guard` |

No new packages required this phase. [VERIFIED: pubspec.yaml grep]

**Version verification:** All versions read directly from `pubspec.yaml`. [VERIFIED: codebase]

---

## Architecture Patterns

### System Architecture Diagram

```
User action
    │
    ├─► [View Toggle IconButton] ──► ItemsController.setViewMode()
    │                                      │
    │                              SharedPreferencesAsync.setString('items_view_mode')
    │
    ├─► [AppBar overflow: Import CSV]
    │       │
    │       ├─► FilePicker.platform.pickFiles(allowedExtensions: ['csv'])
    │       │       │ File selected
    │       ├─► show AlertDialog (CircularProgressIndicator, non-dismissible)
    │       │
    │       └─► ItemsRepository.importItems(file)
    │               POST /api/v1/items/import  (FormData multipart)
    │               │
    │               ├─► success ──► dismiss dialog ──► success SnackBar
    │               └─► error  ──► dismiss dialog ──► error SnackBar
    │
    ├─► [AppBar overflow: Export CSV]
    │       │
    │       └─► ItemsRepository.exportItems()
    │               GET /api/v1/items/export  (responseType: bytes)
    │               │
    │               ├─► success ──► Share.shareXFiles([XFile.fromData(bytes)])
    │               └─► error  ──► error SnackBar
    │
    ├─► [Search field onSubmitted] ─► starts with '#'?
    │       │                              │
    │       │                         YES: ItemsRepository.getItemByAssetId(id)
    │       │                              ├─► found: context.push(itemDetail(id))
    │       │                              └─► not found: SnackBar
    │       │
    │       └─────────────────────── NO: existing debounced updateSearch()
    │
    └─► [Info icon in search field] ──► showModalBottomSheet ──► ItemsSearchTipsSheet
```

### Recommended Project Structure

No new directories. All additions fit within existing structure:

```
lib/features/items/
├── data/
│   ├── items_controller.dart    # add ItemsViewMode enum, viewMode field, setViewMode()
│   └── items_repository.dart    # add importItems(), exportItems(), getItemByAssetId()
├── ui/
│   ├── items_list_screen.dart   # add AppBar, wire viewMode, asset ID submit, onInfoTap
│   └── widgets/
│       ├── items_search_field.dart    # add optional onInfoTap + onSubmitted params
│       ├── items_table_view.dart      # NEW: DataTable widget
│       └── items_search_tips_sheet.dart # NEW: modal bottom sheet
lib/core/env.dart                # add itemsViewModeKey constant
lib/l10n/app_en.arb              # add 17 new keys (see Copywriting Contract)
lib/l10n/app_ar.arb              # mirror Arabic translations
```

### Pattern 1: ItemsViewMode enum + controller field

Follows the exact same pattern as every other field in `ItemsState`. No codegen involved.

```dart
// Source: lib/features/items/data/items_controller.dart (existing pattern)
enum ItemsViewMode { grid, table }

class ItemsState {
  const ItemsState({
    // ... existing fields ...
    required this.viewMode,
  });

  const ItemsState.initial()
    : // ... existing ...
      viewMode = ItemsViewMode.grid;

  final ItemsViewMode viewMode;

  ItemsState copyWith({
    // ... existing ...
    ItemsViewMode? viewMode,
  }) {
    return ItemsState(
      // ... existing ...
      viewMode: viewMode ?? this.viewMode,
    );
  }
}
```

### Pattern 2: SharedPreferences persistence for view mode

Follows `ThemeModeNotifier` / `LocaleNotifier` pattern exactly — load on init, persist on change. [VERIFIED: lib/features/settings/data/theme_mode_notifier.dart]

```dart
// Source: existing ThemeModeNotifier pattern
// In ItemsController.init (called from provider):
Future<void> _loadViewMode() async {
  try {
    final prefs = SharedPreferencesAsync();
    final stored = await prefs.getString(Env.itemsViewModeKey);
    if (stored == 'table') {
      state = state.copyWith(viewMode: ItemsViewMode.table);
    }
  } catch (_) {
    // keep default grid on error
  }
}

Future<void> setViewMode(ItemsViewMode mode) async {
  state = state.copyWith(viewMode: mode);
  final prefs = SharedPreferencesAsync();
  await prefs.setString(Env.itemsViewModeKey, mode.name);
}
```

Add `Env.itemsViewModeKey = 'items_view_mode'` to `lib/core/env.dart`.

### Pattern 3: Repository methods — importItems and exportItems

Follow `_guard` pattern exactly as used throughout `items_repository.dart`. [VERIFIED: codebase]

```dart
// Source: items_repository.dart existing _guard pattern
Future<int> importItems(File csvFile) async {
  final multipart = await MultipartFile.fromFile(
    csvFile.path,
    filename: csvFile.path.split('/').last,
  );
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/items/import',
      data: FormData.fromMap({'file': multipart}),
    ),
  );
  // Return count from response; field TBD from backend — use response.data?['count'] ?? 0
  return (response.data?['count'] as int?) ?? 0;
}

Future<Uint8List> exportItems() async {
  final response = await _guard(
    () => _dio.get<List<int>>(
      '/api/v1/items/export',
      options: Options(responseType: ResponseType.bytes),
    ),
  );
  return Uint8List.fromList(response.data ?? const []);
}
```

The `downloadAttachment` method already uses `ResponseType.bytes` — same approach. [VERIFIED: items_repository.dart line 297]

### Pattern 4: getItemByAssetId repository method

```dart
// Source: items_repository.dart existing pattern
// Endpoint path: [ASSUMED] GET /api/v1/items?assetId=<id> or GET /api/v1/items/asset/<id>
// Use existing fetchItems with assetId filter, or dedicated lookup — see Open Questions
Future<ItemSummary?> getItemByAssetId(String assetId) async {
  // Implementation depends on backend endpoint — see Open Questions
}
```

### Pattern 5: Share.shareXFiles for export

From `qr_label_exporter.dart` — write bytes to temp file, share via XFile. [VERIFIED: lib/features/scanner/ui/qr_label/qr_label_exporter.dart]

```dart
// Source: lib/features/scanner/ui/qr_label/qr_label_exporter.dart
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

final directory = await getTemporaryDirectory();
final file = File('${directory.path}/hoomi-export.csv');
await file.writeAsBytes(bytes, flush: true);
await Share.shareXFiles([XFile(file.path)]);
```

Note: `XFile.fromData(bytes)` is simpler and avoids temp file writes if share_plus supports it — check at implementation time. [ASSUMED]

### Pattern 6: FilePicker for CSV

Follows `attachment_source_sheet.dart` — `FileType.custom` with `allowedExtensions`. [VERIFIED: lib/features/items/ui/widgets/attachment_source_sheet.dart]

```dart
// Source: attachment_source_sheet.dart line 97
final result = await FilePicker.platform.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['csv'],
  withData: false, // path-based, not bytes
);
if (result == null || result.files.isEmpty) return; // user cancelled
final file = File(result.files.single.path!);
```

### Pattern 7: ItemsSearchField onSubmitted for asset ID

`ItemsSearchField` currently has no `onSubmitted` parameter. Need to add `VoidCallback? onInfoTap` and `ValueChanged<String>? onSubmitted` (wired to `TextField.onSubmitted`). The asset ID intercept logic lives in `_ItemsListScreenState`, not in the widget.

```dart
// items_list_screen.dart — asset ID intercept
Future<void> _onSearchSubmitted(String value) async {
  if (!value.startsWith('#')) return;
  final assetId = value.substring(1).trim();
  final item = await controller.lookupByAssetId(assetId);
  if (!mounted) return;
  if (item != null) {
    context.push(AppRoutes.itemDetail(item.id));
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsAssetIdNotFound(assetId))),
    );
    _searchController.clear();
  }
}
```

### Pattern 8: DataTable sortable columns

Flutter's `DataTable` uses `sortColumnIndex` + `sortAscending` + `DataColumn.onSort`. Reuse `ItemsSort` enum values for name and value columns. [VERIFIED: Flutter SDK — ASSUMED for exact DataTable API; verify with Context7 if needed]

```dart
// ItemsTableView widget
DataTable(
  sortColumnIndex: _sortColumnIndex,
  sortAscending: _sortAscending,
  columns: [
    DataColumn(
      label: Text(l10n.itemsTableColName),
      onSort: (_, __) => onSort(ItemsSort.name),
    ),
    DataColumn(label: Text(l10n.itemsTableColCategory)),
    DataColumn(label: Text(l10n.itemsTableColLocation)),
    DataColumn(
      label: Text(l10n.itemsTableColValue),
      numeric: true,
      onSort: (_, __) => onSort(ItemsSort.valueHigh),
    ),
    DataColumn(label: Text(l10n.itemsTableColCondition)),
  ],
  rows: items.map((item) => DataRow(
    onSelectChanged: (_) => onRowTap(item.id),
    cells: [/* name, category, location, value, condition */],
  )).toList(),
)
```

### Anti-Patterns to Avoid

- **Loading dialog left open on exception:** Always wrap import in try/finally to dismiss the dialog before showing snackbar.
- **Asset ID intercept in `onChanged`:** Must intercept in `onSubmitted` only — debounced `updateSearch` runs on `onChanged` and must not be bypassed mid-type.
- **Blocking UI during export:** Export should not show a loading dialog (per CONTEXT.md decision — "fast operation"). Show error snackbar only on failure.
- **Hand-rolling DataTable sort state in widget:** Sort state lives in `ItemsController` (`state.query.sort`). `ItemsTableView` reads sort from props and delegates to `onSort` callback — no local sort state in the widget.
- **Using `XFile.fromData` without verifying share_plus support:** Write to temp file (established pattern in `qr_label_exporter.dart`) rather than risking an unverified overload.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Persistent key-value storage | Custom file I/O or JSON config | `SharedPreferencesAsync` | Already wired in project; handles platform differences |
| File picking | Custom platform channel | `file_picker ^8.0.3` | Cross-platform, already in pubspec |
| OS share sheet | Custom intent/activity | `share_plus ^10.1.4` | Cross-platform, already in pubspec, pattern verified |
| HTTP multipart upload | Manual boundary strings | `dio` `FormData.fromMap` + `MultipartFile` | Already used in `uploadAttachment` |
| DataTable sort indicators | Custom sort icons | Flutter `DataTable` built-in `sortColumnIndex`/`sortAscending` | Built-in renders arrow icons automatically |

**Key insight:** Every infrastructure piece for this phase is already deployed in the codebase. The work is entirely additive — new methods on existing classes and new widgets consuming existing primitives.

---

## Common Pitfalls

### Pitfall 1: Import response field name unknown
**What goes wrong:** `importItems()` tries to read `response.data?['count']` but the backend returns a different key (e.g., `imported`, `itemsAdded`).
**Why it happens:** Backend response shape for `/items/import` is not confirmed in the codebase.
**How to avoid:** Make `importItems` return the raw map, let the screen extract the count with a null-safe fallback. Or check Hoomi backend source before planning.
**Warning signs:** Snackbar always shows "0 items added."

### Pitfall 2: ItemsSearchField missing onSubmitted wiring
**What goes wrong:** User types `#ABC-001` and taps the keyboard submit button — nothing happens because `TextField.onSubmitted` is not connected.
**Why it happens:** The current `ItemsSearchField` has no `onSubmitted` parameter. Only `onChanged` is wired.
**How to avoid:** Add `ValueChanged<String>? onSubmitted` parameter to `ItemsSearchField` and wire it to `TextField.onSubmitted`.
**Warning signs:** Asset ID feature appears to do nothing on submit.

### Pitfall 3: DataTable horizontal overflow on compact screens
**What goes wrong:** Five columns in a `DataTable` overflow the screen width on phones (< 400dp).
**Why it happens:** `DataTable` has no built-in scroll; placing it directly in a `Column` causes overflow.
**How to avoid:** Wrap `ItemsTableView` in `SingleChildScrollView(scrollDirection: Axis.horizontal)`. The outer screen already has vertical scroll via the existing `SingleChildScrollView`.
**Warning signs:** Yellow/black overflow stripe on right edge of table in compact layout.

### Pitfall 4: Loading dialog remains open after navigation or hot-reload
**What goes wrong:** Import dialog not dismissed if the repository throws and the dismiss call is missed.
**Why it happens:** Missing try/finally around the import flow.
**How to avoid:** Always use try/finally: dismiss dialog in finally block, show snackbar in the catch.
**Warning signs:** App appears frozen after a failed import.

### Pitfall 5: viewMode not loaded on first render
**What goes wrong:** App shows grid on first render even though user previously selected table, then flickers to table after async prefs load.
**Why it happens:** `SharedPreferencesAsync` is async; state starts at `ItemsViewMode.grid` before the prefs load.
**How to avoid:** This is acceptable behavior (same as ThemeModeNotifier). Do not block rendering on pref load. The flicker is one frame and acceptable in context.
**Warning signs:** Visible flash on items screen open if user always uses table mode.

---

## Code Examples

### ImportItems — complete flow in screen

```dart
// Source: items_list_screen.dart (to be written, based on existing snackbar + modal patterns)
Future<void> _onImportCsv(BuildContext context) async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
  );
  if (result == null || result.files.single.path == null) return;

  final file = File(result.files.single.path!);
  if (!mounted) return;

  // Show non-dismissible loading dialog
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      content: Row(children: [
        const CircularProgressIndicator(),
        const SizedBox(width: HoomiSpacing.md),
        Text(l10n.itemsImporting),
      ]),
    ),
  );

  try {
    final count = await ref.read(itemsControllerProvider.notifier).importItems(file);
    if (!mounted) return;
    Navigator.of(context).pop(); // dismiss dialog
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsImportSuccess(count))),
    );
    ref.read(itemsControllerProvider.notifier).refresh();
  } catch (_) {
    if (!mounted) return;
    Navigator.of(context).pop(); // dismiss dialog
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsImportError)),
    );
  }
}
```

### ExportItems — complete flow in screen

```dart
// Source: Share.shareXFiles pattern from qr_label_exporter.dart
Future<void> _onExportCsv(BuildContext context) async {
  try {
    final bytes = await ref.read(itemsControllerProvider.notifier).exportItems();
    if (!mounted) return;
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/hoomi-export.csv');
    await file.writeAsBytes(bytes, flush: true);
    await Share.shareXFiles([XFile(file.path)]);
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsExportError)),
    );
  }
}
```

### _ItemsHeader with view mode toggle (inline)

```dart
// Source: items_list_screen.dart _ItemsHeader (extended pattern)
class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({
    required this.title,
    required this.resultCountLabel,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final String title;
  final String resultCountLabel;
  final ItemsViewMode viewMode;
  final ValueChanged<ItemsViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final inactive = theme.colorScheme.onSurfaceVariant;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: HoomiSpacing.xs),
              Text(resultCountLabel,
                style: theme.textTheme.bodyMedium?.copyWith(color: inactive)),
            ],
          ),
        ),
        Tooltip(
          message: l10n.itemsViewToggleGrid,
          child: IconButton(
            icon: Icon(Icons.grid_view,
              color: viewMode == ItemsViewMode.grid ? primary : inactive),
            onPressed: () => onViewModeChanged(ItemsViewMode.grid),
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Tooltip(
          message: l10n.itemsViewToggleTable,
          child: IconButton(
            icon: Icon(Icons.table_rows,
              color: viewMode == ItemsViewMode.table ? primary : inactive),
            onPressed: () => onViewModeChanged(ItemsViewMode.table),
          ),
        ),
      ],
    );
  }
}
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `SharedPreferences` sync API | `SharedPreferencesAsync` | shared_preferences 2.3.x | All new prefs use async variant — no deprecation warnings |
| `XFile(path)` from temp file | `XFile.fromData(bytes)` (if supported) | share_plus 10.x | May avoid temp file write; verify at implementation |
| `DataTable` column width via `ColumnWidth` | `DataColumn` with `ConstrainedBox` or `SizedBox` wrapper in label | Flutter SDK | `DataColumn` has no direct flex; use `SizedBox` in label to constrain |

**Deprecated/outdated:**
- `SharedPreferences` (sync): Use `SharedPreferencesAsync` — the project already uses `SharedPreferencesAsync()` in `server_config_provider.dart`.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `POST /api/v1/items/import` accepts multipart `file` field and returns `{"count": N}` | Standard Stack / Code Examples | Snackbar count wrong or request fails; adjust field names at implementation |
| A2 | `GET /api/v1/items/export` returns CSV bytes directly | Standard Stack / Code Examples | May return a download URL instead; export flow needs adjustment |
| A3 | Asset ID lookup endpoint is `GET /api/v1/items?assetId=<id>` or similar query param | Code Examples | Wrong endpoint → 404 or empty results; confirm in backend source |
| A4 | `XFile.fromData(bytes)` works cross-platform in share_plus 10.1.4 | Code Examples | Fallback to temp file path (already established in qr_label_exporter.dart) |
| A5 | `DataColumn` sort cycling (tap once = asc, tap again = desc) integrates cleanly with existing `ItemsSort` enum | Architecture Patterns | May need a local `_sortAscending` bool in `ItemsTableView` to track direction independently of controller |

---

## Open Questions

1. **Asset ID backend endpoint**
   - What we know: `assetId` field exists in `ItemSummary` and `ItemDetail` models (verified at lines 35, 121, 385 of `item_models.dart`)
   - What's unclear: Whether there is a dedicated `GET /api/v1/items/asset/{id}` endpoint or whether we must use `GET /api/v1/items?assetId={id}` (standard list query with a filter)
   - Recommendation: Check Hoomi backend source or API docs before implementing `getItemByAssetId`. If only list query is available, return the first result.

2. **Import response envelope**
   - What we know: `/api/v1/items/import` endpoint is referenced in CONTEXT.md and ROADMAP.md
   - What's unclear: Response JSON shape (count field name, error format)
   - Recommendation: Treat count as optional (`?? 0`), show the snackbar regardless. Adjust at implementation if backend returns a different structure.

3. **DataTable column flex/width**
   - What we know: `DataTable` does not support percentage-based column widths natively; the UI-SPEC specifies flex ratios (3:2:2:1:1)
   - What's unclear: Best approach — `IntrinsicWidth` wrapper, `ConstrainedBox` in label, or `SingleChildScrollView` accepting overflow
   - Recommendation: Use `SizedBox(width: X)` in each `DataColumn.label` for fixed widths derived from the flex ratios and a reasonable table width. Wrap the whole `DataTable` in `SingleChildScrollView(scrollDirection: Axis.horizontal)` to handle narrow screens.

---

## Environment Availability

Step 2.6: SKIPPED (no new external dependencies — all packages already in pubspec.yaml and installed).

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (SDK) |
| Config file | none (standard Flutter test runner) |
| Quick run command | `flutter test test/features/items/ --no-pub` |
| Full suite command | `flutter test --no-pub && flutter analyze --no-fatal-infos` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| ITEM-04 | Table view renders with correct columns | widget | `flutter test test/features/items/items_table_view_test.dart -x` | ❌ Wave 0 |
| ITEM-04 | View mode toggle persists to SharedPreferences | unit | `flutter test test/features/items/items_controller_test.dart -x` | ❌ Wave 0 |
| ITEM-02 | `importItems` calls POST /items/import with multipart | unit | `flutter test test/features/items/items_repository_test.dart -x` | ❌ Wave 0 |
| ITEM-02 | `exportItems` calls GET /items/export, returns bytes | unit | `flutter test test/features/items/items_repository_test.dart -x` | ❌ Wave 0 |
| ITEM-04 | Asset ID `#` prefix routes to item detail | widget | `flutter test test/features/items/items_list_screen_test.dart -x` | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter analyze --no-fatal-infos`
- **Per wave merge:** `flutter test test/features/items/ --no-pub`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/items/items_table_view_test.dart` — covers ITEM-04 table widget
- [ ] `test/features/items/items_controller_test.dart` — covers view mode persistence (ITEM-04)
- [ ] `test/features/items/items_repository_test.dart` — covers import/export methods (ITEM-02)
- [ ] `test/features/items/items_list_screen_test.dart` — covers asset ID routing (ITEM-04)

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | — |
| V3 Session Management | no | — |
| V4 Access Control | no | Server enforces; client passes auth token via existing Dio interceptor |
| V5 Input Validation | yes | Strip `#` prefix safely; no SQL injection risk (all via Dio to server) |
| V6 Cryptography | no | — |

### Known Threat Patterns for this stack

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Malicious CSV file import | Tampering | Server-side validation; client only passes bytes — no parsing on client |
| Exported CSV containing sensitive inventory data | Information Disclosure | Export via OS share sheet — user controls destination; no logging of file content |
| Path traversal in temp file for export | Tampering | Use `getTemporaryDirectory()` + safe filename (no user input in filename) |

---

## Sources

### Primary (HIGH confidence)
- Codebase: `lib/features/items/data/items_controller.dart` — ItemsState pattern, copyWith, existing fields
- Codebase: `lib/features/items/data/items_repository.dart` — `_guard` pattern, existing endpoints, `ResponseType.bytes` usage
- Codebase: `lib/features/items/ui/items_list_screen.dart` — `_ItemsHeader` structure, `showModalBottomSheet` pattern
- Codebase: `lib/features/items/ui/widgets/items_search_field.dart` — exact current parameters
- Codebase: `lib/features/settings/data/theme_mode_notifier.dart` — SharedPreferencesAsync persistence pattern
- Codebase: `lib/features/scanner/ui/qr_label/qr_label_exporter.dart` — `Share.shareXFiles` verified pattern
- Codebase: `lib/features/items/ui/widgets/attachment_source_sheet.dart` — `FilePicker.platform.pickFiles` verified pattern
- Codebase: `lib/core/env.dart` — SharedPreferences key naming convention
- Codebase: `pubspec.yaml` — all package versions confirmed

### Secondary (MEDIUM confidence)
- CONTEXT.md — all locked decisions (user-verified)
- UI-SPEC.md — component inventory, interaction contracts, copywriting (approved)

### Tertiary (LOW confidence — marked ASSUMED)
- A1–A5 in Assumptions Log above

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — all patterns traced to existing codebase implementations
- API endpoints (import/export/assetId): LOW — endpoint paths assumed from CONTEXT.md descriptions, not confirmed in backend source
- Pitfalls: HIGH — traced from actual widget and controller code

**Research date:** 2026-05-15
**Valid until:** 2026-06-15 (stable Flutter/package stack)
