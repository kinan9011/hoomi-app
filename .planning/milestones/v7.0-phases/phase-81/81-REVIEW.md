---
phase: 81
status: findings
critical: 2
warning: 4
info: 3
reviewed: 2026-06-20T19:09:00Z
depth: standard
files_reviewed: 15
files_reviewed_list:
  - lib/core/api/expenses_api_paths.dart
  - lib/features/expenses/models/expenses_models.dart
  - lib/features/expenses/data/expenses_repository.dart
  - lib/features/expenses/data/wallet_list_controller.dart
  - lib/features/expenses/data/wallet_detail_controller.dart
  - lib/features/expenses/data/wallet_form_controller.dart
  - lib/features/expenses/data/category_list_controller.dart
  - lib/features/expenses/data/category_form_controller.dart
  - lib/features/expenses/ui/expenses_wallet_list_screen.dart
  - lib/features/expenses/ui/expenses_wallet_detail_screen.dart
  - lib/features/expenses/ui/expenses_wallet_form_screen.dart
  - lib/features/expenses/ui/expenses_category_list_screen.dart
  - lib/features/expenses/ui/expenses_category_form_screen.dart
  - lib/core/routing/app_router.dart
  - test/features/expenses/wallet_list_controller_test.dart
---

# Phase 81 Code Review

**Reviewed:** 2026-06-20T19:09:00Z
**Depth:** standard
**Files Reviewed:** 15
**Status:** findings

## Summary

The expenses foundation layer is structurally sound — CancelToken disposal, mounted checks, and optimistic-update rollback are all present. Two blockers exist: a router path crash and an unguarded `int.parse` that throws on any malformed color hex string from the API. Four warnings cover a stale-data prefill bug, a wrong l10n key reuse, a Dismissible double-delete race, and an unused field on form controllers.

---

## Narrative Findings (AI reviewer)

### Critical Issues

### CR-01: Absolute path `/expenses/wallets` used as nested GoRoute child — GoRouter assertion crash at startup

**File:** `lib/core/routing/app_router.dart:698`

**Issue:** `AppRoutes.expensesWallets` is `/expenses/wallets` (leading slash). GoRouter requires nested `GoRoute.path` values to be **relative** (no leading `/`). Using an absolute path inside a `StatefulShellRoute` child throws an assertion error at app startup, making the entire router fail to build. The same applies to `AppRoutes.expensesCategories` at line 722.

**Fix:** Change the two nested route entries to relative paths:
```dart
// line 698
path: 'expenses/wallets',   // was: AppRoutes.expensesWallets ('/expenses/wallets')

// line 722
path: 'expenses/categories', // was: AppRoutes.expensesCategories ('/expenses/categories')
```
Or keep the constants but strip the leading slash when used as a nested path. The `AppRoutes` static helper methods (`expensesWalletDetail`, `expensesWalletEdit`, etc.) that produce full absolute paths are used with `context.push()` and are fine as-is.

---

### CR-02: `_hexToColor` throws `FormatException` on any non-6-hex-digit color string from API

**File:** `lib/features/expenses/ui/expenses_category_list_screen.dart:17-19`  
Also: `lib/features/expenses/ui/expenses_category_form_screen.dart:77-79`

**Issue:** `int.parse('FF$cleaned', radix: 16)` is called unconditionally on whatever the API returns for `category.color`. If the server sends an 8-char hex (`#RRGGBBAA`), a shortened form (`#F44`), an empty string, or any non-hex character, `int.parse` throws an unhandled `FormatException` that crashes the list and form screens entirely. The model has no validation — `CategoryOut.color` is a plain `String` with no length/format constraint.

**Fix:**
```dart
Color _hexToColor(String hex) {
  final cleaned = hex.replaceFirst('#', '').padLeft(6, '0');
  final value = int.tryParse('FF$cleaned', radix: 16);
  if (value == null) return const Color(0xFFF44336); // safe fallback
  return Color(value);
}
```

---

## Warnings

### WR-01: Form prefill silently shows blank fields when detail provider hasn't loaded yet

**File:** `lib/features/expenses/ui/expenses_wallet_form_screen.dart:43-53`

**Issue:** `_prefill()` calls `ref.read(walletDetailControllerProvider(widget.walletId!))` — a one-shot read. If the user navigates directly to the edit URL and the detail controller is still in `AsyncValue.loading()`, `whenData` is a no-op and all fields stay blank. The user can save an empty wallet name over an existing one. There is no listener or retry to populate fields once loading completes.

**Fix:** Add a listener in `initState` that fires when the async value settles, or add a `ref.listen` in `build` that populates controllers on first `data` transition (guarded by a `_prefilled` flag to run only once).

---

### WR-02: Unarchive bottom sheet title and confirm button both use `expensesUnarchiveWalletTooltip` (tooltip string)

**File:** `lib/features/expenses/ui/expenses_wallet_detail_screen.dart:179, 209`

**Issue:** Lines 179 and 209 both pass `l10n.expensesUnarchiveWalletTooltip` — the icon tooltip string — as the sheet's visual title text and confirm button label respectively. This is almost certainly wrong: there should be a dedicated `expensesUnarchiveWalletTitle` and `expensesUnarchiveWalletConfirm` key (compare the archive sheet which uses `expensesArchiveWalletTitle` / `expensesArchiveWalletConfirm`). The tooltip string is typically short (e.g. "Unarchive") but may differ in Arabic or be grammatically wrong as a title.

**Fix:** Add `expensesUnarchiveWalletTitle` and `expensesUnarchiveWalletConfirm` keys to both ARB files and use them here.

---

### WR-03: Dismissible `onDismissed` fires even when `confirmDismiss` returns `false` — duplicate delete attempt

**File:** `lib/features/expenses/ui/expenses_category_list_screen.dart:219-238`

**Issue:** The `Dismissible` has both `confirmDismiss` (shows bottom sheet, returns `bool?`) and `onDismissed` (calls `controller.delete`). When `confirmDismiss` returns `false` (user cancelled), the widget is **not** dismissed and `onDismissed` is not called — correct. But when `confirmDismiss` returns `null` (sheet dismissed by tapping outside, returning `null` from `showModalBottomSheet`), Flutter treats `null` as `false` and does not dismiss — also fine. However, the optimistic delete in `CategoryListController.delete()` removes the item from state *before* the API call. If `onDismissed` fires and then `confirmDismiss` simultaneously resolves to `false`, the item is removed optimistically but the rollback may not be triggered because the `rethrow` in the catch path is consumed silently by the `onDismissed` catch block (`catch (_) {}`). The actual risk is: if the user swipes very fast twice on different items, the optimistic state mutation and rollback operate on potentially stale snapshots. This is a race condition but narrow in practice.

**Fix:** The safest pattern is to perform the delete entirely inside `confirmDismiss` (which can `await` the API call) and return `true` only on success, making `onDismissed` a no-op cleanup at most. Remove the `controller.delete` call from `onDismissed` and move it into `confirmDismiss`.

---

### WR-04: `WalletFormController.walletId` and `CategoryFormController.categoryId` getters are unused

**File:** `lib/features/expenses/data/wallet_form_controller.dart:89`  
**File:** `lib/features/expenses/data/category_form_controller.dart:89`

**Issue:** Both form controllers expose a public `walletId`/`categoryId` getter. Nothing in the codebase calls these getters — the UI reads `widget.walletId`/`widget.categoryId` directly. Unused public API on a `StateNotifier` creates a misleading contract suggesting callers should use the getter when they currently do not.

**Fix:** Remove both getters, or make them private if they are intended for future internal use.

---

## Info

### IN-01: `_hexToColor` and `_materialIconFromName` are duplicated across two files

**File:** `lib/features/expenses/ui/expenses_category_list_screen.dart:16-55`  
**File:** `lib/features/expenses/ui/expenses_category_form_screen.dart:76-115`

**Issue:** Both files contain identical `_hexToColor` and `_materialIconFromName` private functions and an identical icon map (30 entries). This will diverge over time.

**Fix:** Extract both functions and the icon map into a shared `lib/features/expenses/ui/expenses_category_helpers.dart` or `expenses_ui_utils.dart` and import from both screens.

---

### IN-02: `_nullableDateTimeFromJson` does not handle `int` epoch timestamps

**File:** `lib/features/expenses/models/expenses_models.dart:114-134`

**Issue:** The helper handles `String` and `null` but silently returns `null` for any other type (last `return null` on line 133). If the backend ever sends Unix epoch milliseconds as an integer (common in some APIs), the field will silently be `null` rather than throwing a parseable error. Current guard is fine for the known API contract, but the silent discard means debugging is harder if the contract changes.

**Fix:** Add an `else` branch that logs an assertion warning in debug mode: `assert(false, '_nullableDateTimeFromJson: unexpected type ${value.runtimeType}')`.

---

### IN-03: Test coverage gap — no controller behaviour tests (load, archive, delete, error paths)

**File:** `test/features/expenses/wallet_list_controller_test.dart`

**Issue:** The test file covers only `WalletListState` computed getters (pure value object). There are no tests for `WalletListController.load()`, `.archive()`, `.delete()`, or any error path, nor for `CategoryListController`'s optimistic-delete rollback logic (which is the most complex state mutation in the feature). The rollback at `category_list_controller.dart:111-118` is particularly important to test.

**Fix:** Add controller tests using a mock `ExpensesRepository` (implement the class or use `mockito`/`mocktail`) covering: successful load, load error, archive optimistic update, delete rollback on API failure.

---

## Self-Check: PASSED

_Reviewed: 2026-06-20T19:09:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
