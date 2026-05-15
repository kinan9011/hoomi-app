---
phase: 15-items-list-table-view-and-import-export
fixed_at: 2026-05-15T12:00:00Z
review_path: .planning/phases/15-items-list-table-view-and-import-export/15-REVIEW.md
iteration: 1
findings_in_scope: 6
fixed: 6
skipped: 0
status: all_fixed
---

# Phase 15: Code Review Fix Report

**Fixed at:** 2026-05-15T12:00:00Z
**Source review:** .planning/phases/15-items-list-table-view-and-import-export/15-REVIEW.md
**Iteration:** 1

**Summary:**
- Findings in scope: 6 (CR-01, CR-02, WR-01, WR-02, WR-03, WR-04)
- Fixed: 6
- Skipped: 0

## Fixed Issues

### CR-01 + WR-03: BuildContext used after async gap without mount guard / Empty assetId silently accepted

**Files modified:** `lib/features/items/ui/items_list_screen.dart`
**Commit:** a062ab3
**Applied fix:** Added `if (!mounted) return` immediately after the `#` prefix check (before any context access). Added `if (assetId.isEmpty) return` guard after extracting the assetId. This prevents `AppLocalizations.of(context)!` from force-unwrapping on a stale context and eliminates spurious `GET /api/v1/items?assetId=` network requests.

---

### CR-02: Temporary export file never deleted

**Files modified:** `lib/features/items/ui/items_list_screen.dart`
**Commit:** 5e0f199
**Applied fix:** Changed `final exportFile` to `File? exportFile` declared before the try block. Added a `finally` block with `try { await exportFile?.delete(); } catch (_) {}` to best-effort delete the temp file after sharing, preventing unbounded disk growth on desktop platforms.

---

### WR-01: Name column sort toggle is one-directional with misleading arrow

**Files modified:** `lib/features/items/ui/widgets/items_table_view.dart`
**Commit:** f9ccbc4
**Applied fix:** Changed Name column `onSort` to `sort == ItemsSort.name ? null : (col, asc) => onSort(ItemsSort.name)`. When name sort is already active, `onSort: null` removes the clickable arrow so the DataTable does not imply a bidirectional toggle that does not exist.

---

### WR-02: `SharedPreferencesAsync` instantiated per call

**Files modified:** `lib/features/items/data/items_controller.dart`
**Commit:** 12ddb1f
**Applied fix:** Added `final SharedPreferencesAsync _prefs = SharedPreferencesAsync();` as a stable field on `ItemsController`. Replaced the two inline `SharedPreferencesAsync()` constructions in `_loadViewMode` and `setViewMode` with `_prefs`.

---

### WR-04: Missing scroll physics on horizontal scroll in ItemsTableView

**Files modified:** `lib/features/items/ui/widgets/items_table_view.dart`
**Commit:** 23ef25a
**Applied fix:** Added `physics: const ClampingScrollPhysics()` to the `SingleChildScrollView(scrollDirection: Axis.horizontal)` wrapper, preventing diagonal gesture conflicts with the outer vertically-scrolling `SingleChildScrollView`.

---

_Fixed: 2026-05-15T12:00:00Z_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
