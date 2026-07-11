---
phase: 48-calendar-maintenance-analytics
reviewed: 2026-05-20T17:00:00Z
depth: standard
files_reviewed: 4
files_reviewed_list:
  - lib/features/maintenance/data/maintenance_controller.dart
  - lib/features/maintenance/data/maintenance_repository.dart
  - lib/features/maintenance/ui/maintenance_screen.dart
  - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
findings:
  critical: 1
  warning: 2
  info: 4
  total: 7
status: issues_found
---

# Phase 48: Code Review Report (Re-review after fixes)

**Reviewed:** 2026-05-20T17:00:00Z
**Depth:** standard
**Files Reviewed:** 4
**Status:** issues_found

## Summary

Re-review after iteration-1 fixes. All seven findings from the prior review (CR-01, CR-02, CR-03, WR-01, WR-02, WR-03, WR-04) are confirmed fixed. One regression was introduced by the WR-02 fix: `isLoadingMore` is now reset on the success path of `load()` but not on the failure path, causing a permanently-stuck load-more spinner when `load()` throws while `isLoadingMore` is `true`. One new warning was found: the `fromJson` parse call in the repository is outside the `_guard` boundary, so a malformed API response throws a raw `TypeError` that bypasses all error mapping. Four Info items remain: three unlocalized string clusters introduced in this phase, and the pre-existing IN-02 snooze-error snackbar wrong-message issue.

---

## Fix Verification

| Finding | Status |
|---------|--------|
| CR-01: `fetchMaintenance` ignores page/pageSize | **FIXED** — `queryParameters` includes `page`/`pageSize`; response parsed via `MaintenancePage.fromJson` |
| CR-02: Double snooze offset | **FIXED** — `snoozeToDate(entry, DateTime)` added to controller; card calls it directly |
| CR-03: `context` used after `await` without `mounted` | **FIXED** — `if (mounted)` guards added before each `_snooze`/`_snoozeOneMonth` call |
| WR-01: `thisWeek` filter one-sided | **FIXED** — upper bound `weekEnd` added; condition is now bilateral |
| WR-02: `isLoadingMore` not reset on `load()` success | **PARTIALLY FIXED** — success path reset added; failure path not reset (see CR-01 below) |
| WR-03: `_guard` bypasses `ApiErrorMapper` | **FIXED** — `error.error` pre-check removed; all paths go through `ApiErrorMapper.map` |
| WR-04: Spinner with zero filtered entries | **FIXED** — `displayEntries.isNotEmpty` guard added to `itemCount` expression |

---

## Critical Issues

### CR-01: `isLoadingMore` not reset on `load()` failure path — permanent stuck spinner (regression from WR-02 fix)

**File:** `lib/features/maintenance/data/maintenance_controller.dart:115-120`

**Issue:** The WR-02 fix added `isLoadingMore: false` to the success `copyWith` inside `load()` (line 113), but the failure branch (lines 115-120) does not reset `isLoadingMore`. If `loadMore()` sets `isLoadingMore: true` and then `load()` is subsequently called (e.g., via `refresh()`, `switchTab()`, or a mutation that calls `await load()`) and that `load()` throws, `isLoadingMore` remains `true` indefinitely. The guard in `loadMore()` at line 126 (`state.isLoadingMore`) will then block all future load-more attempts for the lifetime of the provider. The UI will show a stuck spinner at the bottom of the list that never resolves, and the user cannot trigger further pagination.

**Fix:**
```dart
} catch (error) {
  state = state.copyWith(
    status: MaintenanceLoadStatus.failure,
    isLoadingMore: false, // reset on failure — mirrors success path
    error: error,
  );
}
```

---

## Warnings

### WR-01: `fromJson` parse executes outside `_guard` — malformed API response surfaces as raw `TypeError`

**File:** `lib/features/maintenance/data/maintenance_repository.dart:32`

**Issue:** `_guard` wraps only the `_dio.get` call. After `_guard` returns, `MaintenancePage.fromJson(response.data ?? const {})` executes outside any try/catch. If the API returns an unexpected envelope (missing `items` key, wrong type for `total`, etc.), `fromJson` throws a `TypeError` or `Null check operator used on a null value` that bypasses `ApiErrorMapper` entirely. The controller's `catch (error)` at line 115 catches it as a raw Dart error, and `state.error` will contain a `TypeError` with an unhelpful message like `"type 'Null' is not a subtype of type 'int'"`. The same pattern affects `markComplete` (line 48) and `snoozeEntry` (line 65).

**Fix:**
```dart
Future<MaintenancePage> fetchMaintenance({
  required String status,
  int page = 1,
  int pageSize = 25,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/maintenance',
      queryParameters: {'status': status, 'page': page, 'pageSize': pageSize},
    ),
  );
  try {
    return MaintenancePage.fromJson(response.data ?? const <String, dynamic>{});
  } catch (e) {
    throw ApiParseException('Failed to parse maintenance response: $e');
  }
}
```
Or wrap the parse inside `_guard` by restructuring `_guard` to accept a transform closure. At minimum, wrap `fromJson` calls in a try/catch that throws a typed exception.

---

### WR-02: `_showSnoozeSheet` captures outer `context` for `Theme.of(context)` inside sheet builder — still present after CR-03 fix

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:232`

**Issue:** Line 232 uses `Theme.of(context)` (the outer widget's `BuildContext`) inside the sheet `builder` closure. The outer `context` is valid at call time but after the `await showModalBottomSheet` resolves, using the outer `context` for `Theme` lookup inside a still-live builder is a lint violation (`use_build_context_synchronously`). The CR-03 fix added `mounted` guards for `ref.read` calls but did not address this `context` capture. While the `Theme` lookup happens synchronously during the builder execution (not after `await`), the linter will flag it and it is a fragile pattern.

**Fix:**
```dart
builder: (ctx) => SafeArea(
  child: Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(
          'Snooze until...',
          style: Theme.of(ctx).textTheme.titleMedium, // use ctx, not context
        ),
      ),
      // ...
    ],
  ),
),
```

---

## Info

### IN-01: Unlocalized strings in `_DateFilterChipRow` — three chip labels

**File:** `lib/features/maintenance/ui/maintenance_screen.dart:293-296`

**Issue:** Filter chip labels `'All'`, `'This week'`, `'This month'` are hard-coded English strings. All other UI text in this screen uses `l10n.*`.

**Fix:** Add ARB keys (e.g., `maintenanceDateFilterAll`, `maintenanceDateFilterThisWeek`, `maintenanceDateFilterThisMonth`) and replace the bare literals.

---

### IN-02: Unlocalized strings in snooze sheet and `_ItemPickerDialog`

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:181,231,240,246,254`
**File:** `lib/features/maintenance/ui/maintenance_screen.dart:368,374,385,401`

**Issue:** Multiple bare English strings introduced in this phase: snooze tooltip `'Snooze'`, sheet title `'Snooze until...'`, option labels `'1 week'`, `'2 weeks'`, `'1 month'`; dialog title `'Select Item'`, hint `'Search items...'`, empty state `'No items found'`, cancel button `'Cancel'`.

**Fix:** Add ARB keys for each and replace bare literals.

---

### IN-03: Snooze mutation error shows wrong snackbar message (pre-existing — IN-02 from prior review)

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:47-52`

**Issue:** The `listenManual` error listener selects `_isScheduled ? maintenanceMarkCompleteErrorSnackbar : maintenanceDeleteErrorSnackbar`. A snooze failure shows the "mark complete" error message instead of a snooze-specific message. This was not in the fix scope of iteration 1.

**Fix:** Add a `MutationType` enum to `MaintenanceState` (or a separate `snoozeError` field) so the listener can show the correct message per operation type.

---

### IN-04: Hard-coded `'Overdue'` string not localized (pre-existing — IN-03 from prior review)

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:346`

**Issue:** `statusLabel = 'Overdue'` is a bare string literal while all other status labels use `l10n.*`. Not in fix scope for iteration 1.

**Fix:**
```dart
statusLabel = l10n.maintenanceStatusOverdue; // add key to ARB files
```

---

_Reviewed: 2026-05-20T17:00:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
