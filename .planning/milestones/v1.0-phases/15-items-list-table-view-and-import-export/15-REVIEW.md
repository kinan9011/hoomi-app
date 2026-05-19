---
phase: 15-items-list-table-view-and-import-export
reviewed: 2026-05-15T11:30:00Z
depth: standard
files_reviewed: 7
files_reviewed_list:
  - lib/core/env.dart
  - lib/features/items/data/items_repository.dart
  - lib/features/items/data/items_controller.dart
  - lib/features/items/ui/widgets/items_table_view.dart
  - lib/features/items/ui/widgets/items_search_tips_sheet.dart
  - lib/features/items/ui/widgets/items_search_field.dart
  - lib/features/items/ui/items_list_screen.dart
findings:
  critical: 2
  warning: 4
  info: 2
  total: 8
status: issues_found
---

# Phase 15: Code Review Report

**Reviewed:** 2026-05-15T11:30:00Z
**Depth:** standard
**Files Reviewed:** 7
**Status:** issues_found

## Summary

Phase 15 adds table view mode, CSV import/export, asset-ID shortcut, and search tips to the items list screen. The data layer and widget layer are clean. The critical defects are both in `items_list_screen.dart`: a BuildContext used after an async gap without a mount guard, and a temporary export file that is never cleaned up and will grow unboundedly. Four warnings cover a sort-toggle logic inconsistency, a SharedPreferences instance allocation pattern, an empty `assetId` that is silently accepted, and a scroll-axis conflict. Two info items cover minor quality issues.

---

## Critical Issues

### CR-01: BuildContext used after async gap without mount guard in `_onSearchSubmitted`

**File:** `lib/features/items/ui/items_list_screen.dart:374`

**Issue:** `AppLocalizations.of(context)!` is called on line 374 **before** the `await` on line 376, then `context` is used again on lines 381 and 383 **after** the await — but the only `!mounted` guard is on line 379, which is **after** the await. The `l10n` capture itself is safe (it's pre-await), but `context.go(...)` on line 381 and `ScaffoldMessenger.of(context)` on line 383 both follow the await with no additional guard between them. More importantly, the `!mounted` check on line 379 returns early only for the success path (`item != null`). If `item` is null the guard fires, but if `item` is not null the code falls through to `context.go(...)` on line 381 **without** re-checking `mounted` after the guard — the guard applies to both branches, so this is actually safe. However, there is a deeper problem: `_onSearchSubmitted` receives a `String value` but **captures `context` from the outer widget scope** (line 374), not from a parameter. This method is passed as `onSubmitted` to `ItemsSearchField`, which calls it from a `TextField` callback. The `TextField.onSubmitted` fires synchronously in the same frame, but the capture of `context` at line 374 happens inside the `async` method body, which may execute on any microtask. The real defect is: **the `l10n` object is captured from `context` at line 374, which is before any `mounted` check**. If the widget is already unmounted when `_onSearchSubmitted` fires (e.g. widget tree torn down mid-debounce), `AppLocalizations.of(context)!` force-unwraps on a stale context and will throw a `Null check operator used on a null value` at runtime.

```dart
// CURRENT (line 371-387)
Future<void> _onSearchSubmitted(String value) async {
  if (!value.startsWith('#')) return;
  final assetId = value.substring(1).trim();
  final l10n = AppLocalizations.of(context)!;   // ← force-unwrap before mounted check
  final item = await ref.read(itemsControllerProvider.notifier).lookupByAssetId(assetId);
  if (!mounted) return;
  ...
}

// FIX: guard mount before accessing context, then re-capture after await
Future<void> _onSearchSubmitted(String value) async {
  if (!value.startsWith('#')) return;
  if (!mounted) return;
  final assetId = value.substring(1).trim();
  if (assetId.isEmpty) return;               // also guards CR-02
  final l10n = AppLocalizations.of(context)!;
  final item = await ref.read(itemsControllerProvider.notifier).lookupByAssetId(assetId);
  if (!mounted) return;
  if (item != null) {
    context.go(AppRoutes.itemDetail(item.id));
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsAssetIdNotFound(assetId))),
    );
  }
}
```

---

### CR-02: Temporary export file grows unboundedly — never deleted

**File:** `lib/features/items/ui/items_list_screen.dart:442-445`

**Issue:** `_onExportCsv` writes bytes to `${dir.path}/hoomi-export.csv` and never deletes or overwrites with a unique name. Each export **overwrites the same path** (so storage doesn't grow from repeated exports), but the file is **never deleted** after `Share.shareXFiles` completes. On iOS and Android the temporary directory is periodically purged by the OS, but on desktop (Linux/macOS/Windows) — where this app can run per the context — `getTemporaryDirectory()` returns a user-space temp dir that is never automatically cleaned. A single export of a large inventory could leave a multi-megabyte CSV on disk indefinitely. Additionally, `Share.shareXFiles` is awaited but `writeAsBytes` completes before the share sheet is shown; if the share sheet is dismissed or the share fails the file still persists.

```dart
// FIX: delete the file after sharing (best-effort)
Future<void> _onExportCsv(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  File? exportFile;
  try {
    final bytes = await ref.read(itemsControllerProvider.notifier).exportItems();
    if (!mounted) return;
    final dir = await getTemporaryDirectory();
    exportFile = File('${dir.path}/hoomi-export.csv');
    await exportFile.writeAsBytes(bytes, flush: true);
    await Share.shareXFiles([XFile(exportFile.path)]);
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsExportError)),
    );
  } finally {
    // Best-effort cleanup; ignore errors (file may not exist if writeAsBytes failed)
    try { await exportFile?.delete(); } catch (_) {}
  }
}
```

---

## Warnings

### WR-01: Sort toggle for Name column is one-directional — ascending only, no descending toggle

**File:** `lib/features/items/ui/widgets/items_table_view.dart:50-52`

**Issue:** The Name column `onSort` callback toggles between `ItemsSort.name` (ascending) and `ItemsSort.newest` (date-descending). There is no `ItemsSort.nameDesc` in the model, so this is a model constraint — but the consequence is that tapping the Name column header when already sorted by name **removes** the sort rather than reversing it. The `sortAscending` prop is hardcoded to `true` for `ItemsSort.name` (line 30), so the DataTable arrow always points up. The user sees a sort indicator but tapping it does not invert the arrow as standard DataTable UX implies. This is misleading UX that could be considered a logic bug: the widget promises bidirectional sort (DataTable renders an arrow that implies toggle) but delivers unidirectional.

**Fix:** Either document/comment the intentional one-way toggle explicitly, or — if the model supports it — add `ItemsSort.nameDesc`. At minimum, set `onSort: null` for the Name column if descending is not supported, removing the false affordance. As a pragmatic fix without model changes:

```dart
DataColumn(
  label: Text(l10n.itemsTableColName),
  // Name sort is ascending-only; no nameDesc in ItemsSort.
  // Set onSort: null so DataTable does not show a clickable sort arrow
  // when name sort is already active and toggling would mislead.
  onSort: sort == ItemsSort.name ? null : (col, asc) => onSort(ItemsSort.name),
),
```

---

### WR-02: `SharedPreferencesAsync` instantiated per-call instead of a stable instance

**File:** `lib/features/items/data/items_controller.dart:374,386`

**Issue:** `SharedPreferencesAsync()` is constructed twice — once in `_loadViewMode` (line 374) and once in `setViewMode` (line 386). `SharedPreferencesAsync` is documented as a lightweight façade, but constructing a new instance per call bypasses any internal caching the implementation may perform and creates unnecessary object churn. More importantly, if the project ever migrates to a mocked or injected `SharedPreferences` for testing, these inline constructions are not injectable and cannot be overridden. The existing codebase uses `SharedPreferencesAsync` the same way elsewhere (per SUMMARY notes), so this matches the project pattern — but it is a quality debt that will inhibit testability.

**Fix:** Accept a `SharedPreferencesAsync` (or its interface) via constructor injection, consistent with how `ItemsRepository` accepts `Dio`:

```dart
class ItemsController extends StateNotifier<ItemsState> {
  ItemsController({
    required ItemsRepository repository,
    SharedPreferencesAsync? prefs,
  }) : _repository = repository,
       _prefs = prefs ?? SharedPreferencesAsync(),
       super(const ItemsState.initial());

  final SharedPreferencesAsync _prefs;
  ...
}
```

---

### WR-03: Empty asset ID is silently accepted and triggers a network request

**File:** `lib/features/items/ui/items_list_screen.dart:373`

**Issue:** If the user submits the string `"#"` (hash with no following characters), `value.substring(1).trim()` produces `""`. This empty string is passed to `lookupByAssetId("")` which calls `getItemByAssetId("")` which issues `GET /api/v1/items?assetId=&pageSize=1`. The server may return an unexpected result (first item in database, all items, or an error). The UI shows either an unrelated item detail or the "not found" snackbar — both are incorrect. There is no guard against the empty-assetId case.

**Fix:** Add an early return after extracting the assetId:

```dart
final assetId = value.substring(1).trim();
if (assetId.isEmpty) return;
```

---

### WR-04: `ItemsTableView` wrapped in outer `SingleChildScrollView` causes nested vertical scroll conflict

**File:** `lib/features/items/ui/items_list_screen.dart:131` and `lib/features/items/ui/widgets/items_table_view.dart:42`

**Issue:** `ItemsTableView` contains a `SingleChildScrollView(scrollDirection: Axis.horizontal)` wrapping a `DataTable`. This horizontal scroll view is itself a child of the outer `SingleChildScrollView` in `items_list_screen.dart` (line 131) which scrolls **vertically** with `AlwaysScrollableScrollPhysics`. The DataTable has unbounded height because it is inside a vertical `SingleChildScrollView` > `Column`. Flutter resolves this by giving DataTable infinite height during layout — `DataTable` itself handles this correctly — but the horizontal scroll child (`SingleChildScrollView` with `Axis.horizontal`) is placed inside a vertically scrolling `Column`. When a user attempts a diagonal swipe on the table, gesture disambiguation may stutter: the outer vertical scroll and the inner horizontal scroll compete for the same gesture. The `SingleChildScrollView` inner scroll has no `physics` set, defaulting to `ClampingScrollPhysics` on Android and `BouncingScrollPhysics` on iOS, which may not interact cleanly with the outer `AlwaysScrollableScrollPhysics`.

**Fix:** Wrap `ItemsTableView` in a `ScrollConfiguration` that uses `NeverScrollableScrollPhysics` for the vertical axis, or constrain the DataTable height explicitly. A simpler approach is to keep the current structure but add a `physics: const ClampingScrollPhysics()` to the inner horizontal scroll to prevent competing bounce effects:

```dart
return SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  physics: const ClampingScrollPhysics(),  // prevent diagonal gesture conflict
  child: DataTable(...)
);
```

---

## Info

### IN-01: `_guard` swallows the original `DioException` when `error.error` is a non-Exception object

**File:** `lib/features/items/data/items_repository.dart:349-360`

**Issue:** The `_guard` method checks `if (mapped is Exception) throw mapped` where `mapped` is `error.error` (the underlying cause Dio wraps). This is pre-existing code, not Phase 15 — but the Phase 15 methods (`importItems`, `exportItems`, `getItemByAssetId`) all rely on it. If `error.error` is a non-null non-Exception object (e.g. an `Error` subclass or a plain object), the code falls through to `ApiErrorMapper.map(error)` correctly. However, the variable name `mapped` is misleading — `error.error` is the raw cause, not a mapped exception. This is a naming clarity issue, not a bug.

**Fix:** Rename for clarity (cosmetic, no behavior change):

```dart
final cause = error.error;
if (cause is Exception) throw cause;
throw ApiErrorMapper.map(error);
```

---

### IN-02: `itemsImportError` catch block swallows all exception types silently

**File:** `lib/features/items/ui/items_list_screen.dart:427`

**Issue:** The `catch (_)` in `_onImportCsv` swallows all errors — including `TypeError`, `StateError`, and anything thrown by `FilePicker` or `MultipartFile.fromFile` — showing the generic `itemsImportError` snackbar. This is intentional for UX, but the absence of any logging means errors that are developer bugs (not network errors) will be invisible in production. Same pattern exists in `_onExportCsv` (line 446).

**Fix:** Log the error before showing the snackbar. Use the project's existing error reporting pattern (check if `AppLogger` or similar is available):

```dart
} catch (e, st) {
  // TODO: replace with project logger when available
  debugPrint('Import error: $e\n$st');
  if (!mounted) return;
  Navigator.of(context).pop();
  ScaffoldMessenger.of(context).showSnackBar(...);
}
```

---

_Reviewed: 2026-05-15T11:30:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
