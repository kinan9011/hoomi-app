---
phase: 16-maintenance-crud-and-global-screen
fixed_at: 2026-05-15T20:08:00+02:00
review_path: .planning/phases/16-maintenance-crud-and-global-screen/16-REVIEW.md
iteration: 1
findings_in_scope: 7
fixed: 7
skipped: 0
status: all_fixed
---

# Phase 16: Code Review Fix Report

**Fixed at:** 2026-05-15T20:08:00+02:00
**Source review:** `.planning/phases/16-maintenance-crud-and-global-screen/16-REVIEW.md`
**Iteration:** 1

**Summary:**
- Findings in scope: 7 (CR-01, CR-02, CR-03, WR-01, WR-02, WR-03, WR-04)
- Fixed: 7
- Skipped: 0

---

## Fixed Issues

### CR-01: Wrong HTTP verb for markComplete — PATCH instead of PUT

**Files modified:** `lib/features/maintenance/data/maintenance_repository.dart`, `lib/features/maintenance/data/maintenance_controller.dart`
**Commit:** `62fa8f0`
**Applied fix:** Changed `_dio.patch` to `_dio.put`. Added `required String name` parameter to `markComplete()` in the repository and included `name` in the request body alongside `completedDate`. Updated `DateTime.now()` to `DateTime.now().toUtc()` for correct ISO 8601 UTC format. Updated controller call site to pass `name: entry.name`.

---

### CR-02: "Entry deleted" snackbar fires before delete completes

**Files modified:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`
**Commit:** `c1578ed`
**Applied fix:** Added `await` to the `deleteEntry` call in `_confirmDelete`. The success snackbar now fires only after the future settles and only when `state.mutationError == null`. On failure the existing `ref.listen` error snackbar fires instead.

---

### CR-03: Both tab bodies share one controller — empty-state branch shows wrong view

**Files modified:** `lib/features/maintenance/ui/maintenance_screen.dart`
**Commit:** `571bedd`
**Applied fix:** Added `if (state.activeTab != widget.status) return const SizedBox.shrink();` as the first check in `_MaintenanceTabBodyState.build()`. The kept-alive tab body now renders nothing while the other tab is active, eliminating the cross-tab empty-state bleed.

---

### WR-01: `loadMore` uses `isSubmitting` as re-entrancy guard

**Files modified:** `lib/features/maintenance/data/maintenance_controller.dart`
**Commit:** `62fa8f0` (batched with CR-01)
**Applied fix:** Added `isLoadingMore` field to `MaintenanceState` (constructor, `initial()`, `copyWith()`). `loadMore()` now sets/clears `isLoadingMore` instead of `isSubmitting`. The guard condition also checks `state.isLoadingMore` to prevent double-invocation. The mark-complete spinner in the card continues to use `state.isSubmitting` only, so pagination no longer hides action buttons.

---

### WR-02: `ref.listen` placed inside `build()` — duplicate snackbars

**Files modified:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`
**Commit:** `576f220`
**Applied fix:** Converted `MaintenanceEntryCard` from `ConsumerWidget` to `ConsumerStatefulWidget`. Moved the mutation-error listener to `initState()` using `ref.listenManual`. The listener is registered once per widget instance, not on every rebuild, eliminating duplicate snackbars when multiple cards are visible.

---

### WR-03: `MaintenanceEntryCreate.cost` and `MaintenanceEntryUpdate.cost` typed as `String`

**Files modified:** `lib/features/items/models/item_models.dart`, `lib/features/items/models/item_models.freezed.dart`, `lib/features/items/models/item_models.g.dart`, `lib/features/items/ui/widgets/maintenance_form_sheet.dart`
**Commit:** `2a167f0`
**Applied fix:** Changed `@Default('0') String cost` to `@JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost` in both `MaintenanceEntryCreate` and `MaintenanceEntryUpdate`, matching the pattern used by `MaintenanceEntrySummary.cost`. Ran `dart run build_runner build` to regenerate `item_models.freezed.dart` and `item_models.g.dart`. Updated `maintenance_form_sheet.dart` to parse the `TextEditingController` string to `num` via `num.tryParse()` before constructing the request models (falls back to `0` on parse failure or empty input).

**Note:** This required `build_runner` regeneration — the generated files are included in the commit. `flutter analyze lib/features/maintenance/` reports **No issues found** after regeneration.

---

### WR-04: `refresh()` does not reset `status` to `loading`

**Files modified:** `lib/features/maintenance/data/maintenance_controller.dart`
**Commit:** `62fa8f0` (batched with CR-01)
**Applied fix:** `refresh()` now sets `entries: const []` and `status: MaintenanceLoadStatus.loading` before calling `load()`. Because `load()` only sets status to loading when `state.entries.isEmpty`, the explicit clear in `refresh()` ensures `load()` will also set loading unconditionally. The user now sees a spinner immediately on pull-to-refresh instead of the stale list.

---

## Skipped Issues

None — all findings were fixed.

---

## Analyze Result

```
flutter analyze lib/features/maintenance/
No issues found.
```

Pre-existing `info` items in `maintenance_form_sheet.dart` (BuildContext async gap at lines 238–249) are unrelated to this review's scope and were present before these fixes.

---

_Fixed: 2026-05-15T20:08:00+02:00_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
