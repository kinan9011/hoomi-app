# Phase 19: Calendar Screen — Research

**Researched:** 2026-05-16
**Domain:** Flutter calendar widget (table_calendar), Riverpod StateNotifier, go_router, maintenance API
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **API**: Reuse `maintenanceRepository` (existing `MaintenancePage`/`MaintenanceEntrySummary`) — fetch all pages eagerly when month changes
- **Loading**: Load all pages for visible month range, cache by month in `CalendarController`
- **Controller**: New `CalendarController` + `CalendarRepository` in `features/calendar/data/` — mirrors Phase 16 maintenance feature structure (not reusing `maintenanceControllerProvider`)
- **Default view**: Month view on open
- **Event markers**: Colored dots — scheduled = `HoomiColors.primary`, completed = `Colors.green` — max 1 dot per status type per day
- **Drawer placement**: `pinnedModuleDestinations` after templates entry, `Icons.calendar_today_outlined`
- **Day content**: List of events for selected day below calendar widget
- **Event tap**: Navigate to `/items/:id` directly — no intermediate bottom sheet
- **Month/week toggle**: AppBar action icon, `Icons.view_week_outlined` / `Icons.calendar_month_outlined`
- **Empty day state**: Inline text "No maintenance on [date]" — not hidden
- **Dependency**: `table_calendar: ^3.1.3` to pubspec.yaml

### Claude's Discretion
- None captured

### Deferred Ideas (OUT OF SCOPE)
- None captured
</user_constraints>

---

## Summary

Phase 19 adds a read-only calendar aggregation screen that shows all maintenance entries across all items, organized by date. The screen uses `table_calendar ^3.1.3` (current stable: 3.2.0 — `^3.1.3` resolves to it). Data comes from the existing `/api/v1/maintenance` endpoint, which does **not** support date-range filtering — all filtering is client-side after eagerly loading all pages for the visible month.

The feature is fully greenfield: no `/calendar` route exists, no calendar navigation destination exists, no `features/calendar/` directory exists, and no `calendarModule` ARB key exists. The pattern mirrors the Phase 18 templates feature exactly: `StateNotifier` + `Repository` + `Screen` widget with `LoadingView`/`ErrorView`/`EmptyStateView` from core.

A critical finding: `ItemDetailScreen` uses `DefaultTabController(length: 5)` with **no `initialIndex` parameter** (comment `D-04: no initialIndex — always starts at 0`). Tab deep-linking to the maintenance tab is not supported. The UI-SPEC correctly defers this: use `context.go('/items/${entry.itemId}')` which opens the Details tab by default.

**Primary recommendation:** Build `CalendarRepository` that calls `fetchMaintenance(status: 'scheduled')` and `fetchMaintenance(status: 'completed')` paginating until `hasMore == false`, merging results into a `Map<DateTime, List<MaintenanceEntrySummary>>` keyed by date (UTC, time stripped). `CalendarController` caches loaded months by `DateTime(year, month)` key.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Calendar widget rendering | Browser / Client (Flutter Widget) | — | TableCalendar is a pure widget; no server interaction |
| Event data loading | API / Backend (via Repository) | — | Calls `/api/v1/maintenance` |
| Month caching | Frontend (CalendarController state) | — | Map<DateTime, List<...>> held in StateNotifier state |
| Date-range filtering | Frontend (client-side) | — | API has no date filter params — filter after fetching |
| Navigation to item detail | Browser / Client (go_router) | — | `context.go('/items/$id')` — pure client routing |
| Localization | Frontend (ARB + l10n) | — | 11 new keys in app_en.arb |

---

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `table_calendar` | `^3.1.3` (resolves to 3.2.0) | Calendar widget | Only battle-tested Flutter calendar; official pub.dev package |
| `flutter_riverpod` | `^2.6.1` (already in pubspec) | State management | Project standard — all controllers use StateNotifier |
| `go_router` | `^14.8.1` (already in pubspec) | Navigation | Project standard — all routes use GoRouter |
| `intl` | `^0.20.2` (already in pubspec) | Date formatting | Project standard — already used in maintenance cards |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `dio` | `^5.7.0` (already in pubspec) | HTTP client | CalendarRepository uses same `dioProvider` as MaintenanceRepository |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| `table_calendar` | `flutter_calendar_view` | More snippets but heavier; `table_calendar` is the locked decision |
| Eager all-page fetch | Date-range API param | API has no date filter — client-side is the only option |

**Installation (new dependency only):**
```bash
flutter pub add table_calendar
# or manually add to pubspec.yaml: table_calendar: ^3.1.3
```

**Version verification:** `table_calendar` latest stable is **3.2.0** as of 2026-05-16. [VERIFIED: pub.dev API] The constraint `^3.1.3` resolves to `3.2.0` (semver-compatible). No breaking changes between 3.1.3 and 3.2.0. Use `^3.1.3` as locked in CONTEXT.md.

---

## Architecture Patterns

### System Architecture Diagram

```
User taps Calendar in drawer
        │
        ▼
CalendarScreen (ConsumerStatefulWidget)
        │
        ├─ watch(calendarControllerProvider)
        │         │
        │         ▼
        │   CalendarController (StateNotifier<CalendarState>)
        │         │  cache: Map<DateTime, List<MaintenanceEntrySummary>>
        │         │  current month key: DateTime(year, month)
        │         │
        │         ▼
        │   CalendarRepository
        │         │  fetchMaintenance(status='scheduled', page=N)
        │         │  fetchMaintenance(status='completed', page=N)
        │         │  paginate until total <= fetched
        │         │
        │         ▼
        │   /api/v1/maintenance  (existing endpoint)
        │
        ├─ TableCalendar widget
        │      eventLoader: (day) → entries for day from cached map
        │      markerBuilder: → colored dots per status
        │      onPageChanged: → controller.loadMonth(newMonth)
        │      onDaySelected: → setState _selectedDay
        │
        └─ _DayEventList
               │  entries for _selectedDay
               └─ CalendarEventCard.onTap → context.go('/items/$itemId')
```

### Recommended Project Structure
```
lib/features/calendar/
├── data/
│   ├── calendar_repository.dart    # fetches + paginates maintenance API
│   └── calendar_controller.dart    # StateNotifier, month cache
└── ui/
    ├── calendar_screen.dart         # ConsumerStatefulWidget
    └── widgets/
        └── calendar_event_card.dart # read-only card, adapted from MaintenanceEntryCard
```

### Pattern 1: CalendarRepository — All-Page Fetch
**What:** Fetch all pages for a given status by looping until `page.total <= accumulated.length`
**When to use:** Whenever the API lacks date-range filtering (confirmed for `/api/v1/maintenance`)

```dart
// Source: mirrors maintenance_repository.dart pattern [VERIFIED: codebase]
Future<List<MaintenanceEntrySummary>> fetchAllForMonth({
  required String status,
}) async {
  final allItems = <MaintenanceEntrySummary>[];
  int page = 1;
  const pageSize = 50;
  while (true) {
    final result = await _fetchMaintenance(status: status, page: page, pageSize: pageSize);
    allItems.addAll(result.items);
    if (allItems.length >= result.total) break;
    page++;
  }
  return allItems;
}
```

**Note:** The maintenance API accepts `status` param with values `'scheduled'` and `'completed'` only. No date filter param exists. [VERIFIED: codebase — maintenance_repository.dart line 18-28]

### Pattern 2: CalendarController — Month Cache
**What:** StateNotifier that caches loaded months, avoids re-fetching on swipe-back
**When to use:** Calendar page changes trigger `onPageChanged`

```dart
// Source: mirrors MaintenanceController pattern [VERIFIED: codebase]
class CalendarState {
  const CalendarState({
    required this.status,
    required this.eventsByDay,
    required this.loadedMonths,
    this.error,
  });
  const CalendarState.initial()
      : status = CalendarLoadStatus.initial,
        eventsByDay = const {},
        loadedMonths = const {},
        error = null;

  final CalendarLoadStatus status;
  final Map<DateTime, List<MaintenanceEntrySummary>> eventsByDay; // key: DateTime(y,m,d) UTC
  final Set<DateTime> loadedMonths;  // key: DateTime(y,m) UTC
  final Object? error;
}
```

Cache check before fetch:
```dart
Future<void> loadMonth(DateTime month) async {
  final key = DateTime.utc(month.year, month.month);
  if (state.loadedMonths.contains(key)) return; // cache hit
  // ... fetch and merge
}
```

### Pattern 3: table_calendar eventLoader
**What:** Synchronous callback that returns events for a given day from already-loaded map
**When to use:** All TableCalendar event display

```dart
// Source: Context7 /aleksanderwozniak/table_calendar [VERIFIED]
List<MaintenanceEntrySummary> _getEventsForDay(DateTime day) {
  final key = DateTime.utc(day.year, day.month, day.day);
  return state.eventsByDay[key] ?? [];
}
// passed to TableCalendar:
eventLoader: _getEventsForDay,
```

**Critical:** DateTime keys must be UTC-normalized (strip time component). Use `DateTime.utc(y, m, d)` consistently when building the map and when looking up. `isSameDay` from table_calendar handles local/UTC comparison for display but map keys must be consistent.

### Pattern 4: markerBuilder — Custom Colored Dots
**What:** CalendarBuilders.markerBuilder returning a Row of colored dots
**When to use:** Custom marker appearance (replaces default black dots)

```dart
// Source: Context7 /aleksanderwozniak/table_calendar dowBuilder pattern [VERIFIED]
Widget? _markerBuilder(BuildContext context, DateTime day, List<dynamic> events) {
  if (events.isEmpty) return null;
  final entries = events.cast<MaintenanceEntrySummary>();
  final hasScheduled = entries.any((e) => e.completedDate == null);
  final hasCompleted = entries.any((e) => e.completedDate != null);
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (hasScheduled) ...[
        _dot(HoomiColors.primary),
        if (hasCompleted) const SizedBox(width: 4),
      ],
      if (hasCompleted) _dot(Colors.green),
    ],
  );
}

Widget _dot(Color color) => Container(
  width: 6, height: 6,
  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
);
```

### Pattern 5: go_router Route Registration
**What:** Adding `/calendar` as a top-level GoRoute inside the StatefulShellRoute branch
**When to use:** All new module screens

```dart
// Source: app_router.dart lines 204-209 (templates pattern) [VERIFIED: codebase]
GoRoute(
  path: AppRoutes.calendar,
  builder: (context, state) => const CalendarScreen(),
),
// AppRoutes:
static const calendar = '/calendar';
// _protectedPaths set:
AppRoutes.calendar,
```

Add to the **first** `StatefulShellBranch` (same branch as `/maintenance` and `/templates`).

### Pattern 6: Navigation Destination Registration
**What:** `HoomiNavigationDestination` const added to `pinnedModuleDestinations` after `templates`
**When to use:** All drawer module destinations

```dart
// Source: navigation_destinations.dart lines 98-105 (templates pattern) [VERIFIED: codebase]
HoomiNavigationDestination(
  id: 'calendar',
  route: '/calendar',
  icon: Icons.calendar_today_outlined,
  section: HoomiDestinationSection.pinnedModules,
  labelBuilder: _calendarModuleLabel,
),
// add top-level function:
String _calendarModuleLabel(AppLocalizations l10n) => l10n.calendarModule;
```

Insert **after** the `templates` entry (index 3 in `pinnedModuleDestinations`), before `pantry`.

### Anti-Patterns to Avoid
- **Reusing `maintenanceControllerProvider`**: CalendarController is separate by locked decision. Do not watch or read `maintenanceControllerProvider` from CalendarController.
- **DateTime with time in map keys**: `DateTime.now()` includes time — always normalize to `DateTime.utc(y, m, d)` for map keys. Using non-normalized keys causes missed lookups.
- **onFormatChanged on TableCalendar**: Set `onFormatChanged: null` — format is controlled via AppBar icon only. If `onFormatChanged` is provided, the built-in format button reappears.
- **Forgetting `outsideDaysVisible: false`**: Without this, days from adjacent months appear and `eventLoader` is called for them — can cause visual confusion or unnecessary lookups.
- **Tab deep-link to maintenance tab**: `ItemDetailScreen` has `DefaultTabController(length: 5)` with no `initialIndex` (comment `D-04: no initialIndex`). Do not attempt to pass `extra: {'initialTab': 'maintenance'}` — the screen does not read `GoRouterState.extra`. Open default tab only.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Calendar grid rendering | Custom grid widget | `TableCalendar` | Day selection, format toggle, event markers, animated transitions all included |
| Date equality comparison | Custom `==` on DateTime | `isSameDay()` from table_calendar | Handles timezone/time component correctly for display |
| Pagination loop | Custom retry logic | Pattern 1 above (while loop) | Simple; the API's `total` field is reliable [VERIFIED: codebase] |
| Date formatting | Manual string interpolation | `DateFormat('MMMM d, y')` from `intl` | Already in pubspec; locale-aware |

---

## Common Pitfalls

### Pitfall 1: DateTime Key Normalization
**What goes wrong:** `eventsByDay` map lookups return empty even when data is loaded.
**Why it happens:** `DateTime` equality in Dart includes milliseconds. `DateTime.now()` != `DateTime.utc(2026, 5, 16)`. TableCalendar passes `day` to `eventLoader` — its UTC/local type depends on how the calendar was initialized.
**How to avoid:** Normalize ALL keys: `DateTime.utc(day.year, day.month, day.day)` when building the map AND in `eventLoader` lookup.
**Warning signs:** Events load (status=loaded) but calendar shows no dots and event list is always empty.

### Pitfall 2: Month Boundary in Fetch
**What goes wrong:** Events at the end of the previous month or start of the next month appear in `eventLoader` calls but are not loaded.
**Why it happens:** TableCalendar calls `eventLoader` for all visible days including adjacent-month days (unless `outsideDaysVisible: false`).
**How to avoid:** Set `outsideDaysVisible: false` in `CalendarStyle`. This prevents `eventLoader` from being called for adjacent-month days.

### Pitfall 3: Two Separate API Fetches per Month
**What goes wrong:** Loading a month makes 2 fetch chains (scheduled + completed) — if one fails, partial data shows.
**Why it happens:** The API filters by `status`, so both must be called. A failure in one leaves partial state.
**How to avoid:** Fetch both in parallel with `Future.wait([fetchAllForMonth('scheduled'), fetchAllForMonth('completed')])`. If either throws, catch together and set `failure` status — never show partial month data.

### Pitfall 4: `onFormatChanged` Conflict
**What goes wrong:** Format toggle works but the built-in format button also appears.
**Why it happens:** TableCalendar renders a built-in format button in the header when `onFormatChanged` is non-null.
**How to avoid:** Set `onFormatChanged: null` AND `HeaderStyle(formatButtonVisible: false)`.

### Pitfall 5: `_protectedPaths` Omission
**What goes wrong:** Unauthenticated users can access `/calendar` — router redirect doesn't fire.
**Why it happens:** `_isProtectedPath` in `app_router.dart` checks `_protectedPaths` set — new routes must be added manually.
**How to avoid:** Add `AppRoutes.calendar` to the `_protectedPaths` const set in `app_router.dart`.

---

## Code Examples

### TableCalendar Minimal Setup
```dart
// Source: Context7 /aleksanderwozniak/table_calendar [VERIFIED]
TableCalendar(
  firstDay: DateTime.utc(2020, 1, 1),
  lastDay: DateTime.utc(2030, 12, 31),
  focusedDay: _focusedDay,
  calendarFormat: _calendarFormat,
  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
  onDaySelected: (selectedDay, focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
  },
  onPageChanged: (focusedDay) {
    _focusedDay = focusedDay;
    ref.read(calendarControllerProvider.notifier).loadMonth(focusedDay);
  },
  onFormatChanged: null,  // controlled via AppBar only
  eventLoader: (day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    return state.eventsByDay[key] ?? [];
  },
  calendarBuilders: CalendarBuilders(markerBuilder: _markerBuilder),
  headerStyle: const HeaderStyle(
    formatButtonVisible: false,
    titleCentered: true,
  ),
  calendarStyle: CalendarStyle(
    outsideDaysVisible: false,
    markersMaxCount: 2,
  ),
)
```

### onDaySelected Pattern
```dart
// Source: Context7 /aleksanderwozniak/table_calendar [VERIFIED]
void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
  if (!isSameDay(_selectedDay, selectedDay)) {
    setState(() {
      _focusedDay = focusedDay;
      _selectedDay = selectedDay;
    });
  }
}
```

### onPageChanged triggering month load
```dart
// Source: Context7 /aleksanderwozniak/table_calendar [VERIFIED]
onPageChanged: (focusedDay) {
  // Do NOT setState here — just update _focusedDay without rebuild
  _focusedDay = focusedDay;
  ref.read(calendarControllerProvider.notifier).loadMonth(focusedDay);
},
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `table_calendar` 2.x (different API) | 3.x (`eventLoader` callback, `CalendarBuilders`) | 2021 | 3.x API is what all current docs describe — no legacy compat needed |

---

## API Findings

### `/api/v1/maintenance` Query Parameters
**Verified from `maintenance_repository.dart` lines 18-28** [VERIFIED: codebase]:
- `status` — required, values: `'scheduled'` | `'completed'`
- `page` — integer, 1-based
- `pageSize` — integer

**No date-range filter exists.** There is no `from`, `to`, `startDate`, `endDate`, or `month` parameter. Client-side filtering by date is the only approach.

### Item Detail Tab Deep-Link
**Verified from `item_detail_screen.dart` lines 75-78** [VERIFIED: codebase]:
```dart
DefaultTabController(
  length: 5,
  // D-04: no initialIndex — always starts at 0 (Details)
```
- No `initialIndex` parameter
- Screen does not read `GoRouterState.extra` or query params for tab selection
- `context.go('/items/$itemId')` always opens the Details tab (tab index 0)
- Maintenance tab deep-link is NOT supported — deferred as per UI-SPEC

### Existing `pinnedModuleDestinations` Order
**Verified from `navigation_destinations.dart` lines 77-136** [VERIFIED: codebase]:
1. inventory (`/items`)
2. locations (`/locations`)
3. maintenance (`/maintenance`)
4. templates (`/templates`)   ← insert calendar AFTER this
5. pantry (`/pantry`)
6. shopping (`/shopping`)
7. recipes (`/recipes`)

Calendar entry goes at index 4 (after templates, before pantry).

---

## Localization

### 11 New ARB Keys
All keys go in `lib/l10n/app_en.arb` appended before the closing `}`. Mirror to all other locale ARBs.

```json
"calendarModule": "Calendar",
"calendarSwitchToWeekView": "Switch to week view",
"calendarSwitchToMonthView": "Switch to month view",
"calendarEventsForDate": "Events for {date}",
"@calendarEventsForDate": {
  "placeholders": {
    "date": { "type": "String" }
  }
},
"calendarNoDayEvents": "No maintenance on {date}",
"@calendarNoDayEvents": {
  "placeholders": {
    "date": { "type": "String" }
  }
},
"calendarLoadingMonth": "Loading events",
"calendarLoadError": "Couldn't load calendar events",
"calendarRetry": "Try again",
"calendarEmptyMonthTitle": "Nothing scheduled",
"calendarEmptyMonthBody": "No maintenance events are scheduled for this month"
```

**Pattern verified:** ICU placeholder syntax matches existing `maintenanceDeleteDialogBody` key at line 633-639 of app_en.arb. [VERIFIED: codebase]

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (SDK) + mocktail ^1.0.5 |
| Config file | pubspec.yaml `dev_dependencies` |
| Quick run command | `flutter test test/features/calendar/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| CAL-01 | CalendarScreen shows LoadingView on initial load | widget | `flutter test test/features/calendar/calendar_screen_test.dart -x` | ❌ Wave 0 |
| CAL-02 | CalendarScreen shows ErrorView + retry on failure | widget | `flutter test test/features/calendar/calendar_screen_test.dart -x` | ❌ Wave 0 |
| CAL-03 | CalendarScreen shows EmptyStateView when month has no events | widget | `flutter test test/features/calendar/calendar_screen_test.dart -x` | ❌ Wave 0 |
| CAL-04 | CalendarScreen shows event dots for days with events | widget | `flutter test test/features/calendar/calendar_screen_test.dart -x` | ❌ Wave 0 |
| CAL-05 | CalendarController.loadMonth skips fetch for cached month | unit | `flutter test test/features/calendar/calendar_controller_test.dart -x` | ❌ Wave 0 |
| CAL-06 | CalendarController merges scheduled + completed entries | unit | `flutter test test/features/calendar/calendar_controller_test.dart -x` | ❌ Wave 0 |
| CAL-07 | /calendar route renders CalendarScreen | widget/smoke | `flutter test test/app_smoke_test.dart` | ✅ (add route) |
| CAL-08 | pinnedModuleDestinations includes calendar after templates | unit | `flutter test test/features/calendar/calendar_screen_test.dart -x` | ❌ Wave 0 |

**Template reference:** `test/features/templates/templates_screen_test.dart` — use `FakeTemplatesController` pattern for `FakeCalendarController`. [VERIFIED: codebase]

### Sampling Rate
- **Per task commit:** `flutter test test/features/calendar/`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/calendar/calendar_controller_test.dart` — covers CAL-05, CAL-06
- [ ] `test/features/calendar/calendar_screen_test.dart` — covers CAL-01 through CAL-04, CAL-08
- [ ] `test/helpers/` — check if shared pump helpers exist (yes: `test/helpers/` dir exists)

---

## Security Domain

### Applicable ASVS Categories
| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Auth handled by existing router redirect |
| V3 Session Management | no | Handled by existing `authControllerProvider` |
| V4 Access Control | yes | `/calendar` must be in `_protectedPaths` — same pattern as `/maintenance` |
| V5 Input Validation | no | Calendar is read-only; no user input to validate |
| V6 Cryptography | no | No crypto operations |

**Access control note:** `app_router.dart` `_isProtectedPath()` checks `_protectedPaths` set. Missing `/calendar` from this set would allow unauthenticated access. Must add `AppRoutes.calendar` to `_protectedPaths`. [VERIFIED: codebase pattern]

---

## Environment Availability

Step 2.6: SKIPPED (no external dependencies beyond project's existing `dio` + Flutter SDK, which are verified present via pubspec.yaml and existing build).

`table_calendar: ^3.1.3` is a pub.dev package with no native code — available via `flutter pub get` with no platform-specific setup.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `/api/v1/maintenance` has no date-range filter param | API Findings | If API adds date filter, client-side filtering is wasted work — low risk, not a bug |
| A2 | `table_calendar` 3.1.3 → 3.2.0 upgrade is non-breaking | Standard Stack | If 3.2.0 has breaking changes, pin to exact `3.1.3` instead of `^3.1.3` |

---

## Open Questions

1. **Other locale ARB files**
   - What we know: `app_en.arb` is confirmed; other locales exist (e.g., `app_ar.arb`)
   - What's unclear: Number of locale files and whether a script generates them
   - Recommendation: Check `lib/l10n/` for all `.arb` files; add 11 keys to each

2. **`CalendarRepository` vs reusing `MaintenanceRepository`**
   - What we know: CONTEXT.md locks "new `CalendarRepository`"
   - What's unclear: Whether `CalendarRepository` should wrap `MaintenanceRepository` or duplicate the Dio calls
   - Recommendation: Inject the existing `maintenanceRepositoryProvider` into `CalendarRepository` and delegate `fetchMaintenance` calls — avoids duplicating the `_guard` wrapper and `dioProvider` wiring

---

## Sources

### Primary (HIGH confidence)
- Context7 `/aleksanderwozniak/table_calendar` — eventLoader, onDaySelected, onPageChanged, markerBuilder, CalendarBuilders, onFormatChanged, selectedDayPredicate patterns
- `lib/features/maintenance/data/maintenance_repository.dart` — API params verified: `status`, `page`, `pageSize` only
- `lib/features/maintenance/data/maintenance_controller.dart` — StateNotifier pattern, state shape, provider declaration
- `lib/core/routing/app_router.dart` — route registration pattern, `_protectedPaths`, `AppRoutes` class
- `lib/core/routing/navigation_destinations.dart` — `HoomiNavigationDestination` constructor, `pinnedModuleDestinations` list order
- `lib/features/items/ui/item_detail_screen.dart` — `DefaultTabController(length: 5)` with no `initialIndex` confirmed
- `lib/l10n/app_en.arb` — ICU placeholder syntax, existing key patterns, file end position
- `pubspec.yaml` — confirmed `table_calendar` absent, `intl ^0.20.2` present, `flutter_riverpod ^2.6.1` present

### Secondary (MEDIUM confidence)
- pub.dev API response — `table_calendar` latest version 3.2.0 confirmed [VERIFIED: pub.dev]

### Tertiary (LOW confidence)
- None

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — table_calendar version verified via pub.dev API; all other deps confirmed in pubspec.yaml
- Architecture: HIGH — all patterns verified from codebase; API params confirmed from source
- Pitfalls: HIGH — DateTime normalization and `_protectedPaths` verified from source; format toggle behavior from Context7 docs

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable; table_calendar releases infrequently)
