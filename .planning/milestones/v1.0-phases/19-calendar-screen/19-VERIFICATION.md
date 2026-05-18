---
phase: 19-calendar-screen
verified: 2026-05-16T08:13:00Z
status: human_needed
score: 9/9 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Visual calendar rendering — month/week toggle"
    expected: "TableCalendar renders with correct month header, day cells, event dots (primary color for scheduled, success color for completed), and week-view toggle works"
    why_human: "Widget rendering quality and visual correctness cannot be verified without running the app"
  - test: "Day selection shows event list"
    expected: "Tapping a day cell updates the event list below to show CalendarEventCard entries for that day; tapping a day with no events shows 'No maintenance on ...' inline text"
    why_human: "Interactive state transitions require device/emulator execution"
  - test: "Month page change triggers loadMonth and shows progress indicator"
    expected: "Swiping to next month triggers a fetch (LinearProgressIndicator appears during load) and events appear when loaded"
    why_human: "Network-dependent async behavior; requires running app against real or mocked API"
  - test: "CalendarEventCard tap navigates to item detail"
    expected: "Tapping an event card calls context.go('/items/{itemId}') and opens the item detail screen"
    why_human: "Navigation behavior requires GoRouter in a full widget tree"
---

# Phase 19: Calendar Screen Verification Report

**Phase Goal (ROADMAP):** Add a calendar view showing maintenance events by date.
**Verified:** 2026-05-16T08:13:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | CalendarRepository fetches scheduled + completed in parallel and returns UTC-keyed map | VERIFIED | `Future.wait([_fetchAllPages('scheduled'), _fetchAllPages('completed')])` in `calendar_repository.dart:27–30`; keys built with `DateTime.utc(y, m, d)` at line 43 |
| 2 | CalendarController caches loaded months and skips fetch on cache hit | VERIFIED | `if (state.loadedMonths.contains(key)) return;` at `calendar_controller.dart:80`; month key normalized at line 77 |
| 3 | CalendarState has status, eventsByDay, loadedMonths, and error fields | VERIFIED | All four fields declared at `calendar_controller.dart:11–31`; `CalendarState.initial()` const constructor at lines 16–21 |
| 4 | CalendarScreen renders TableCalendar with event dots and day event list | VERIFIED | `TableCalendar<MaintenanceEntrySummary>` at `calendar_screen.dart:152`; `_markerBuilder` dots at lines 205–225; `_buildDayEventList` at line 235 |
| 5 | CalendarScreen handles loading, error, and empty states | VERIFIED | `LoadingView` for initial load (line 100); `ErrorView` for failure with no cache (lines 104–112); `EmptyStateView` for empty month (lines 247–252) |
| 6 | CalendarEventCard displays event name, item name, date, and status badge | VERIFIED | `entry.name` at line 52; `entry.itemName ?? entry.itemId` at line 74; `dateText` at line 89; `_StatusBadge` at line 59 — all in `calendar_event_card.dart` |
| 7 | /calendar route registered and auth-guarded | VERIFIED | `GoRoute(path: AppRoutes.calendar, builder: ... CalendarScreen())` at `app_router.dart:212–215`; `AppRoutes.calendar` in `_protectedPaths` at line 356 |
| 8 | Calendar navigation destination registered | VERIFIED | `HoomiNavigationDestination(id: 'calendar', route: '/calendar', ...)` at `navigation_destinations.dart:106–112` |
| 9 | ARB localization keys exist (11+ calendar keys) | VERIFIED | 12 keys found: `calendarModule`, `calendarLoadError`, `calendarRetry`, `calendarEmptyTitle`, `calendarEmptyBody`, `calendarEventsForDay`, `calendarNoDayEvents`, `calendarSwitchToWeekView`, `calendarSwitchToMonthView`, `calendarLoading`, `calendarEventCompleted`, `calendarEventScheduled` in `app_en.arb:1031–1052` |

**Score:** 9/9 truths verified

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `pubspec.yaml` | `table_calendar: ^3.1.3` | VERIFIED | Present at line 47 |
| `lib/features/calendar/data/calendar_repository.dart` | CalendarRepository + calendarRepositoryProvider | VERIFIED | 66 lines; both identifiers present; substantive implementation |
| `lib/features/calendar/data/calendar_controller.dart` | CalendarController + CalendarState + calendarControllerProvider | VERIFIED | 115 lines; all three identifiers present; full state machine |
| `lib/features/calendar/ui/calendar_screen.dart` | ConsumerStatefulWidget using TableCalendar | VERIFIED | 291 lines; uses TableCalendar, CalendarEventCard, all state branches |
| `lib/features/calendar/ui/widgets/calendar_event_card.dart` | Event card with name, item, date, badge | VERIFIED | 131 lines; displays name, itemName/itemId, date, _StatusBadge |
| `lib/core/routing/app_router.dart` | /calendar GoRoute + _protectedPaths entry | VERIFIED | Line 212–215 (route), line 356 (protected) |
| `lib/core/routing/navigation_destinations.dart` | Calendar HoomiNavigationDestination | VERIFIED | Lines 106–112 |
| `lib/l10n/app_en.arb` | Calendar ARB keys | VERIFIED | 12 keys at lines 1031–1052 |
| `test/features/calendar/calendar_controller_test.dart` | Unit tests: initial, loaded, cached, merged, failure, UTC key | VERIFIED | 7 tests covering all major controller behaviors |
| `test/features/calendar/calendar_screen_test.dart` | Widget tests: loading, error, empty, events, appBar | VERIFIED | 5 widget tests covering all UI states |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `calendar_controller.dart` | `calendar_repository.dart` | `calendarRepositoryProvider` injected in controller constructor | VERIFIED | `ref.read(calendarRepositoryProvider)` at line 61 |
| `calendar_repository.dart` | `maintenance_repository.dart` | `maintenanceRepositoryProvider` injected | VERIFIED | `ref.read(maintenanceRepositoryProvider)` at line 7; `_maintenance.fetchMaintenance(...)` at line 55 |
| `calendar_screen.dart` | `calendar_controller.dart` | `ref.watch(calendarControllerProvider)` + `ref.read(...notifier).loadMonth` | VERIFIED | Line 42 (watch) and line 35 (loadMonth in initState) |
| `calendar_screen.dart` | `calendar_event_card.dart` | `CalendarEventCard(entry: entry, onTap: ...)` in ListView.builder | VERIFIED | Lines 283–285 |
| `app_router.dart` | `calendar_screen.dart` | Import + GoRoute builder | VERIFIED | Import at line 17; GoRoute at line 213 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|--------------|--------|--------------------|--------|
| `calendar_screen.dart` | `calState.eventsByDay` | `CalendarController.loadMonth` → `CalendarRepository.fetchMonthEvents` → `MaintenanceRepository.fetchMaintenance` (API) | Yes — real paginated API calls via Dio; not hardcoded | FLOWING |
| `calendar_event_card.dart` | `entry` (MaintenanceEntrySummary) | Passed as prop from `_buildDayEventList`; populated from `calState.eventsByDay[dayKey]` | Yes — sourced from real API data | FLOWING |

### Behavioral Spot-Checks

Step 7b: SKIPPED — Flutter UI code requires device/emulator execution. No standalone runnable entry points applicable.

### Probe Execution

Step 7c: SKIPPED — No `scripts/*/tests/probe-*.sh` files exist for this phase.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|----------|
| CAL-01 | 19-01, 19-03 | Calendar data layer (repository + controller) | SATISFIED | `calendar_repository.dart` + `calendar_controller.dart` fully implemented |
| CAL-02 | 19-03 | CalendarScreen UI with TableCalendar | SATISFIED | `calendar_screen.dart` uses `TableCalendar<MaintenanceEntrySummary>` |
| CAL-03 | 19-03 | Event card widget | SATISFIED | `calendar_event_card.dart` with name, item, date, status badge |
| CAL-04 | 19-03 | /calendar route registered | SATISFIED | `app_router.dart:212–215` |
| CAL-05 | 19-01, 19-03 | Month-level caching | SATISFIED | `loadedMonths` set + cache hit guard in `loadMonth` |
| CAL-06 | 19-01, 19-03 | UTC date key normalization | SATISFIED | `DateTime.utc(y, m, d)` enforced in both repository and controller |
| CAL-07 | 19-03 | Navigation destination | SATISFIED | `navigation_destinations.dart:106–112` |
| CAL-08 | 19-03 | ARB localization keys + tests | SATISFIED | 12 ARB keys; 12 tests (7 unit + 5 widget) |

Note: CAL-01 through CAL-08 are not defined in `REQUIREMENTS.md` — they exist only in plan frontmatter as phase-internal identifiers. No REQUIREMENTS.md entries to cross-reference.

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| `calendar_screen.dart` | 55 | `title: const Text('Calendar')` — hardcoded string, not using ARB key `calendarModule` | Warning | Localization inconsistency; ARB key exists but not used in AppBar title |

No TBD/FIXME/XXX debt markers found. No stub return patterns. No empty implementations.

### Human Verification Required

#### 1. Visual calendar rendering

**Test:** Run the app, navigate to the Calendar screen via the module drawer.
**Expected:** TableCalendar renders with correct month header, day cells, colored event dots (primary color for scheduled, success/green for completed), and the week-view toggle button in the AppBar functions correctly.
**Why human:** Widget rendering quality and visual correctness require a running device or emulator.

#### 2. Day selection updates event list

**Test:** Tap any day cell that has an event dot.
**Expected:** The event list below the calendar updates to show CalendarEventCard entries for that day. Tapping a day with no events shows "No maintenance on [date]" inline text.
**Why human:** Interactive tap-state transitions require device execution.

#### 3. Month navigation triggers fetch with progress indicator

**Test:** Swipe or use chevrons to navigate to a different month.
**Expected:** A thin LinearProgressIndicator appears at the top of the calendar while the month loads, then disappears. Events for the new month appear. Navigating back to the first month does not trigger another fetch (cache hit).
**Why human:** Network-dependent async behavior with visual feedback requires a running app.

#### 4. Event card tap navigates to item detail

**Test:** Tap a CalendarEventCard.
**Expected:** The app navigates to `/items/{itemId}` and the item detail screen opens.
**Why human:** GoRouter navigation requires a full widget tree with a real router context.

---

### Note on Phase Goal vs ROADMAP

The phase goal provided in the verification request ("warranty expiry, maintenance due dates, and lending return dates") is broader than the ROADMAP contract. The ROADMAP states: **"Add a calendar view showing maintenance events by date."** The implementation matches the ROADMAP contract exactly — maintenance scheduled and completed entries. Warranty and lending data sources are not part of the ROADMAP scope for Phase 19.

---

### Gaps Summary

No blocking gaps. All 9 must-have truths are verified in the codebase. One warning-level finding: the AppBar title uses a hardcoded `'Calendar'` string instead of the ARB key `calendarModule`. This is a localization inconsistency but does not block the phase goal.

4 items require human verification (visual, interactive, and navigation behaviors).

---

_Verified: 2026-05-16T08:13:00Z_
_Verifier: Claude (gsd-verifier)_
