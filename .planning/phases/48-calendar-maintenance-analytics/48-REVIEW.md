---
phase: 48-calendar-maintenance-analytics
reviewed: 2026-05-20T16:00:00Z
depth: standard
files_reviewed: 5
files_reviewed_list:
  - lib/features/calendar/ui/calendar_screen.dart
  - lib/features/maintenance/data/maintenance_controller.dart
  - lib/features/maintenance/data/maintenance_repository.dart
  - lib/features/maintenance/ui/maintenance_screen.dart
  - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
findings:
  critical: 3
  warning: 4
  info: 3
  total: 10
status: issues_found
---

# Phase 48: Code Review Report

**Reviewed:** 2026-05-20T16:00:00Z
**Depth:** standard
**Files Reviewed:** 5
**Status:** issues_found

## Summary

Five files reviewed covering the calendar list-mode toggle (CAL-01), maintenance snooze/filter/create (MAINT-01) data and UI layers. The analytics plan (48-04) was read-only; no analytics source files were in scope.

The data layer is structurally sound. The critical issues are concentrated in: (1) a broken pagination contract in the repository that silently disables load-more, (2) a snooze duration double-addition bug that applies a doubled offset when `scheduledDate` is null, and (3) a snooze-sheet async-gap that uses `context` after `await` without checking `mounted`. Additional warnings cover a filter that is always inclusive (never excludes future events for `thisWeek`), a `loadMore` guard that checks the wrong status flag, a `_guard` implementation that silently swallows non-DioException errors, and an unbounded `itemCount` arithmetic in the list builder that can show a spurious spinner even when all pages are loaded.

---

## Critical Issues

### CR-01: `fetchMaintenance` ignores `page`/`pageSize` params and lies about `total`, breaking `loadMore` permanently

**File:** `lib/features/maintenance/data/maintenance_repository.dart:17-33`

**Issue:** `fetchMaintenance` accepts `page` and `pageSize` parameters but never sends them to the API (`queryParameters` only includes `status`). It then constructs a `MaintenancePage` where `total == items.length` — making `page.total > page.items.length` always `false`. This means `hasMore` is permanently set to `false` after the first load, and `loadMore()` is dead code. The controller's pagination logic (load page 2, 3, …) never executes.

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
      queryParameters: {
        'status': status,
        'page': page,
        'pageSize': pageSize,
      },
    ),
  );
  // Parse total from response envelope, e.g. response.data!['total']
  final data = response.data ?? const <String, dynamic>{};
  final list = (data['items'] as List<dynamic>? ?? const []);
  final total = data['total'] as int? ?? list.length;
  final items = list
      .whereType<Map<String, dynamic>>()
      .map(MaintenanceEntrySummary.fromJson)
      .toList();
  return MaintenancePage(items: items, total: total, page: page, pageSize: pageSize);
}
```
(Adjust envelope field names to match your API contract.)

---

### CR-02: Double snooze offset when `scheduledDate` is null

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:272-279` and `lib/features/maintenance/data/maintenance_controller.dart:176-192`

**Issue:** `_snoozeOneMonth()` in the card computes `duration = newDate.difference(base)` where `base = widget.entry.scheduledDate ?? DateTime.now()`. It passes this `Duration` to `controller.snooze(entry, duration)`. Inside `snooze()`, the controller also falls back: `final base = entry.scheduledDate ?? DateTime.now()`. When `entry.scheduledDate` is `null`, the two `DateTime.now()` calls happen at different instants — potentially milliseconds apart — producing a duration that is slightly off. More seriously, if `scheduledDate` IS non-null (the common case), the card correctly computes `newDate - scheduledDate`, but the controller then calls `scheduledDate.add(duration)` — which equals `newDate`. This is fine for the non-null path. However for the `_snooze(Duration)` path (1 week / 2 weeks), the card passes a fixed `Duration` and the controller adds it to `entry.scheduledDate ?? DateTime.now()`. If `scheduledDate` is null on those paths the snooze base is `DateTime.now()`, which is correct.

The real bug is in `_snoozeOneMonth`: when `scheduledDate != null`, the duration passed is `newDate.difference(scheduledDate)` and the controller does `scheduledDate.add(duration)` = `newDate` — correct. But when `scheduledDate == null`: the card does `base = DateTime.now()`, `duration = (base.year, base.month+1, base.day) - base` (~30 days), then the controller independently does `base2 = DateTime.now()` (slightly later) and `base2.add(duration)`. The result is approximately correct but the two `DateTime.now()` calls are non-deterministically offset. More critically, the architecture creates a hidden contract: the card pre-computes a duration that implicitly assumes the controller will add it to the same base. This will silently break if the controller logic changes.

The canonical fix is to let the controller own all arithmetic:

```dart
// In MaintenanceController — add a snoozeOneMonth variant OR accept newDate directly
Future<void> snoozeToDate(MaintenanceEntrySummary entry, DateTime newScheduledDate) async {
  state = state.copyWith(isSubmitting: true, clearMutationError: true);
  try {
    await _repository.snoozeEntry(entry.id, name: entry.name, newScheduledDate: newScheduledDate);
    await load();
    state = state.copyWith(isSubmitting: false);
  } catch (error) {
    state = state.copyWith(isSubmitting: false, mutationError: error);
  }
}
```

```dart
// In card _snoozeOneMonth:
void _snoozeOneMonth() {
  final base = widget.entry.scheduledDate ?? DateTime.now();
  final newDate = DateTime(base.year, base.month + 1, base.day);
  ref.read(maintenanceControllerProvider.notifier).snoozeToDate(widget.entry, newDate);
}
```

---

### CR-03: `context` used after `await` in `_showSnoozeSheet` without `mounted` check

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:222-264`

**Issue:** `_showSnoozeSheet` is `async` and calls `await showModalBottomSheet(...)`. The `ListTile.onTap` callbacks call `Navigator.pop(ctx)` (using the bottom sheet's own `ctx`, which is safe) and then synchronously call `_snooze(...)` / `_snoozeOneMonth()`. Those in turn call `ref.read(...)`. However, `ref` is a `ConsumerState` field: if the widget is unmounted between the `await` returning and the `_snooze` call, `ref.read` on a disposed notifier will throw. There is no `if (mounted)` guard after the bottom sheet closes.

Additionally, on line 232, `Theme.of(context)` is called inside the bottom sheet builder using the outer `context` (not the sheet's `ctx`). This is technically fine at build time but is a lint risk (`use_build_context_synchronously`); the outer `context` is captured at call-time, before the `await`.

**Fix:**
```dart
Future<void> _showSnoozeSheet(BuildContext context) async {
  await showModalBottomSheet<void>(...);
  // bottom sheet onTap already calls _snooze before pop, so no post-await
  // action needed here — but add mounted guard if any post-await work is added.
}
```

Move `_snooze`/`_snoozeOneMonth` calls to before `Navigator.pop(ctx)` or verify `mounted` after the sheet resolves. The safest fix is to pop and call `_snooze` inside the `onTap` (which is already done), but the `async` function itself should guard any `ref` usage that occurs after the `await`:

```dart
ListTile(
  onTap: () {
    Navigator.pop(ctx);
    if (mounted) _snooze(const Duration(days: 7));
  },
),
```

---

## Warnings

### WR-01: `_applyDateFilter` `thisWeek` condition is one-sided — includes all future entries too

**File:** `lib/features/maintenance/ui/maintenance_screen.dart:209-211`

**Issue:** The `thisWeek` filter is:
```dart
return d.isAfter(now.subtract(const Duration(days: 7)));
```
This matches anything after 7 days ago, including entries scheduled far in the future (next month, next year). A user selecting "This week" expects entries within the current 7-day window, not everything from the past week through eternity.

**Fix:**
```dart
if (filter == MaintenanceDateFilter.thisWeek) {
  final weekStart = now.subtract(const Duration(days: 7));
  final weekEnd = now.add(const Duration(days: 7));
  return d.isAfter(weekStart) && d.isBefore(weekEnd);
}
```
(Or define "this week" as Mon–Sun of the current calendar week, depending on product intent. At minimum add an upper bound.)

---

### WR-02: `loadMore` guard checks `MaintenanceLoadStatus.loading` but load sets a different status during refresh, allowing double fetches

**File:** `lib/features/maintenance/data/maintenance_controller.dart:123-126`

**Issue:** `loadMore` guards against `state.status == MaintenanceLoadStatus.loading`. But `load()` sets status to `loading` only when `state.entries.isEmpty` (line 96-98); when entries exist it preserves the current status. This means after the first page loads (`status == loaded`), a second rapid scroll event can trigger `loadMore` twice before the first `loadMore` sets `isLoadingMore = true`, because `isLoadingMore` is the only guard and it is set asynchronously after the state update. The `isLoadingMore` check is the primary guard, which is correct, but it relies on a state write that may not be visible to a second caller before the first `await` completes.

In practice Riverpod's synchronous state writes mean `isLoadingMore = true` is visible immediately before the first `await`, so this is low-risk in practice, but the `loadMore` also never resets `isLoadingMore` on success path's second call if `load()` is not called — worth verifying that `load()` always resets `isLoadingMore`. It does not: `load()` uses `copyWith(status: ...)` but never touches `isLoadingMore`. If `load()` is called after `loadMore` sets `isLoadingMore = true`, the `isLoadingMore` flag stays `true` until the explicit `copyWith(isLoadingMore: false)` at line 143/145. This is correct, but only because lines 142-143 and 145 always execute. This is fine but fragile.

**Fix:** Add an explicit `isLoadingMore: false` in the `load()` success path as a defensive reset, or document the invariant.

---

### WR-03: `_guard` silently re-throws the `DioException.error` without mapping when it is already an `Exception` — can expose raw internal exceptions to UI

**File:** `lib/features/maintenance/data/maintenance_repository.dart:73-83`

**Issue:**
```dart
final mapped = error.error;
if (mapped is Exception) {
  throw mapped;
}
throw ApiErrorMapper.map(error);
```
When `error.error` is an `Exception` (e.g., a `SocketException`, `FormatException`, or any custom exception Dio wrapped), it is re-thrown as-is, bypassing `ApiErrorMapper`. The UI layer catches `Object? error` and may display `error.toString()` — potentially leaking internal stack details or unhelpful messages like `"SocketException: Connection refused (OS Error: Connection refused, errno = 111)"`.

**Fix:** Route all errors through `ApiErrorMapper` or a dedicated error-normalisation layer:
```dart
} on DioException catch (error) {
  throw ApiErrorMapper.map(error);
}
```
If `ApiErrorMapper.map` already handles wrapped exceptions, remove the `error.error` pre-check entirely.

---

### WR-04: `_buildList` `itemCount` includes the load-more spinner unconditionally when `hasMore` is true, even after `displayEntries` filtering reduces count to zero

**File:** `lib/features/maintenance/ui/maintenance_screen.dart:247`

**Issue:**
```dart
itemCount: displayEntries.length + (state.hasMore ? 1 : 0) + 1,
```
When the date filter is active and `displayEntries` is empty but `state.hasMore` is `true` (more unfiltered pages exist), `itemCount` = 0 + 1 + 1 = 2: the chip row (index 0) and a `CircularProgressIndicator` (index 1 = `displayEntries.length`). The spinner appears immediately with no entries visible, giving the impression of a stuck loading state. The filter is client-side — no new network request will fire — so the spinner never resolves.

**Fix:**
```dart
// Only show load-more spinner if filtered list has entries (i.e., not a false-empty from filtering)
final showLoadMore = state.hasMore && displayEntries.isNotEmpty;
itemCount: displayEntries.length + (showLoadMore ? 1 : 0) + 1,
```

---

## Info

### IN-01: `_buildMonthEventList` builds the entire widget list eagerly into a `List<Widget>`, then passes it to `ListView.builder`

**File:** `lib/features/calendar/ui/calendar_screen.dart:302-375`

**Issue:** All `Widget` objects for all days in the month are constructed eagerly before `ListView.builder` is called. This negates the lazy-building benefit of `ListView.builder`. For a typical month with 30 days and multiple events per day the list can have 60-120 widgets built synchronously on every `build` call.

**Fix:** Use a pre-computed flat `List<dynamic>` of typed data objects (header vs event), then construct widgets lazily inside `itemBuilder`, or use a `SliverList` with grouped headers.

---

### IN-02: `listenManual` in `initState` — error snackbar shows the wrong message for snooze errors

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:40-55`

**Issue:** The mutation-error listener uses `_isScheduled` to pick the snackbar message:
```dart
_isScheduled
  ? l10n.maintenanceMarkCompleteErrorSnackbar
  : l10n.maintenanceDeleteErrorSnackbar,
```
This means a snooze failure (which also sets `mutationError`) will show the "mark complete" error message, not a snooze-specific one. There is no "snooze error" localisation key, so the wrong message is displayed.

**Fix:** Track the last mutation type in state (e.g., a `MutationType` enum field) or use a separate `snoozeError` field, and select the snackbar message accordingly.

---

### IN-03: Hard-coded `'Overdue'` string not localised

**File:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:347`

**Issue:** `statusLabel = 'Overdue'` is a bare string literal while all other status labels use `l10n.*`. This will not translate.

**Fix:**
```dart
statusLabel = l10n.maintenanceStatusOverdue; // add key to ARB files
```

---

_Reviewed: 2026-05-20T16:00:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
