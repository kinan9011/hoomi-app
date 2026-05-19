# Phase 15: Items List — Table View and Import/Export - Pattern Map

**Mapped:** 2026-05-15
**Files analyzed:** 8
**Analogs found:** 8 / 8

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/items/data/items_repository.dart` | repository | CRUD + file-I/O | self (existing methods) | exact |
| `lib/features/items/data/items_controller.dart` | controller/state | CRUD + request-response | self (existing fields/actions) | exact |
| `lib/core/env.dart` | config | — | self (existing keys) | exact |
| `lib/features/items/ui/items_list_screen.dart` | screen | request-response | self (existing structure) | exact |
| `lib/features/items/ui/widgets/items_search_field.dart` | widget | request-response | self (existing params) | exact |
| `lib/features/items/ui/widgets/items_table_view.dart` | widget (NEW) | request-response | `lib/features/items/ui/widgets/items_results_grid.dart` | role-match |
| `lib/features/items/ui/widgets/items_search_tips_sheet.dart` | widget (NEW) | request-response | `lib/features/items/ui/widgets/items_filter_sheet.dart` | role-match |
| `lib/l10n/app_en.arb` | localization | — | self (existing keys) | exact |

---

## Pattern Assignments

### `lib/features/items/data/items_repository.dart` (repository, file-I/O + CRUD)

**Analog:** self — `lib/features/items/data/items_repository.dart`

**Imports pattern** (lines 1–6):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/item_models.dart';
```
Add `dart:io` and `dart:typed_data` for the new methods:
```dart
import 'dart:io';
import 'dart:typed_data';
```

**_guard pattern** (lines 309–320) — copy verbatim for all new methods:
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) {
      throw mapped;
    }
    throw ApiErrorMapper.map(error);
  }
}
```

**Multipart upload pattern** (lines 129–149) — analog for `importItems`:
```dart
Future<ItemDetail> uploadAttachment(
  String itemId,
  ItemMediaUploadDraft draft,
) async {
  final multipartFile = draft.bytes != null
      ? MultipartFile.fromBytes(draft.bytes!, filename: draft.name)
      : await MultipartFile.fromFile(draft.filePath, filename: draft.name);

  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/items/$itemId/attachments',
      data: FormData.fromMap({
        'file': multipartFile,
        'name': draft.name,
        'type': draft.type,
        'primary': draft.primary.toString(),
      }),
    ),
  );
  return ItemDetail.fromJson(response.data ?? const {});
}
```

**ResponseType.bytes pattern** (lines 297–307) — analog for `exportItems`:
```dart
Future<Response<List<int>>> downloadAttachment(
  String itemId,
  String attachmentId,
) {
  return _guard(
    () => _dio.get<List<int>>(
      '/api/v1/items/$itemId/attachments/$attachmentId',
      options: Options(responseType: ResponseType.bytes),
    ),
  );
}
```

**New methods to add** (place after `downloadAttachment`, before `_guard`):
```dart
// Phase 15: Import / Export / Asset ID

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

Future<ItemSummary?> getItemByAssetId(String assetId) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/items',
      queryParameters: {'assetId': assetId, 'pageSize': 1},
    ),
  );
  final page = ItemsPage.fromJson(response.data ?? const {});
  return page.items.isNotEmpty ? page.items.first : null;
}
```

---

### `lib/features/items/data/items_controller.dart` (controller + state, request-response)

**Analog:** self — `lib/features/items/data/items_controller.dart`

**Enum pattern** (lines 8–9) — add `ItemsViewMode` enum at the top of the file, alongside `ItemsStatus` and `BulkEditStatus`:
```dart
enum ItemsStatus { initial, loading, loaded, empty, failure }
enum BulkEditStatus { idle, submitting, success, partialSuccess, failure }
// ADD:
enum ItemsViewMode { grid, table }
```

**ItemsState constructor + initial pattern** (lines 12–40) — add `viewMode` field following the exact field + `copyWith` + `.initial()` pattern:
```dart
// In ItemsState constructor:
const ItemsState({
  // ... all existing fields ...
  required this.viewMode,  // ADD
});

// In ItemsState.initial():
const ItemsState.initial()
  : // ... all existing ...
    viewMode = ItemsViewMode.grid;  // ADD

final ItemsViewMode viewMode;  // ADD field declaration

// In copyWith():
ItemsState copyWith({
  // ... all existing params ...
  ItemsViewMode? viewMode,  // ADD
}) {
  return ItemsState(
    // ... all existing ...
    viewMode: viewMode ?? this.viewMode,  // ADD
  );
}
```

**SharedPreferences persistence pattern** — follow `ThemeModeNotifier` from `lib/features/settings/data/theme_mode_notifier.dart` lines 29–54:
```dart
// In ThemeModeNotifier (analog):
Future<void> load() async {
  try {
    final stored = await _prefs.getString(Env.themeModeKey);
    state = _parseThemeMode(stored);
  } catch (_) {
    // Keep default on error — do NOT crash.
  }
}

Future<void> setThemeMode(ThemeMode mode) async {
  await _prefs.setString(Env.themeModeKey, _serializeThemeMode(mode));
  state = mode;
}
```
Apply to `ItemsController` using `SharedPreferencesAsync` directly (no `ServerPreferencesStore` abstraction needed — simpler):
```dart
// ADD to ItemsController:
Future<void> _loadViewMode() async {
  try {
    final prefs = SharedPreferencesAsync();
    final stored = await prefs.getString(Env.itemsViewModeKey);
    if (stored == 'table') {
      state = state.copyWith(viewMode: ItemsViewMode.table);
    }
  } catch (_) {
    // keep default grid
  }
}

Future<void> setViewMode(ItemsViewMode mode) async {
  state = state.copyWith(viewMode: mode);
  final prefs = SharedPreferencesAsync();
  await prefs.setString(Env.itemsViewModeKey, mode.name);
}
```

**Provider init pattern** (lines 107–111) — call `_loadViewMode()` alongside `load()`:
```dart
final itemsControllerProvider =
    StateNotifierProvider<ItemsController, ItemsState>((ref) {
      return ItemsController(repository: ref.read(itemsRepositoryProvider))
        ..load()
        .._loadViewMode();  // ADD
    });
```

**Import/export delegation methods** — controller wraps repository, same as `applyBulkEdit` pattern (lines 295–348):
```dart
Future<int> importItems(File csvFile) =>
    _repository.importItems(csvFile);

Future<Uint8List> exportItems() =>
    _repository.exportItems();

Future<ItemSummary?> lookupByAssetId(String assetId) =>
    _repository.getItemByAssetId(assetId);
```

**New imports needed:**
```dart
import 'dart:io';
import 'dart:typed_data';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/env.dart';
import '../models/item_models.dart';  // already present
```

---

### `lib/core/env.dart` (config)

**Analog:** self — `lib/core/env.dart`

**Key naming pattern** (lines 22–33) — all keys are `static const String`, snake_case string value, with doc comment:
```dart
/// SharedPreferences key for the user's preferred theme mode.
/// Values: 'light', 'dark', 'system' (default when absent).
static const String themeModeKey = 'theme_mode';

/// SharedPreferences key for the user's preferred app locale.
/// Values: 'en', 'ar' (null/absent = device default).
static const String appLocaleKey = 'app_locale';
```
Add after `notificationsEnabledKey`:
```dart
/// SharedPreferences key for the items list view mode preference.
/// Values: 'grid' (default when absent), 'table'.
static const String itemsViewModeKey = 'items_view_mode';
```

---

### `lib/features/items/ui/items_list_screen.dart` (screen, request-response)

**Analog:** self — `lib/features/items/ui/items_list_screen.dart`

**showModalBottomSheet pattern** (lines 263–296) — exact shape for all new bottom sheets:
```dart
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (context) => const ItemsSearchTipsSheet(),
);
```

**SnackBar pattern** (lines 255–259):
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.itemsTaxonomyFiltersUpdated)),
);
```

**_ItemsHeader widget** (lines 313–337) — current structure (Column + 2 Text); modify to Row + expand Column + add two IconButtons:
```dart
class _ItemsHeader extends StatelessWidget {
  const _ItemsHeader({
    required this.title,
    required this.resultCountLabel,
    // ADD:
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final String title;
  final String resultCountLabel;
  final ItemsViewMode viewMode;                    // ADD
  final ValueChanged<ItemsViewMode> onViewModeChanged;  // ADD

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final inactive = theme.colorScheme.onSurfaceVariant;

    return Row(                  // was Column — change to Row
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                resultCountLabel,
                style: theme.textTheme.bodyMedium?.copyWith(color: inactive),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.grid_view,
            color: viewMode == ItemsViewMode.grid ? primary : inactive),
          tooltip: l10n.itemsViewToggleGrid,
          onPressed: () => onViewModeChanged(ItemsViewMode.grid),
        ),
        IconButton(
          icon: Icon(Icons.table_rows,
            color: viewMode == ItemsViewMode.table ? primary : inactive),
          tooltip: l10n.itemsViewToggleTable,
          onPressed: () => onViewModeChanged(ItemsViewMode.table),
        ),
      ],
    );
  }
}
```

**_ItemsHeader call site** (line 121–127) — add viewMode props:
```dart
_ItemsHeader(
  title: l10n.itemsInventoryTitle,
  resultCountLabel: l10n.itemsShownCount(state.shownCount, state.total),
  viewMode: state.viewMode,               // ADD
  onViewModeChanged: controller.setViewMode, // ADD
),
```

**Grid/table switch** (lines 167–186) — replace `ItemsResultsGrid` with conditional:
```dart
if (state.status == ItemsStatus.empty)
  EmptyStateView(/* unchanged */)
else if (state.viewMode == ItemsViewMode.table)
  ItemsTableView(
    items: state.items,
    sort: state.query.sort,
    onSort: controller.applySort,
    onRowTap: (itemId) => context.go(AppRoutes.itemDetail(itemId)),
  )
else
  ItemsResultsGrid(/* unchanged */),
```

**AppBar with overflow menu** — the screen currently has no `AppBar`. Add one to the `Scaffold`:
```dart
return Scaffold(
  appBar: AppBar(
    title: Text(l10n.itemsInventoryTitle),
    actions: [
      PopupMenuButton<_AppBarAction>(
        icon: const Icon(Icons.more_vert),
        onSelected: (action) {
          switch (action) {
            case _AppBarAction.importCsv:
              _onImportCsv(context);
            case _AppBarAction.exportCsv:
              _onExportCsv(context);
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: _AppBarAction.importCsv,
            child: Text(l10n.itemsImportCsv),
          ),
          PopupMenuItem(
            value: _AppBarAction.exportCsv,
            child: Text(l10n.itemsExportCsv),
          ),
        ],
      ),
    ],
  ),
  body: SafeArea(/* ... existing ... */),
);
```
Add private enum near top of state class:
```dart
enum _AppBarAction { importCsv, exportCsv }
```

**Import flow method** — follows FilePicker pattern from `attachment_source_sheet.dart` line 97–105, loading dialog from RESEARCH.md:
```dart
Future<void> _onImportCsv(BuildContext context) async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
  );
  if (result == null || result.files.single.path == null) return;
  final file = File(result.files.single.path!);
  if (!mounted) return;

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
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsImportSuccess(count))),
    );
    ref.read(itemsControllerProvider.notifier).refresh();
  } catch (_) {
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsImportError)),
    );
  }
}
```

**Export flow method** — follows `QrLabelExporter.share` from `qr_label_exporter.dart` lines 53–62:
```dart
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

**Asset ID submit handler:**
```dart
Future<void> _onSearchSubmitted(String value) async {
  if (!value.startsWith('#')) return;
  final assetId = value.substring(1).trim();
  final item = await ref.read(itemsControllerProvider.notifier).lookupByAssetId(assetId);
  if (!mounted) return;
  if (item != null) {
    context.go(AppRoutes.itemDetail(item.id));
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsAssetIdNotFound(assetId))),
    );
    _searchController.clear();
  }
}
```

**New imports needed for the screen:**
```dart
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
```

---

### `lib/features/items/ui/widgets/items_search_field.dart` (widget, request-response)

**Analog:** self — `lib/features/items/ui/widgets/items_search_field.dart`

**Constructor params pattern** (lines 7–18) — all required named params. Add two optional params:
```dart
class ItemsSearchField extends StatelessWidget {
  const ItemsSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.filterTooltip,
    required this.sortTooltip,
    required this.onChanged,
    required this.onFilterTap,
    required this.onSortSelected,
    required this.selectedSort,
    this.onInfoTap,      // ADD — optional
    this.onSubmitted,    // ADD — optional
  });

  // ... existing fields ...
  final VoidCallback? onInfoTap;             // ADD
  final ValueChanged<String>? onSubmitted;   // ADD
```

**TextField wiring** (line 39) — add `onSubmitted`:
```dart
child: TextField(
  controller: controller,
  onChanged: onChanged,
  onSubmitted: onSubmitted,   // ADD
  decoration: InputDecoration(
    hintText: hintText,
    prefixIcon: const Icon(Icons.search),
    suffixIcon: /* existing clear button or new info icon — see below */,
  ),
),
```

**suffixIcon logic** — currently shows clear button when text non-empty (lines 43–52). Extend to also show info icon when text is empty and `onInfoTap` is provided:
```dart
suffixIcon: controller.text.isNotEmpty
    ? IconButton(
        tooltip: l10n.itemsClearSearch,
        onPressed: () { controller.clear(); onChanged(''); },
        icon: const Icon(Icons.close),
      )
    : onInfoTap != null
        ? IconButton(
            tooltip: l10n.itemsSearchTipsTooltip,
            onPressed: onInfoTap,
            icon: const Icon(Icons.info_outline),
          )
        : null,
```

**Call site in `items_list_screen.dart`** (lines 129–138) — add two new named args:
```dart
ItemsSearchField(
  controller: _searchController,
  hintText: l10n.itemsSearchHint,
  filterTooltip: l10n.itemsFilterTooltip,
  sortTooltip: l10n.itemsSortTooltip,
  onChanged: controller.updateSearch,
  onFilterTap: () => _showFilterSheet(context),
  onSortSelected: controller.applySort,
  selectedSort: state.query.sort,
  onInfoTap: () => _showSearchTipsSheet(context),   // ADD
  onSubmitted: _onSearchSubmitted,                   // ADD
),
```

---

### `lib/features/items/ui/widgets/items_table_view.dart` (NEW widget, request-response)

**Analog:** `lib/features/items/ui/widgets/items_results_grid.dart` (role-match — grid view of same data)

**Widget structure pattern** — stateless widget, receives items + sort state + callbacks, no internal state:
```dart
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemsTableView extends StatelessWidget {
  const ItemsTableView({
    super.key,
    required this.items,
    required this.sort,
    required this.onSort,
    required this.onRowTap,
  });

  final List<ItemSummary> items;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSort;
  final ValueChanged<String> onRowTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Determine sortColumnIndex and sortAscending from current sort
    final (sortColumnIndex, sortAscending) = switch (sort) {
      ItemsSort.name      => (0, true),
      ItemsSort.valueHigh => (3, false),
      ItemsSort.valueLow  => (3, true),
      _                   => (null, true),
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        sortColumnIndex: sortColumnIndex,
        sortAscending: sortAscending,
        columns: [
          DataColumn(
            label: Text(l10n.itemsTableColName),
            onSort: (_, __) => onSort(
              sort == ItemsSort.name ? ItemsSort.newest : ItemsSort.name,
            ),
          ),
          DataColumn(label: Text(l10n.itemsTableColCategory)),
          DataColumn(label: Text(l10n.itemsTableColLocation)),
          DataColumn(
            label: Text(l10n.itemsTableColValue),
            numeric: true,
            onSort: (_, __) => onSort(
              sort == ItemsSort.valueHigh ? ItemsSort.valueLow : ItemsSort.valueHigh,
            ),
          ),
          DataColumn(label: Text(l10n.itemsTableColCondition)),
        ],
        rows: items.map((item) {
          return DataRow(
            onSelectChanged: (_) => onRowTap(item.id),
            cells: [
              DataCell(Text(item.name, overflow: TextOverflow.ellipsis)),
              DataCell(Text(item.category ?? '—')),
              DataCell(Text(item.locationName ?? '—')),
              DataCell(Text(
                item.insuranceValue != null
                    ? item.insuranceValue!.toStringAsFixed(2)
                    : item.purchasePrice != null
                        ? item.purchasePrice!.toStringAsFixed(2)
                        : '—',
              )),
              DataCell(Text(item.condition ?? '—')),
            ],
          );
        }).toList(),
      ),
    );
  }
}
```

**Note on ItemSummary fields:** Verify exact field names for `category`, `locationName`, `insuranceValue`, `purchasePrice`, `condition` against `lib/features/items/models/item_models.dart` before writing — use nullable access with `?? '—'` fallback as shown.

---

### `lib/features/items/ui/widgets/items_search_tips_sheet.dart` (NEW widget, request-response)

**Analog:** `lib/features/items/ui/widgets/items_filter_sheet.dart` + `lib/features/items/ui/widgets/attachment_source_sheet.dart`

**showModalBottomSheet invocation pattern** — from `items_list_screen.dart` lines 263–296:
```dart
Future<void> _showSearchTipsSheet(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (context) => const ItemsSearchTipsSheet(),
  );
}
```

**Sheet content structure** — follows `attachment_source_sheet.dart` lines 138–192 (drag handle + padding + Column):
```dart
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class ItemsSearchTipsSheet extends StatelessWidget {
  const ItemsSearchTipsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        0,
        HoomiSpacing.sm,
        0,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle — same as attachment_source_sheet.dart lines 149–158
          Center(
            child: Container(
              width: 32,
              height: 4,
              margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.itemsSearchTipsTitle, style: theme.textTheme.titleLarge),
                const SizedBox(height: HoomiSpacing.md),
                _TipRow(icon: Icons.tag, label: l10n.itemsSearchTipAssetId),
                _TipRow(icon: Icons.search, label: l10n.itemsSearchTipName),
                _TipRow(icon: Icons.category_outlined, label: l10n.itemsSearchTipCategory),
                const SizedBox(height: HoomiSpacing.md),
                Text(l10n.itemsSearchTipAssetIdDetail,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    )),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  const _TipRow({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
```

---

### `lib/l10n/app_en.arb` (localization)

**Analog:** self — `lib/l10n/app_en.arb`

**Key naming convention** — camelCase, feature-prefixed (`items`), `@key` descriptor after each key. Parameterized strings use `{placeholders}` with `"placeholders"` block in `@key`.

**Pattern for simple string:**
```json
"itemsImportCsv": "Import CSV",
"@itemsImportCsv": {
  "description": "AppBar overflow menu item to import items from a CSV file"
},
```

**Pattern for parameterized string** (see `itemsShownCount` in existing ARB for reference):
```json
"itemsImportSuccess": "Imported {count} items",
"@itemsImportSuccess": {
  "description": "Snackbar message after successful CSV import",
  "placeholders": {
    "count": { "type": "int" }
  }
},
"itemsAssetIdNotFound": "No item found with asset ID #{assetId}",
"@itemsAssetIdNotFound": {
  "description": "Snackbar when asset ID lookup returns no result",
  "placeholders": {
    "assetId": { "type": "String" }
  }
},
```

**New keys to add (17 total):**
```
itemsImportCsv            — "Import CSV"
itemsExportCsv            — "Export CSV"
itemsImporting            — "Importing…"
itemsImportSuccess        — "Imported {count} items"  [int placeholder]
itemsImportError          — "Could not import CSV. Check the file format and try again."
itemsExportError          — "Could not export items. Try again."
itemsAssetIdNotFound      — "No item found with asset ID #{assetId}"  [String placeholder]
itemsViewToggleGrid       — "Grid view"
itemsViewToggleTable      — "Table view"
itemsSearchTipsTooltip    — "Search tips"
itemsSearchTipsTitle      — "Search tips"
itemsSearchTipName        — "Search by item name"
itemsSearchTipCategory    — "Search by category"
itemsSearchTipAssetId     — "Use # to find by asset ID (e.g. #ABC-001)"
itemsSearchTipAssetIdDetail — "Type #ABC-001 and press Enter to go directly to an item."
itemsTableColName         — "Name"
itemsTableColCategory     — "Category"
itemsTableColLocation     — "Location"
itemsTableColValue        — "Value"
itemsTableColCondition    — "Condition"
```
Mirror all keys in `lib/l10n/app_ar.arb` with Arabic translations.

---

## Shared Patterns

### showModalBottomSheet
**Source:** `lib/features/items/ui/items_list_screen.dart` lines 263–296
**Apply to:** `_showSearchTipsSheet` in `items_list_screen.dart`; `ItemsSearchTipsSheet` content structure
```dart
await showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (context) => const ItemsSearchTipsSheet(),
);
```

### SnackBar feedback
**Source:** `lib/features/items/ui/items_list_screen.dart` lines 255–259
**Apply to:** all snackbars in `_onImportCsv`, `_onExportCsv`, `_onSearchSubmitted`
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.someKey)),
);
```

### _guard repository wrapper
**Source:** `lib/features/items/data/items_repository.dart` lines 309–320
**Apply to:** `importItems`, `exportItems`, `getItemByAssetId`
All three new repository methods must call `_guard(...)` with the same try/catch/rethrow structure.

### SharedPreferencesAsync persistence
**Source:** `lib/features/settings/data/theme_mode_notifier.dart` lines 29–54
**Apply to:** `_loadViewMode()` and `setViewMode()` in `ItemsController`
Pattern: load in init (call from provider `..`), persist on change, swallow errors in load.

### try/finally loading dialog dismiss
**Source:** RESEARCH.md Anti-Patterns section (enforced by Pitfall 4)
**Apply to:** `_onImportCsv` in `items_list_screen.dart`
```dart
// WRONG — dialog stays open on throw:
final count = await controller.importItems(file);
Navigator.of(context).pop();

// CORRECT:
try {
  final count = await controller.importItems(file);
  if (!mounted) return;
  Navigator.of(context).pop();
  // show success snackbar
} catch (_) {
  if (!mounted) return;
  Navigator.of(context).pop();
  // show error snackbar
}
```

### mounted guard after async
**Source:** `lib/features/items/ui/items_list_screen.dart` lines 234–259 (`_handleStaleFilters` postFrameCallback)
**Apply to:** all async methods in `_ItemsListScreenState` that touch `context` after `await`
```dart
if (!mounted) return;
```

### Share.shareXFiles via temp file
**Source:** `lib/features/scanner/ui/qr_label/qr_label_exporter.dart` lines 53–62
**Apply to:** `_onExportCsv` in `items_list_screen.dart`
```dart
final directory = await getTemporaryDirectory();
final file = File('${directory.path}/hoomi-export.csv');
await file.writeAsBytes(bytes, flush: true);
await Share.shareXFiles([XFile(file.path)]);
```

### FilePicker.platform.pickFiles
**Source:** `lib/features/items/ui/widgets/attachment_source_sheet.dart` lines 97–105
**Apply to:** `_onImportCsv` in `items_list_screen.dart`
```dart
final result = await FilePicker.platform.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['csv'],
);
if (result == null || result.files.isEmpty) return;
final file = File(result.files.single.path!);
```

---

## No Analog Found

All files have close analogs within the codebase. No fallback to RESEARCH.md-only patterns required.

---

## Metadata

**Analog search scope:** `lib/features/items/`, `lib/features/settings/`, `lib/features/scanner/`, `lib/core/`, `lib/l10n/`
**Files scanned:** 8 analog files read in full
**Pattern extraction date:** 2026-05-15
