---
phase: 52-food-ui-screens
fixed_at: 2026-05-21T00:00:00Z
review_path: .planning/phases/52-food-ui-screens/52-REVIEW.md
iteration: 1
findings_in_scope: 8
fixed: 7
skipped: 1
status: partial
---

# Phase 52: Code Review Fix Report

**Fixed at:** 2026-05-21
**Source review:** .planning/phases/52-food-ui-screens/52-REVIEW.md
**Iteration:** 1

**Summary:**
- Findings in scope: 8 (CR-01, CR-02, WR-01, WR-02, WR-03, WR-04, WR-05, WR-06)
- Fixed: 7
- Skipped: 1

## Fixed Issues

### CR-01: `ref.read` inside `FutureProvider` silently breaks refresh and cancellation

**Files modified:** `lib/features/food/data/food_stats_provider.dart`
**Commit:** 9b215cc
**Applied fix:** Changed `ref.read(foodRepositoryProvider)` to `ref.watch(foodRepositoryProvider)` so the provider tracks its dependency and rebuilds on re-auth.

---

### CR-02: `_AddBatchSheet` submits with quantity=0 when the field is left empty

**Files modified:** `lib/features/food/ui/food_item_detail_screen.dart`
**Commit:** d42917a
**Applied fix:** Added validation guard at start of `_submit()` — parses quantity first, returns early with a snackbar if null or <= 0. The `FoodItemBatchCreate` now receives the validated `qty` value directly.

---

### WR-01: Expiry "days until" computed from local midnight vs. full timestamp

**Files modified:** `lib/features/food/ui/food_item_detail_screen.dart`, `lib/features/food/ui/widgets/food_batch_row.dart`, `lib/features/food/ui/widgets/food_item_card.dart`, `lib/features/food/ui/widgets/food_expiry_alert_row.dart`
**Commit:** 6ef3761
**Applied fix:** Applied `DateUtils.dateOnly(DateTime.now())` and `DateUtils.dateOnly(expiryDate)` before diffing in all four locations that contained the pattern. `food_expiry_alert_row.dart` was also affected (same pattern) and fixed alongside the three cited files.

---

### WR-02: Barcode scan route nested under `StatefulShellBranch` — full-screen camera broken

**Files modified:** `lib/core/routing/app_router.dart`
**Commit:** 8ff68fd
**Applied fix:** Removed `foodBarcodeScan` from the nested pantry branch routes. Added it at the root-level GoRouter routes list alongside `AppRoutes.scan`, so it uses the root navigator and covers the full screen without the bottom nav bar.

---

### WR-04: Silent swallow of barcode lookup errors in `FoodItemCreateScreen`

**Files modified:** `lib/features/food/ui/food_item_create_screen.dart`
**Commit:** 36b9cd3
**Applied fix:** The `catch (_)` block now shows a non-blocking `SnackBar` using `l10n.foodBarcodeManualEntry` with a 2-second duration, guarded by a `mounted` check.

---

### WR-05: `FoodDashboardScreen` empty state has no AppBar

**Files modified:** `lib/features/food/ui/food_dashboard_screen.dart`
**Commit:** 46b7a6c
**Applied fix:** Added `appBar: AppBar(title: Text(l10n.foodDashboardTitle))` to the empty-state `Scaffold`, making chrome consistent with all other states.

---

### WR-06: `FoodFilterSheet._reset()` does not apply filters or dismiss sheet

**Files modified:** `lib/features/food/ui/widgets/food_filter_sheet.dart`
**Commit:** f54c937
**Applied fix:** Changed `_reset()` from a synchronous void method to `Future<void>`. After clearing local state, it calls `widget.onApply(...)` with all-null params, then pops the sheet with a `mounted` guard.

---

## Skipped Issues

### WR-03: `_CategoryFormSheet.onSubmit` silently discards success if sheet dismissed during flight

**File:** `lib/features/food/ui/food_categories_screen.dart:237-238`
**Reason:** skipped — code context differs from review. The reviewer stated "`setState(() => _isSubmitting = false)` runs before the `if (!mounted) return` guard", but the actual code already has the correct order: `if (!mounted) return;` at line 237 appears before `setState(() => _isSubmitting = false);` at line 238. No fix needed.
**Original issue:** setState called on unmounted widget when sheet is dismissed while request is in flight.

---

_Fixed: 2026-05-21_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
