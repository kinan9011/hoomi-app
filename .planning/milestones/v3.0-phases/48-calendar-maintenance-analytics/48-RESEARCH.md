# Phase 48: Calendar, Maintenance & Analytics - Research

**Researched:** 2026-05-20
**Domain:** Flutter — audit + gap closure for Calendar, Maintenance, Analytics screens
**Confidence:** HIGH (all findings from direct source-file inspection)

---

## Summary

All three features have substantial existing code. This phase is targeted gap closure, not greenfield. The findings below provide a method-by-method and widget-by-widget gap analysis so the planner can produce precise, minimal-change tasks.

**Calendar** — Month view fully works. The toggle currently switches between `CalendarFormat.month` and `CalendarFormat.week`. Replacing it with a `bool _isListMode` flag and rendering a date-grouped list from `eventsByDay` is a ~60-line UI change with zero controller work.

**Maintenance** — `MaintenanceRepository` is missing `snoozeEntry` and there is no create-from-global-screen flow. `MaintenanceEntryCard` already has item-tap via `context.push(AppRoutes.itemDetail(...))` at both the card `InkWell` and the `ActionChip`. The form sheet's `_submit` calls `maintenanceTabControllerProvider(itemId)` — not `maintenanceControllerProvider` — so after create the global screen must reload manually. Date filter is pure client-side; no API change.

**Analytics** — All 7 sections are already wired and rendered: tag donut (§1), location donut (§2), value-over-time line+period (§3), maintenance costs bar (§4), most-expensive list (§5), warranty-expiring list (§6), active lending card (§7). Drill-down via `AnalyticsItemRow` already calls `context.push('/items/${item.id}')`. The only confirmed gap is that `AnalyticsListCard` does not forward an `onTap` override — but tap is already handled inside `AnalyticsItemRow` unconditionally, so drill-down works already. No code changes needed for analytics.

**Primary recommendation:** Phase 48 is almost entirely a Calendar toggle rewrite + Maintenance snooze + create flow. Analytics needs no code changes; the planner should include a verification-only task.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**CAL-01: Calendar List/Agenda View**
- Add list/agenda mode to `CalendarScreen` — toggled via the existing top-right icon button
- List mode replaces the `TableCalendar` widget with a date-grouped flat list of all events in the focused month
- Toggle icon: `view_list_outlined` (month → list) / `calendar_month_outlined` (list → month); replaces current month/week toggle
- No extra data fetch needed — list mode reuses `calState.eventsByDay` already loaded for the focused month
- Event tap in list mode: `context.go('/items/${entry.itemId}')` — identical to month mode behavior
- Week view (CalendarFormat.week) is dropped in favor of the more useful list/agenda view

**MAINT-01: Maintenance Create + Snooze + Date Filter**
- **Create new task**: FAB or AppBar action opens an item picker dialog (searchable) → on item selected, shows `MaintenanceFormSheet(itemId: selectedId)`. The existing form handles create (when `existing` is null).
- **Snooze**: new bottom sheet with 3 chips: "1 week / 2 weeks / 1 month". On select, calls PUT /api/v1/maintenance/{id} with updated `scheduledDate`. Add `snooze(entry, Duration)` to `MaintenanceRepository` and `MaintenanceController`.
- **Date-range filter**: filter chip row above the list in each tab — "All / This week / This month". Client-side filter on `scheduledDate` (or `completedDate` for completed tab). No extra API call.
- **Linked item tap**: already exists on `MaintenanceEntryCard` — no change needed.
- **No overdue tab**: current scheduled/completed split stays.

**ANA-01: Analytics 7-Section Verification + Gap Closure**
- 7 sections to verify/add: all 7 already rendered — verification task only.
- Drill-down: already implemented via `AnalyticsItemRow` `onTap`.
- All sections use `AnalyticsSectionShell` with retry — verified.
- Period filter applies only to value-over-time section — confirmed.

### Claude's Discretion
- Item picker UI: standard `showDialog` with `ListView.builder` of items from existing item list provider. Simple search via `TextField` filtering.
- Snooze bottom sheet: `showModalBottomSheet` with `ChoiceChip`-style rows.
- Date filter chips: `SingleChildScrollView(scrollDirection: Axis.horizontal)` row of `FilterChip` widgets.

### Deferred Ideas (OUT OF SCOPE)
- Condition distribution, label stats, purchase date histogram
- Calendar: multi-month list view
- Maintenance: server-side pagination
- Analytics: cross-section filtering
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Calendar list mode toggle | UI (CalendarScreen local state) | — | Pure view-layer: reuses existing eventsByDay data |
| Calendar list rendering | UI (CalendarScreen) | CalendarController (data) | eventsByDay already loaded; no new API calls |
| Maintenance snooze API call | Repository (MaintenanceRepository) | Controller (MaintenanceController) | Follows PUT /api/v1/maintenance/{id} pattern |
| Maintenance snooze UI | UI (SnoozeSheet + EntryCard action) | Controller | Bottom sheet → controller.snooze() |
| Maintenance create flow | UI (ItemPickerDialog + FormSheet) | Controller (maintenanceTabControllerProvider) | Form sheet calls tab controller, then global screen reloads |
| Maintenance date filter | UI (MaintenanceScreen local state) | — | Client-side filter; no API call |
| Analytics section rendering | Already complete | — | All 7 sections wired; verification only |

---

## Gap Analysis: Method by Method, Widget by Widget

### CAL-01: Calendar — What Exists vs What's Missing

**Exists (do not change):**
- `_calendarFormat` local `CalendarFormat` state — **replace with `_isListMode` bool**
- `_buildCalendar()` — `TableCalendar` with month/week format, `onFormatChanged: null` (format already locked out of widget's own control)
- `_buildDayEventList()` — renders events for `_selectedDay` only; shown below the calendar in month mode
- `_buildFormatToggle()` — currently toggles `CalendarFormat.month ↔ CalendarFormat.week`
- `CalendarEventCard` — fully implemented: `onTap` param, item name, status dot, date. **No changes needed.**
- `_eventLoader()` uses UTC-normalized key: `DateTime.utc(day.year, day.month, day.day)`

**Missing (must add):**
| Gap | Implementation |
|-----|---------------|
| `_isListMode` bool replacing `_calendarFormat` week mode | Replace `CalendarFormat _calendarFormat = CalendarFormat.week` with `bool _isListMode = false` |
| Toggle icon logic | `_isListMode ? Icons.calendar_month_outlined : Icons.view_list_outlined` |
| Toggle action | `setState(() => _isListMode = !_isListMode)` |
| List mode widget branch | When `_isListMode`, replace `_buildCalendar()` + divider + day-label header with `_buildMonthEventList()` |
| `_buildMonthEventList()` | Iterate `calState.eventsByDay.keys.toList()..sort()`, render date header + `CalendarEventCard` per entry; use same `SliverList` pattern |
| Month heading in list mode | `Text(DateFormat('MMMM yyyy').format(_focusedDay))` with prev/next chevrons to change focused month (reuse `_onPageChanged`) |

**Data shape for list mode:**
```dart
// eventsByDay is Map<DateTime, List<MaintenanceEntrySummary>>
// Keys are UTC-normalized: DateTime.utc(y, m, d)
final sortedDays = calState.eventsByDay.keys
    .where((k) => k.year == _focusedDay.year && k.month == _focusedDay.month)
    .toList()..sort();
```
No extra fetch — `loadMonth(_focusedDay)` already populates the full month.

**CalendarEventCard — confirmed complete:**
- Constructor: `CalendarEventCard({required entry, VoidCallback? onTap})`
- `onTap` is wired via `InkWell(onTap: () => onTap?.call())`
- Already used in month mode: `onTap: () => context.go('/items/${entry.itemId}')`
- List mode uses identical call.

---

### MAINT-01: Maintenance — What Exists vs What's Missing

#### MaintenanceRepository — existing methods:
| Method | Endpoint | Status |
|--------|----------|--------|
| `fetchMaintenance({status, page, pageSize})` | GET /api/v1/maintenance | EXISTS |
| `markComplete(entryId, {name})` | PUT /api/v1/maintenance/{id} | EXISTS |
| `deleteEntry(entryId)` | DELETE /api/v1/maintenance/{id} | EXISTS |
| `snoozeEntry(entryId, newDate)` | PUT /api/v1/maintenance/{id} | **MISSING** |

**snoozeEntry implementation pattern** (mirrors `markComplete`):
```dart
Future<MaintenanceEntrySummary> snoozeEntry(
  String entryId, {
  required String name,
  required DateTime newScheduledDate,
}) async {
  final response = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      '/api/v1/maintenance/$entryId',
      data: {
        'name': name,
        'scheduledDate': newScheduledDate.toUtc().toIso8601String(),
      },
    ),
  );
  return MaintenanceEntrySummary.fromJson(response.data ?? const {});
}
```
Backend API contract (from web frontend `completeEntry`): PUT /api/v1/maintenance/{id} accepts `name`, `scheduledDate`, `completedDate`, `description`, `cost`, `recurringIntervalDays`. Sending only `name` + `scheduledDate` is valid (web frontend does this for complete, same pattern for snooze).

#### MaintenanceController — existing methods:
| Method | Status |
|--------|--------|
| `load()` | EXISTS |
| `loadMore()` | EXISTS |
| `switchTab(tab)` | EXISTS |
| `markComplete(entry)` | EXISTS |
| `deleteEntry(entryId)` | EXISTS |
| `refresh()` | EXISTS |
| `snooze(entry, Duration)` | **MISSING** |

**snooze implementation:**
```dart
Future<void> snooze(MaintenanceEntrySummary entry, Duration duration) async {
  state = state.copyWith(isSubmitting: true, clearMutationError: true);
  try {
    final newDate = (entry.scheduledDate ?? DateTime.now()).add(duration);
    await _repository.snoozeEntry(entry.id, name: entry.name, newScheduledDate: newDate);
    await load();
    state = state.copyWith(isSubmitting: false);
  } catch (error) {
    state = state.copyWith(isSubmitting: false, mutationError: error);
  }
}
```
For "1 month" snooze: use `DateTime(date.year, date.month + 1, date.day)` not `.add(Duration(days: 30))` — matches web frontend `recurringIntervalDays` intent.

#### MaintenanceEntryCard — existing actions:
| Action | Status |
|--------|--------|
| Item tap (card InkWell) | EXISTS — `onTap: () => context.push(AppRoutes.itemDetail(entry.itemId))` |
| Item tap (ActionChip) | EXISTS — `onPressed: () => context.push(AppRoutes.itemDetail(entry.itemId))` |
| Mark complete button | EXISTS (scheduled only) |
| Edit button → `MaintenanceFormSheet` | EXISTS |
| Delete button + confirm dialog | EXISTS |
| Snooze button | **MISSING** |

**Snooze button placement:** Add `IconButton(icon: Icon(Icons.snooze), ...)` in the footer `Row`, between the mark-complete button and edit button. Tapping opens `_showSnoozeSheet(context)`.

**Snooze bottom sheet:**
```dart
Future<void> _showSnoozeSheet(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    builder: (_) => _SnoozeSheet(entry: widget.entry),
  );
}
```
`_SnoozeSheet` is a new private widget (or inline in the card file) with 3 `ListTile` rows:
- "1 week" → `controller.snooze(entry, const Duration(days: 7))`
- "2 weeks" → `controller.snooze(entry, const Duration(days: 14))`
- "1 month" → `controller.snooze(entry, _oneMonth(entry.scheduledDate))`

Where `_oneMonth(date)` computes `DateTime(d.year, d.month + 1, d.day)`.

#### MaintenanceScreen — missing: Create FAB + Date Filter

**FAB (add to `MaintenanceScreen.build`):**
```dart
Scaffold(
  floatingActionButton: FloatingActionButton(
    onPressed: () => _showItemPicker(context),
    child: const Icon(Icons.add),
  ),
  body: ...
)
```

**Item picker dialog (`_showItemPicker`):**
```dart
Future<void> _showItemPicker(BuildContext context) async {
  final itemId = await showDialog<String>(
    context: context,
    builder: (_) => const _ItemPickerDialog(),
  );
  if (itemId != null && context.mounted) {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => MaintenanceFormSheet(itemId: itemId),
    );
    if (context.mounted) {
      ref.read(maintenanceControllerProvider.notifier).load();
    }
  }
}
```

**Item picker provider:** Use `itemsControllerProvider` (from `lib/features/items/data/items_controller.dart`). The controller exposes `ItemsState` with an `entries` list. For the picker dialog, call `ref.read(itemsRepositoryProvider).fetchItems(ItemsQuery(...))` directly to avoid coupling to the full items list controller state. Use a local `FutureProvider` inside the dialog, or load once in `initState`.

**ItemPickerDialog pattern:**
```dart
// Local FutureProvider for the dialog scope
final _itemsPickerProvider = FutureProvider<List<ItemSummary>>((ref) =>
  ref.read(itemsRepositoryProvider).fetchItems(
    ItemsQuery(page: 1, pageSize: 100),
  ).then((p) => p.items),
);
```
Then `TextField` filters `items.where((i) => i.name.toLowerCase().contains(query))`.

**Note:** `MaintenanceFormSheet._submit()` calls `maintenanceTabControllerProvider(itemId)` — the per-item controller — not `maintenanceControllerProvider`. After the sheet pops, the global screen **must** call `ref.read(maintenanceControllerProvider.notifier).load()` to reflect the new entry. This is already handled in the `_showItemPicker` pattern above.

#### Date Filter — client-side, no API change

Add `MaintenanceDateFilter` enum to `maintenance_controller.dart`:
```dart
enum MaintenanceDateFilter { all, thisWeek, thisMonth }
```

Add `dateFilter` field to `MaintenanceState` (default `all`). Add `setDateFilter(MaintenanceDateFilter)` to controller (updates state, no reload needed). In `_MaintenanceTabBody._buildList`, apply client-side filter before rendering:

```dart
List<MaintenanceEntrySummary> _applyDateFilter(
  List<MaintenanceEntrySummary> entries,
  MaintenanceDateFilter filter,
  MaintenanceFilterStatus tab,
) {
  if (filter == MaintenanceDateFilter.all) return entries;
  final now = DateTime.now();
  final dateField = (MaintenanceEntrySummary e) =>
      tab == MaintenanceFilterStatus.completed ? e.completedDate : e.scheduledDate;
  return entries.where((e) {
    final d = dateField(e);
    if (d == null) return false;
    if (filter == MaintenanceDateFilter.thisWeek) {
      return d.isAfter(now.subtract(const Duration(days: 7)));
    }
    return d.year == now.year && d.month == now.month;
  }).toList();
}
```

Filter chip row added **above** the `ListView.builder` in `_buildList`, inside the `RefreshIndicator`:
```dart
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(children: [
    FilterChip(label: Text('All'), selected: filter == all, ...),
    FilterChip(label: Text('This week'), selected: filter == thisWeek, ...),
    FilterChip(label: Text('This month'), selected: filter == thisMonth, ...),
  ]),
)
```

---

### ANA-01: Analytics — Full Verification

**All 7 sections confirmed COMPLETE — no code changes needed.**

| # | Section | Widget | State field | Controller method | Screen line | Status |
|---|---------|--------|-------------|-------------------|-------------|--------|
| 1 | Value by Category | `AnalyticsDonutCard` | `state.tagStats` | `reloadTagStats()` | 65-76 | COMPLETE |
| 2 | Value by Location | `AnalyticsDonutCard` | `state.locationStats` | `reloadLocationStats()` | 78-90 | COMPLETE |
| 3 | Total Value Over Time | `AnalyticsLineCard` + period chips | `state.valueOverTime` | `reloadValueOverTime()` | 92-109 | COMPLETE |
| 4 | Maintenance Costs | `AnalyticsBarCard` | `state.maintenanceCosts` | `reloadMaintenanceCosts()` | 111-120 | COMPLETE |
| 5 | Most Expensive Items | `AnalyticsListCard(showRank: true)` | `state.mostExpensive` | `reloadMostExpensive()` | 122-132 | COMPLETE |
| 6 | Warranty Expiring | `AnalyticsListCard(warrantyMode: true)` | `state.warrantyExpiring` | `reloadWarrantyExpiring()` | 134-148 | COMPLETE |
| 7 | Active Lending | `AnalyticsLentCard` (standalone, no shell) | `state.activeLending` | `reloadActiveLending()` | 150-155 | COMPLETE |

**Drill-down confirmation:**
- `AnalyticsItemRow` (used by `AnalyticsListCard` for sections 5+6): `InkWell(onTap: () => context.push('/items/${item.id}'))` — line 29 of `analytics_item_row.dart`. **Already implemented.**
- `AnalyticsLentCard` (section 7): "View all" button calls `context.push('/items?lendingStatus=lent')`. No per-item drill-down (count only).

**Controller confirmation:**
- `AnalyticsController.load()` calls `_loadActiveLending()` via `Future.wait([...])` — all 7 loaded in parallel on init.
- `analyticsControllerProvider` uses `..load()` in the provider factory — loads on first watch. No `initState` trigger needed.

**Repository confirmation — all 7 endpoints implemented:**
| Method | Endpoint |
|--------|----------|
| `fetchTagStats()` | GET /api/v1/groups/statistics/tags |
| `fetchLocationStats()` | GET /api/v1/groups/statistics/locations |
| `fetchMostExpensive()` | GET /api/v1/groups/statistics/most-expensive?limit=10 |
| `fetchWarrantyExpiring()` | GET /api/v1/groups/statistics/warranty-expiring?days=30 |
| `fetchActiveLending()` | GET /api/v1/lending/active-count |
| `fetchMaintenanceCosts()` | GET /api/v1/groups/statistics/maintenance-costs?months=12 |
| `fetchPurchasePrice(start,end)` | GET /api/v1/groups/statistics/purchase-price?start=&end= |

**Analytics task for Phase 48:** Single verification task — run app, visually confirm all 7 sections render with data, confirm tap navigation works. No code changes.

---

## Standard Stack

No new packages needed. All required widgets, controllers, and patterns already exist.

| Existing Tool | Used For |
|---------------|----------|
| `table_calendar` | Existing month-mode calendar — keep for month mode |
| `go_router` (`context.go` / `context.push`) | Navigation in list mode event tap + analytics drill-down |
| `flutter_riverpod` `StateNotifier` | MaintenanceController snooze addition |
| `showModalBottomSheet` | Snooze sheet |
| `showDialog` | Item picker dialog |
| `FilterChip` | Date filter chips in maintenance |
| `FloatingActionButton` | Create-maintenance trigger |
| `freezed` / `build_runner` | No new models needed — `MaintenanceEntryUpdate` already has `scheduledDate` field |

---

## Backend API Contracts

### Snooze — PUT /api/v1/maintenance/{id}

Verified from web frontend `completeEntry` + `MaintenanceRepository.markComplete` pattern. Same endpoint, different fields sent.

**Request body (snooze):**
```json
{
  "name": "Oil Change",
  "scheduledDate": "2026-06-27T00:00:00.000Z"
}
```
All fields in `MaintenanceEntryUpdate` are required by the web frontend but the backend appears to accept partial updates (web sends all fields). Safest: send `name` + `scheduledDate`; omit `completedDate` to leave completion status unchanged. `includeIfNull: false` in `MaintenanceEntryUpdate` means null fields are omitted from JSON.

**Response:** `MaintenanceEntrySummary` JSON (same shape as fetch response).

### Create — POST /api/v1/items/{itemId}/maintenance

Verified from `ItemsRepository.createMaintenanceEntry` (line 338) and `MaintenanceTabController.createEntry`. This is the correct endpoint for global-screen create — must pick an item first.

**Request body:**
```json
{
  "name": "Filter Replacement",
  "scheduledDate": "2026-06-01T00:00:00.000Z",
  "cost": 0,
  "description": null
}
```

---

## Architecture Patterns

### Calendar List Mode — Pattern

```
CalendarScreen (ConsumerStatefulWidget)
├── bool _isListMode = false          // replaces CalendarFormat week
├── _buildFormatToggle()              // icon flips: view_list ↔ calendar_month
├── if (!_isListMode)
│   ├── _buildCalendar()              // TableCalendar (unchanged)
│   └── _buildDayEventList()         // selected-day events (unchanged)
└── if (_isListMode)
    ├── _buildListModeHeader()        // "May 2026" + prev/next chevrons
    └── _buildMonthEventList()        // sorted keys → date headers + CalendarEventCards
```

**`_buildMonthEventList()` sliver structure:**
```dart
// Returns a Sliver
final sortedDays = calState.eventsByDay.entries
    .where((e) => e.key.year == _focusedDay.year && e.key.month == _focusedDay.month)
    .toList()..sort((a, b) => a.key.compareTo(b.key));

return SliverList(delegate: SliverChildBuilderDelegate((ctx, i) {
  // Every entry is either a date header or an event card
  // Build a flat list of (DateTime header, entry) pairs
}, childCount: ...));
```

### Maintenance Snooze Sheet — Pattern

Follows existing `_confirmDelete` / `MaintenanceFormSheet` bottom-sheet pattern:
```dart
showModalBottomSheet(
  context: context,
  builder: (ctx) => SafeArea(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      ListTile(title: Text('1 week'), onTap: () {
        Navigator.pop(ctx);
        controller.snooze(entry, const Duration(days: 7));
      }),
      ListTile(title: Text('2 weeks'), onTap: () { ... }),
      ListTile(title: Text('1 month'), onTap: () { ... }),
    ]),
  ),
);
```

---

## Routing / Integration

**No new routes needed.** Confirmed from `app_router.dart`:
- `/calendar` → `CalendarScreen` exists
- `/maintenance` → `MaintenanceScreen` exists
- `/analytics` → `AnalyticsScreen` exists
- Item detail: `AppRoutes.itemDetail(id)` exists and used throughout

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Item search/filter in picker | Custom search API | Client-side `where()` on fetched list | 100 items fits in memory; no backend search needed |
| Snooze date arithmetic | Custom month math | `DateTime(y, m+1, d)` (Dart handles overflow) | Dart DateTime constructor handles month > 12 |
| Bottom sheet scaffold | Custom overlay | `showModalBottomSheet` | Already used in 4 places in codebase |
| Analytics section wrapper | Custom loader/error | `AnalyticsSectionShell` | Already handles loading/error/empty/retry |

---

## Common Pitfalls

### Pitfall 1: FormSheet calls wrong controller after global-screen create
**What goes wrong:** `MaintenanceFormSheet._submit()` calls `maintenanceTabControllerProvider(itemId)` (per-item controller), not `maintenanceControllerProvider` (global screen controller). After create, global screen shows stale list.
**Prevention:** After the sheet pops, caller (`_showItemPicker` in `MaintenanceScreen`) explicitly calls `ref.read(maintenanceControllerProvider.notifier).load()`.

### Pitfall 2: Calendar list mode shows wrong month's events
**What goes wrong:** `eventsByDay` map contains all months loaded during the session. Without filtering by `_focusedDay.year`/`.month`, list shows events from previously viewed months.
**Prevention:** Filter `calState.eventsByDay.entries` by `e.key.year == _focusedDay.year && e.key.month == _focusedDay.month` before building list.

### Pitfall 3: Snooze on entry with null scheduledDate
**What goes wrong:** `entry.scheduledDate?.add(duration)` returns null; snooze sets date to null.
**Prevention:** Use `(entry.scheduledDate ?? DateTime.now()).add(duration)`.

### Pitfall 4: Date filter hides all entries when completed tab uses scheduledDate
**What goes wrong:** Completed entries may have null `scheduledDate`; filtering completed tab by `scheduledDate` hides all.
**Prevention:** Completed tab filter uses `completedDate`; scheduled tab uses `scheduledDate`. Verified: `MaintenanceEntrySummary` has both fields.

### Pitfall 5: MaintenanceState missing `dateFilter` field breaks copyWith
**What goes wrong:** Adding `dateFilter` to `MaintenanceState` without updating `copyWith` causes compile error.
**Prevention:** Add `MaintenanceDateFilter? dateFilter` parameter to both the constructor and `copyWith`. Default: `MaintenanceDateFilter.all`.

### Pitfall 6: Calendar toggle tooltip not updated
**What goes wrong:** Current tooltip says "Switch to week view" / "Switch to month view". After replacing with list mode, tooltip must say "Switch to list view" / "Switch to month view".
**Prevention:** Update tooltip strings in `_buildFormatToggle`.

---

## Build Runner Concerns

**No new freezed models needed.** All required models exist:
- `MaintenanceEntrySummary` — has `scheduledDate`, `completedDate`, `name`, `cost`, `description`, `itemName`, `itemId`
- `MaintenanceEntryUpdate` — has `scheduledDate` field with `includeIfNull: false`; snooze sends this directly
- `MaintenanceDateFilter` enum — plain Dart enum, no freezed/build_runner needed

`build_runner` only needed if `MaintenanceState` is converted to freezed (it currently is not — it uses manual `copyWith`). No conversion planned.

---

## Web Frontend Parity — Maintenance Gap Summary

Web `MaintenanceListView.vue` provides:
- Scheduled / Completed / Both filter buttons → Flutter has Scheduled/Completed tabs. "Both" not needed per CONTEXT.md.
- Create button (item-scoped only, hidden on global screen) → Flutter needs FAB for global create.
- Edit → EXISTS in Flutter.
- Complete → EXISTS in Flutter.
- Delete → EXISTS in Flutter.
- Stats cards (count, total cost, average) → NOT in Flutter; not in scope for Phase 48.
- Snooze → NOT in web frontend either; Flutter is adding it (new feature).

---

## Validation Architecture

### Phase Requirements → Test Map

| Req | Behavior | Test Type | Notes |
|-----|----------|-----------|-------|
| CAL-01 | List mode renders all month events grouped by date | Widget test | Pump `CalendarScreen` with mock `eventsByDay` |
| CAL-01 | Toggle switches between month calendar and list | Widget test | Verify `TableCalendar` absent in list mode |
| MAINT-01 | `snoozeEntry` sends PUT with updated scheduledDate | Unit test | Mock Dio, verify request body |
| MAINT-01 | `snooze()` controller method calls repository + reloads | Unit test | Mock repository |
| MAINT-01 | Date filter chip filters entries client-side | Widget test | Pump tab body with mixed-date entries |
| MAINT-01 | FAB → item picker → form sheet → creates entry | Integration / manual | Requires real API |
| ANA-01 | All 7 sections visible with data | Manual verification | No code change |

---

## Environment Availability

Step 2.6: SKIPPED — Phase is code-only changes. No new external dependencies, CLI tools, or services introduced. All required packages already in `pubspec.yaml`.

---

## Open Questions

1. **Snooze on completed entries?**
   - The snooze button in `MaintenanceEntryCard` should show only when `_isScheduled` (not completed) — matches the "mark complete" button guard. Recommend: same `if (_isScheduled)` guard.

2. **Item picker: page size**
   - Fetching `pageSize: 100` covers most collections. If a collection has >100 items, picker will miss some. The CONTEXT.md says "simple search"; paginating the picker is deferred.

3. **Filter chip state: per-tab or shared?**
   - The date filter should reset when switching tabs (scheduled → completed use different date fields). Recommend: store `dateFilter` in `MaintenanceState` (shared); `switchTab()` resets it to `all`.

---

## Sources

### PRIMARY (HIGH confidence — direct source inspection)
- `lib/features/calendar/ui/calendar_screen.dart` — full read, all methods mapped
- `lib/features/calendar/ui/widgets/calendar_event_card.dart` — full read
- `lib/features/maintenance/data/maintenance_repository.dart` — full read, method inventory
- `lib/features/maintenance/data/maintenance_controller.dart` — full read, state + method inventory
- `lib/features/maintenance/ui/maintenance_screen.dart` — full read
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — full read, action inventory
- `lib/features/items/ui/widgets/maintenance_form_sheet.dart` — full read, controller call pattern
- `lib/features/items/data/maintenance_tab_controller.dart` — full read, create/update API
- `lib/features/analytics/ui/analytics_screen.dart` — full read, all 7 sections mapped
- `lib/features/analytics/data/analytics_controller.dart` — full read, load() confirmed
- `lib/features/analytics/data/analytics_repository.dart` — full read, all 7 endpoints
- `lib/features/analytics/models/analytics_models.dart` — full read
- `lib/features/analytics/ui/widgets/analytics_list_card.dart` — full read
- `lib/features/analytics/ui/widgets/analytics_lent_card.dart` — full read
- `lib/features/analytics/ui/widgets/analytics_item_row.dart` — full read, onTap confirmed
- `lib/features/items/data/items_repository.dart` — partial read (fetchItems, createMaintenanceEntry)
- `lib/features/items/models/item_models.dart` — partial read (MaintenanceEntrySummary, EntryCreate, EntryUpdate)
- `lib/core/routing/app_router.dart` — partial read, route existence confirmed
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/components/Maintenance/ListView.vue` — full read, web parity analysis

---

## Metadata

**Confidence breakdown:**
- Calendar gap analysis: HIGH — full source read, exact line references
- Maintenance gap analysis: HIGH — all methods inventoried from source
- Analytics gap analysis: HIGH — all 7 sections verified in source
- Backend API contracts: HIGH — inferred from existing identical pattern (`markComplete`) + web frontend source
- Item picker approach: MEDIUM — Claude's Discretion; `fetchItems` API confirmed from source

**Research date:** 2026-05-20
**Valid until:** 2026-06-20 (stable codebase; no fast-moving dependencies)
