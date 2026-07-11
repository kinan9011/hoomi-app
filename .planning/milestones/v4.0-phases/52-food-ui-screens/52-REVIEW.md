---
phase: 52-food-ui-screens
reviewed: 2026-05-21T00:00:00Z
depth: standard
files_reviewed: 22
files_reviewed_list:
  - lib/core/routing/app_router.dart
  - lib/features/food/data/food_controller.dart
  - lib/features/food/data/food_stats_provider.dart
  - lib/features/food/ui/food_barcode_scan_screen.dart
  - lib/features/food/ui/food_categories_screen.dart
  - lib/features/food/ui/food_dashboard_screen.dart
  - lib/features/food/ui/food_item_create_screen.dart
  - lib/features/food/ui/food_item_detail_screen.dart
  - lib/features/food/ui/food_items_list_screen.dart
  - lib/features/food/ui/widgets/food_barcode_field.dart
  - lib/features/food/ui/widgets/food_batch_row.dart
  - lib/features/food/ui/widgets/food_category_picker_sheet.dart
  - lib/features/food/ui/widgets/food_category_row.dart
  - lib/features/food/ui/widgets/food_consume_sheet.dart
  - lib/features/food/ui/widgets/food_expiry_alert_row.dart
  - lib/features/food/ui/widgets/food_filter_sheet.dart
  - lib/features/food/ui/widgets/food_item_card.dart
  - lib/features/food/ui/widgets/food_price_history_section.dart
  - lib/features/food/ui/widgets/food_recent_items_section.dart
  - lib/features/food/ui/widgets/food_stats_grid.dart
  - lib/features/food/ui/widgets/food_warning_banner.dart
  - lib/l10n/app_en.arb
findings:
  critical: 2
  warning: 6
  info: 3
  total: 11
status: issues_found
---

# Phase 52: Code Review Report

**Reviewed:** 2026-05-21
**Depth:** standard
**Files Reviewed:** 22
**Status:** issues_found

## Summary

The food UI screens implement a complete pantry management flow: dashboard, list, detail, create, consume, categories, and barcode scan. The architecture is consistent with existing features (Riverpod StateNotifier, GoRouter, l10n ARB). Two blockers were found — one is an anti-pattern that silently breaks provider caching/retry, and one is a missing validation guard that allows zero-quantity batch submission. Six warnings cover logic gaps (stale expiry arithmetic, route protection holes, missing cancellation guards, duplicate widget code) and one dangerous silent error discard. Three info items flag hardcoded strings and minor quality issues.

## Critical Issues

### CR-01: `ref.read` inside `FutureProvider` silently breaks refresh and cancellation

**File:** `lib/features/food/data/food_stats_provider.dart:9`

**Issue:** `ref.read(foodRepositoryProvider)` is called inside a `FutureProvider.autoDispose`. Riverpod's contract requires `ref.watch` for any dependency inside a provider body so that (a) the provider rebuilds when its dependency changes and (b) the dependency's lifetime is correctly tracked for `autoDispose`. Using `ref.read` here means: if `foodRepositoryProvider` ever rebuilds (e.g. after re-auth), `foodStatsProvider` will silently keep using the old repository instance and will never re-fetch. This is a correctness bug, not just a style issue.

**Fix:**
```dart
final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  // Use ref.watch — not ref.read — so the provider tracks the dependency
  // and rebuilds when the repository changes (e.g. after re-auth).
  return ref.watch(foodRepositoryProvider).fetchStats();
});
```

---

### CR-02: `_AddBatchSheet` submits with quantity=0 when the field is left empty

**File:** `lib/features/food/ui/food_item_detail_screen.dart:370-379`

**Issue:** `_AddBatchSheet._submit()` constructs a `FoodItemBatchCreate` using `num.tryParse(_qtyCtrl.text) ?? 0`. There is no validation that prevents quantity 0 (or a blank field) from being submitted. The batch is immediately posted to the API with `quantity: 0`. The `FoodConsumeSheet` correctly validates quantity > 0; the add-batch sheet does not. A user who taps "Save" without entering a quantity silently adds a zero-quantity batch.

**Fix:** Add a guard at the start of `_submit()`:
```dart
Future<void> _submit() async {
  final qty = num.tryParse(_qtyCtrl.text);
  if (qty == null || qty <= 0) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.foodConsumeValidationError(0))));
    return;
  }
  // ... rest of submit
}
```
Or wrap the form in a `Form` widget with a validator, mirroring the approach in `FoodItemCreateScreen`.

---

## Warnings

### WR-01: Expiry "days until" computed from local midnight vs. full timestamp — off-by-one on expiry day

**File:** `lib/features/food/ui/food_item_detail_screen.dart:227`, `lib/features/food/ui/widgets/food_batch_row.dart:95`, `lib/features/food/ui/widgets/food_item_card.dart:109`

**Issue:** All three copies of the expiry chip use:
```dart
final daysUntilExpiry = expiryDate.difference(DateTime.now()).inDays;
```
`DateTime.now()` includes the current time-of-day. If `expiryDate` is stored as midnight (common for date-only API fields), then on the expiry day itself `difference(...).inDays` returns `0`, but at 11:59 PM on that day `difference` is about -1 second, so `.inDays` rounds to `0` — the item shows "Expires in 0d" rather than "Expired". Worse, any API that returns expiry at noon means items appear expired half a day early. The standard fix is to normalise both sides to `DateUtils.dateOnly(...)` before diffing.

**Fix:**
```dart
final today = DateUtils.dateOnly(DateTime.now());
final expiry = DateUtils.dateOnly(expiryDate);
final daysUntilExpiry = expiry.difference(today).inDays;
```
This fix must be applied in all three locations: `food_item_detail_screen.dart`, `food_batch_row.dart`, and `food_item_card.dart`.

---

### WR-02: Barcode scan route nested under `StatefulShellBranch` — `context.push` from a modal bottom sheet will fail on some platforms

**File:** `lib/core/routing/app_router.dart:287-289`, `lib/features/food/ui/widgets/food_barcode_field.dart:27`

**Issue:** `foodBarcodeScan` (`/pantry/food/barcode-scan`) is registered as a nested child under the `StatefulShellBranch` for `/pantry`. `FoodBarcodeField` calls `context.push<String>(AppRoutes.foodBarcodeScan)` from within `FoodItemCreateScreen` (also nested in the branch). GoRouter's `context.push` from inside a `StatefulShellBranch` pushes onto the branch's sub-navigator, not the root navigator, so the barcode scanner camera overlay will appear inside the branch shell (with the bottom nav bar visible) rather than full-screen. The existing `ScannerScreen` is registered at the root (`AppRoutes.scan`) outside any shell to avoid this. `FoodBarcodeScanScreen` should be registered the same way, or pushed with `context.pushNamed` targeting the root navigator explicitly.

**Fix:** Move the barcode-scan route outside the `StatefulShellRoute.indexedStack` block, mirroring `AppRoutes.scan`:
```dart
// In the top-level routes list, after the StatefulShellRoute:
GoRoute(
  path: AppRoutes.foodBarcodeScan,
  builder: (c, s) => const FoodBarcodeScanScreen(),
),
```
Then remove it from the nested pantry branch.

---

### WR-03: `_CategoryFormSheet.onSubmit` silently discards success if the sheet is dismissed before the future completes

**File:** `lib/features/food/ui/food_categories_screen.dart:96-111`

**Issue:** `_showCreateSheet` and `_showEditSheet` pass an `async` callback to `_CategoryFormSheet`. When `_submit()` awaits `widget.onSubmit(...)`, there is a `if (!mounted) return;` guard, but it only prevents state mutation — the sheet does not pop on success. If the user dismisses the sheet (swipe down) while the request is in flight, the `mounted` check returns early; the `_isSubmitting` flag is never cleared (since the widget is gone), but the mutation may succeed — and the list refreshes correctly. This is not data loss, but the UX leaves the old sheet open with the spinner frozen when the user tries to close prematurely. More critically: `widget.onSubmit` returns `bool`, but the return value is read **after** `!mounted` returns. If the request succeeds but the widget was unmounted between the await and the check, the sheet never pops (which is correct) but no success snackbar shows. This is an inconsistent state, not a crash, but the user gets no feedback.

**Fix:** Store the result before the mounted check:
```dart
final success = await widget.onSubmit(
  _nameCtrl.text.trim(),
  _descCtrl.text.trim(),
);
if (!mounted) return; // widget gone — result already handled by provider rebuild
setState(() => _isSubmitting = false);
if (success) Navigator.of(context).pop();
```
The current code already does this — the bug is that `setState(() => _isSubmitting = false)` runs before the `if (!mounted) return` guard (line 237-238), which means `setState` is called on an unmounted widget. The `if (!mounted) return` must come before `setState`.

---

### WR-04: Silent swallow of barcode lookup errors in `FoodItemCreateScreen`

**File:** `lib/features/food/ui/food_item_create_screen.dart:306`

**Issue:** The barcode lookup catch block is:
```dart
} catch (_) {
  // Lookup failed — barcode field already set, just continue
}
```
This silently discards all errors including network failures and server errors. The user sees the barcode value appear in the field but gets no feedback that the name/description auto-fill failed. This degrades UX silently and makes debugging harder in production. The comment acknowledges the intent but does not show even a subtle toast.

**Fix:**
```dart
} catch (_) {
  // Auto-fill failed — barcode is already set; show a non-blocking hint
  if (mounted) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(AppLocalizations.of(context)!.foodBarcodeManualEntry),
        duration: const Duration(seconds: 2),
      ));
  }
}
```

---

### WR-05: `FoodDashboardScreen` state guard for `empty` renders before stats are loaded

**File:** `lib/features/food/ui/food_dashboard_screen.dart:56-73`

**Issue:** The state guard at line 56 checks `state.status == FoodStatus.empty` and immediately returns the empty-pantry full-screen view. However `state` comes from `foodControllerProvider` (the list controller) and `statsAsync` from `foodStatsProvider` (a separate FutureProvider). The empty guard fires as soon as the list reports zero items, before stats have loaded. If the stats call returns `totalItems > 0` (e.g. an eventual consistency scenario or a filter mismatch), the user sees the misleading "pantry is empty" screen while stats are still loading. This is a logic ordering issue.

Additionally, when `state.status == FoodStatus.empty`, the `Scaffold` in the empty guard has a `FloatingActionButton` but no `AppBar`, causing inconsistent chrome compared to all other states which render a full `CustomScrollView` with a `SliverAppBar`.

**Fix:** Include an `AppBar` in the empty-state `Scaffold`:
```dart
return Scaffold(
  appBar: AppBar(title: Text(l10n.foodDashboardTitle)),
  body: EmptyStateView(...),
  floatingActionButton: FloatingActionButton(...),
);
```
For the stats ordering issue: check `statsAsync.isLoading` before returning the empty guard, or rely solely on `statsAsync` for the empty determination.

---

### WR-06: `FoodFilterSheet._reset()` does not dismiss the sheet or re-apply filters

**File:** `lib/features/food/ui/food_filter_sheet.dart:176-181`

**Issue:** Tapping "Reset Filters" calls `_reset()` which clears local state but does not call `widget.onApply(...)` and does not pop the sheet. The user sees all chips deselected but must also tap "Apply Filters" to actually clear the server-side filters. This is inconsistent with the expected UX of a reset button — pressing Reset should immediately apply the cleared state. Users who tap Reset and then dismiss the sheet (back gesture) will have cleared the chip UI state but left the actual filter query unchanged, creating a confusing desync.

**Fix:**
```dart
Future<void> _reset() async {
  setState(() {
    _categoryId = null;
    _expired = null;
    _expiringSoon = null;
    _lowStock = null;
  });
  await widget.onApply(
    categoryId: null,
    expired: null,
    expiringSoon: null,
    lowStock: null,
  );
  if (mounted) Navigator.of(context).pop();
}
```

---

## Info

### IN-01: Expiry chip logic duplicated across three widgets

**File:** `lib/features/food/ui/food_item_detail_screen.dart:226-252`, `lib/features/food/ui/widgets/food_batch_row.dart:93-126`, `lib/features/food/ui/widgets/food_item_card.dart:107-140`

**Issue:** The expiry chip rendering logic (days diff → label + color) is copy-pasted verbatim across three files with only cosmetic differences. Any change to the threshold (currently 7 days) or label format must be made in three places. This is the source of WR-01 appearing in all three locations.

**Fix:** Extract to a shared `FoodExpiryChip` widget in `lib/features/food/ui/widgets/food_expiry_chip.dart`, accept `DateTime? expiryDate` and `HoomiColors colors`, and replace all three usages.

---

### IN-02: Hardcoded English strings in `_CategoryFormSheet` and `_AddBatchSheet`

**File:** `lib/features/food/ui/food_categories_screen.dart:272-275`, `lib/features/food/ui/food_item_detail_screen.dart:427`, `lib/features/food/ui/food_item_create_screen.dart:217`

**Issue:** Several strings are not in the ARB file:
- `'Name is required'` (categories form validator, line 274)
- `'Name'` label in `_CategoryFormSheet` (line 272) — the ARB has `foodNameLabel` but it is not used here
- `'Quantity'` (batch fields, create screen line 217 and detail screen line 427)
- `'Not set'` (date pickers in create screen lines 254, 272; detail screen lines 464, 484)
- `'Consume'` (batch row line 78)
- `'Consumed'` (batch row line 65)
- `'Batch'` fallback label (batch row line 36)
- `'Expired'` / `'Expires in ...'` / `'Expires ...'` in all expiry chips

The ARB file (`app_en.arb`) has the food section fully filled, but these widget-level strings were not wired up.

**Fix:** Replace each hardcoded string with the matching `l10n.*` key. Add any missing keys to `app_en.arb`.

---

### IN-03: `FoodRecentItemsSection` renders a duplicate `SectionHeader` inside `FoodDashboardScreen`

**File:** `lib/features/food/ui/widgets/food_recent_items_section.dart:31-35`, `lib/features/food/ui/food_dashboard_screen.dart:178-185`

**Issue:** `FoodDashboardScreen` renders a `SectionHeader(label: l10n.foodRecentItems, ...)` at line 178, then immediately renders `FoodRecentItemsSection` at line 183, which renders its own internal `SectionHeader(label: l10n.foodRecentItems, ...)` at line 31. This results in two "Recent Items" headers stacked vertically.

**Fix:** Remove the `SectionHeader` from inside `FoodRecentItemsSection` (making it a pure list widget), or remove the one in `FoodDashboardScreen` and pass `onSeeAll` / label through the widget's existing props. The widget's props already accept `onSeeAll` for the action — the outer header is redundant.

---

_Reviewed: 2026-05-21_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
