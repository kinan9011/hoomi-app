---
phase: 16-maintenance-crud-and-global-screen
reviewed: 2026-05-15T00:00:00Z
depth: standard
files_reviewed: 11
files_reviewed_list:
  - lib/core/routing/app_router.dart
  - lib/core/routing/navigation_destinations.dart
  - lib/features/items/models/item_models.dart
  - lib/features/maintenance/data/maintenance_controller.dart
  - lib/features/maintenance/data/maintenance_repository.dart
  - lib/features/maintenance/ui/maintenance_screen.dart
  - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - test/features/maintenance/maintenance_controller_test.dart
  - test/features/maintenance/maintenance_screen_test.dart
findings:
  critical: 3
  warning: 4
  info: 3
  total: 10
status: issues_found
---

# Phase 16: Code Review Report

**Reviewed:** 2026-05-15T00:00:00Z
**Depth:** standard
**Files Reviewed:** 11
**Status:** issues_found

## Summary

The maintenance global screen implementation is largely well-structured. The controller/repository separation is clean, the state machine is coherent, and the tab-switch reset logic is correct. However, three blockers were found: a wrong HTTP verb in `markComplete` (PATCH instead of PUT causes the backend to receive partial-update semantics that won't satisfy the required `completedDate` field), a premature "deleted" snackbar shown before the async delete completes so it fires even on failure, and both tab bodies sharing a single controller state which means the empty-state branch renders the wrong empty view for the non-active tab. Four warnings cover loadMore using `isSubmitting` as its guard (blocking all mutations during pagination), the mutation-error listener being placed inside `build()` producing duplicate snackbars when the card rebuilds, `markComplete` sending only `completedDate` to the API (the backend's `PATCH /maintenance/:id` contract likely requires the full maintenance object or at least the `name` field), and the cost field type mismatch between the model (`num`) and the create/update request (`String "0"`). Three info items cover a duplicate itemID field, a missing `maintenanceStatusScheduled` localisation key consumed in the card, and a missing `loadMore` guard against `isSubmitting`.

---

## Critical Issues

### CR-01: Wrong HTTP verb for markComplete — PATCH instead of PUT

**File:** `lib/features/maintenance/data/maintenance_repository.dart:33-38`
**Issue:** `markComplete` uses `_dio.patch` sending only `{'completedDate': ...}`. The Homebox/Hoomi backend's maintenance entry update endpoint is `PUT /api/v1/maintenance/:id` and requires the full object (including `name`). A bare PATCH with only `completedDate` will either return a 405 Method Not Allowed or silently zero-out all other fields (`name`, `cost`, etc.) depending on the server version. Neither outcome is correct.
**Fix:**
```dart
Future<MaintenanceEntrySummary> markComplete(String entryId, {required String name}) async {
  final response = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      '/api/v1/maintenance/$entryId',
      data: {
        'name': name,
        'completedDate': DateTime.now().toUtc().toIso8601String(),
      },
    ),
  );
  return MaintenanceEntrySummary.fromJson(response.data ?? const {});
}
```
The controller call must also pass `entry.name`: `_repository.markComplete(entry.id, name: entry.name)`.

---

### CR-02: "Entry deleted" snackbar fires before delete completes — shows on failure too

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:206-213`
**Issue:** After `confirmed == true`, `deleteEntry(entry.id)` is called but **not awaited**. The success snackbar is shown immediately regardless of whether the delete succeeds or fails. If the delete throws, the user sees "Entry deleted" followed by "Could not delete entry. Try again." — contradictory feedback.
```dart
// line 207 — unawaited fire-and-forget
ref.read(maintenanceControllerProvider.notifier).deleteEntry(entry.id);
if (context.mounted) {
  ScaffoldMessenger.of(context).showSnackBar(   // fires even on failure
    SnackBar(content: Text(l10n.maintenanceDeletedSnackbar)),
  );
}
```
**Fix:** Remove the success snackbar from `_confirmDelete` and show it inside `deleteEntry()` in the controller after successful reload, or listen to state changes in the card's `ref.listen` block:
```dart
// In _confirmDelete — just fire the mutation, no immediate snackbar
if (confirmed == true) {
  await ref
      .read(maintenanceControllerProvider.notifier)
      .deleteEntry(entry.id);
  // snackbar is shown by the ref.listen block when mutationError is null
  // and status transitions back to loaded
}
```
Alternatively, track a previous-entry-count and show the snackbar only when the list shrinks. The key fix is: **do not show a success snackbar before the async operation settles**.

---

### CR-03: Both tab bodies share one controller — empty-state branch shows wrong view

**File:** `lib/features/maintenance/ui/maintenance_screen.dart:123-138`
**Issue:** `_MaintenanceTabBody` receives `widget.status` to know which tab it represents, but reads `state.entries` from the **shared** `maintenanceControllerProvider`. When the user is on the Completed tab (empty) but the Scheduled tab has entries, `state.entries` is non-empty and the empty-state branch is skipped for Completed. Conversely, when switching tabs the entries list is cleared and both body widgets (both kept alive via `AutomaticKeepAliveClientMixin`) will briefly show the wrong empty-state heading because the empty-state check does not gate on `state.activeTab == widget.status`.

```dart
// line 123-138 — checks entries but not whether this tab IS the active tab
if (state.entries.isEmpty) {
  if (widget.status == MaintenanceFilterStatus.scheduled) {
    return EmptyStateView(...)   // shown even on Completed tab body
  } else { ... }
}
```
**Fix:** Gate the non-loading content on `state.activeTab == widget.status`, or filter entries per tab. The simplest fix:
```dart
// Only show content meaningful to this tab body
if (state.activeTab != widget.status) {
  return const SizedBox.shrink(); // or a loading shimmer
}
// then proceed with existing empty/loaded logic
```

---

## Warnings

### WR-01: `loadMore` uses `isSubmitting` as its re-entrancy guard — blocks all mutations during pagination

**File:** `lib/features/maintenance/data/maintenance_controller.dart:111`
**Issue:** `loadMore` guards with `state.status == MaintenanceLoadStatus.loading` but sets `isSubmitting: true` during the load. `markComplete` and `deleteEntry` also set `isSubmitting: true`. The UI in `maintenance_entry_card.dart` hides the "mark complete" button while `isSubmitting` is true (line 128). This means that if a loadMore is in flight, **all mark-complete buttons disappear** from every card simultaneously. A dedicated `isLoadingMore` flag should be used instead.
**Fix:**
```dart
// In MaintenanceState — add:
final bool isLoadingMore;

// In loadMore():
state = state.copyWith(isLoadingMore: true);
// ... on completion:
state = state.copyWith(isLoadingMore: false, ...);
```
And in the card UI, gate the spinner/button on `state.isSubmitting` only (not `isLoadingMore`).

---

### WR-02: `ref.listen` placed inside `build()` in a `ConsumerWidget` — duplicate snackbars

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:29-42`
**Issue:** `ref.listen` is called inside `build()` of a `ConsumerWidget`. Every time the card widget rebuilds (e.g. due to scroll position, theme change, or parent rebuild), a new listener is registered. Riverpod deduplicates listeners per provider but only within the same widget instance. Because `MaintenanceEntryCard` is built in a `ListView.builder`, items can be recycled, and the listener is re-registered on each build call when the widget is first painted. If multiple cards are visible, **all of them** will independently respond to a single `mutationError` change and each show their own snackbar.
**Fix:** Move the listener to a `ConsumerStatefulWidget` and register it in `initState`, or hoist error display to the screen level where a single listener shows one snackbar.

---

### WR-03: `MaintenanceEntryCreate.cost` and `MaintenanceEntryUpdate.cost` typed as `String` but `MaintenanceEntrySummary.cost` is `num`

**File:** `lib/features/items/models/item_models.dart:637` and `lib/features/items/models/item_models.dart:661`
**Issue:** `MaintenanceEntryCreate` and `MaintenanceEntryUpdate` declare `@Default('0') String cost` while `MaintenanceEntrySummary` declares `@JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost`. The create/update request will serialize `cost` as the JSON string `"0"` instead of the number `0`. If the backend expects a numeric field this will cause a 422 Unprocessable Entity or silently store the wrong value.
**Fix:** Change the cost field type in both request models to match the summary model:
```dart
@JsonKey(fromJson: _numFromJson, toJson: _numToJson)
@Default(0) num cost,
```

---

### WR-04: `refresh()` does not reset `status` to `loading` — stale list stays visible during refresh

**File:** `lib/features/maintenance/data/maintenance_controller.dart:170-177`
**Issue:** `refresh()` resets `currentPage` and `hasMore` but does not clear `entries` or reset `status`. It then calls `load()`. Inside `load()`, the status is only changed to `loading` when `state.entries.isEmpty` (line 84-87). Since `refresh()` leaves entries intact, the user never sees a loading indicator during pull-to-refresh — the old list stays visible with no visual feedback that a network request is in progress.
**Fix:** Either clear entries in `refresh()` or unconditionally set status to `loading` in `load()`:
```dart
void refresh() {
  state = state.copyWith(
    entries: const [],   // clear so load() shows spinner
    currentPage: 1,
    hasMore: true,
    clearError: true,
  );
  load();
}
```

---

## Info

### IN-01: `MaintenanceEntrySummary` has both `itemId` (required) and `itemID` (optional, nullable)

**File:** `lib/features/items/models/item_models.dart:334-358`
**Issue:** The model declares `required String itemId` (camelCase) and `String? itemID` (uppercase ID). This is almost certainly a copy-paste error — `itemID` will never be populated by a JSON response that uses `itemId`, and it creates confusion about which field to read.
**Fix:** Remove the redundant `String? itemID` field. If the backend returns a different JSON key, add a `@JsonKey(name: 'itemId')` annotation to the existing `itemId` field instead.

---

### IN-02: `app_en.arb` defines `maintenanceStatusScheduled` but the card uses it only for the badge — the tab label uses `maintenanceTabScheduled` (different key)

**File:** `lib/l10n/app_en.arb:921-922`
**Issue:** Both `maintenanceStatusScheduled: "Scheduled"` and `maintenanceTabScheduled: "Scheduled"` exist with identical values. The badge (`_StatusBadge`) uses `l10n.maintenanceStatusScheduled` while the tab uses `l10n.maintenanceTabScheduled`. These could diverge silently during translation. No bug today, but redundant identical keys are a maintenance hazard.
**Fix:** Consolidate: use `maintenanceTabScheduled` in the badge too, or document why they are intentionally separate.

---

### IN-03: Screen test uses `await tester.pump()` twice without `pumpAndSettle` — fragile async settlement

**File:** `test/features/maintenance/maintenance_screen_test.dart:188-190` (and tests 1, 2)
**Issue:** Tests pump twice (`await tester.pump()` + `await tester.pump()`) expecting the `addPostFrameCallback` → `load()` async chain to settle. This works today but is order-dependent on microtask scheduling. If `load()` internally awaits something that takes more than one microtask frame (e.g. the mock adds a tiny delay), the second `pump()` may not be enough and the test will flap.
**Fix:** Use `await tester.pumpAndSettle()` after triggering async operations, or explicitly `await tester.pump(Duration.zero)` after each async boundary. The test for "Loading state" (test 3) already handles this correctly with a duration; the empty-state tests should do the same.

---

_Reviewed: 2026-05-15T00:00:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
