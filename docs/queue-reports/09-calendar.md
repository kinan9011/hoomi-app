# Queue task 09: Calendar module audit (`lib/features/calendar`)

Date: 2026-10-13 · Branch: master (uncommitted, mixed with earlier audits' WIP) · Backend (read-only): `Hoomi-Test/hoomi`

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| C1 | **The calendar went blank after any maintenance change.** On a `maintenance.mutation` WS event the provider called `ref.invalidateSelf()`, which reset the state to `initial`. Only the screen's `initState` ever loaded, so the screen showed "nothing scheduled" until it was reopened. | The controller now reloads in place (`reload()`), matching the maintenance module. It also reloads on `item.mutation` (the backend's only item topic, which also covers item deletes) and on local subscription writes (`subscriptionTrackerDataRevisionProvider`). |
| C2 | **A collection switch kept showing the old collection's events.** | The provider watches `activeGroupIdProvider`. The screen reloads whenever it sees `initial`. |
| C3 | **Completed maintenance logged without a scheduled date never appeared** in production (the cached path anchored on `scheduledDate`). Completed entries also appeared on their scheduled day while the card showed the completion date. | A completed entry is one occurrence on its `completedDate`. |
| C4 | **Recurring occurrences showed the wrong date and status.** The card showed the base `scheduledDate`, so every projected occurrence was labelled with the first date and marked "Overdue". | `CalendarEventMaintenance` carries its occurrence `date`. Status and colour come from that date. |
| C5 | **Production calendar was limited to 200 maintenance entries per status** (`page: 1, pageSize: 200` only). The fallback repository's paging loop **spun forever** when `total` over-counted. | One paging loop for both paths. It stops on an empty page. |
| C6 | **Offline detection never worked.** `calendarOnlineStatusProvider` always returned `true`; the "main.dart override" its comment promised never existed. | Replaced with `calendarIsOnlineProvider`, which reads `onlineStatusProvider` at call time. Subscriptions and wardrobe plans are skipped offline. Maintenance still comes from the Drift cache. |
| C7 | **Duplicated fetch code.** `CachedCalendarRepository` re-implemented `CalendarRepository` with different behaviour: it didn't page, didn't isolate maintenance errors, and expanded recurrence while the other path didn't. | `cached_calendar_repository.dart` is deleted. `cachedCalendarRepositoryProvider` builds a `CalendarRepository` on the cached maintenance repository. There is now one code path. |
| C8 | **Every source failing showed "Nothing scheduled"**, because each source was silently swallowed. | Sources load in parallel and fail independently. The fetch throws only when every requested source fails, which shows the error view. |
| C9 | **A month that failed to load while others were cached showed no error** and could not be retried. | An inline "Couldn't load events for {month}" banner with a Retry button. Going back to a loaded month clears the stale error. Pull-to-refresh added. |
| C10 | Removed events stayed visible after a refetch, because new data was merged with `addAll`. | The month's days are replaced on every load. |
| C11 | A page swipe that raced the first load fired the same request twice. A late result could overwrite the status while another month was still loading. | In-flight month set. Status stays `loading` until all fetches finish. |
| C12 | **Hard-coded English everywhere:** filter labels, "Events for…", "No events on…", "No events this month", view-toggle tooltips, and card statuses (Completed/Overdue/Scheduled/Planned/"MONTHLY"/"Wardrobe"). Dates used `DateFormat` without a locale. | All strings come from ARB in EN/DE/AR. Dates use the locale. Billing cycle uses `subscriptionCycleLabel`. German had only 2 of the calendar's keys and now has all of them. |
| C13 | **Overdue was decided by time of day:** an entry due today at 00:00 showed "Overdue" all day. | Calendar-date comparison (`calendarDate` / `localToday`). |
| C14 | **Wardrobe plans with no look name or note had an empty title.** | Falls back to "Planned outfit". When the look name is the title, the note becomes the subtitle. |
| C15 | Maintenance cards fell back to showing the raw item **UUID** when `itemName` was missing. | The subtitle is omitted instead. |
| C16 | Tapping an event used `context.go`, so Back didn't return to the calendar. Wardrobe plans opened the *Today* screen. | `context.push`. Plans open `/wardrobe/calendar`. |
| C17 | The calendar stopped at a hard-coded 2030-12-31. | Range is now ±10 years around today. |
| C18 | Maintenance-scheduled and subscription dots had the same colour (`primary` is a deprecated alias of `accent`). | Separate tokens: accent (maintenance), info (renewals), accentDeep (plans), success (done), danger (overdue). |

## UI/UX and user journey

- **Fixed the one-letter-per-line problem.** A four-way `SegmentedButton` (All / Maintenance / Subscriptions / Wardrobe) was squeezed into phone width. It is replaced by wrapping `ChoiceChip`s that size to their label. They show only usable modules, and the bar is hidden when there is only one source. Each chip's coloured dot matches the month-grid markers, so the chips also serve as the legend.
- One month header (previous/next chevrons, localized month name, mirrored in RTL) serves both the month view and the list view. Before, the list view had **no way to change month**.
- Added a "Go to today" action and a pull-to-refresh.
- The month view is localized: weekday names, the first day of the week from `MaterialLocalizations`, and digits. Vertical swipes now scroll the page instead of fighting the calendar.
- Today is shown as a ring and the selected day as a filled circle. Before, they looked identical.
- Days from neighbouring months are visible but muted, and tapping one jumps to that month. Before, they were blank cells that were still tappable but had no label.
- The list view is real slivers grouped by day with localized headers. Before, it was a nested `ListView` inside `SliverFillRemaining`.
- Before the first load the screen shows a spinner, not a false "Nothing scheduled".
- Cards were redesigned: a type icon in a tinted circle, a 2-line title and subtitle with ellipsis, and a status pill. The recurring hint reads "Repeats every N days" (plural rules for EN/DE/AR). Text styles come from the theme instead of hard-coded sizes.
- Content is capped at 720dp wide on tablets and desktop. The plain `AppBar` keeps `shellLeading`.
- Accessibility: day markers announce "N events". The month title is a header and live region. Section headers carry header semantics. All controls have tooltips.

## Tests and results

Commands (run 2026-10-13):

```
flutter test -j 2 test/features/calendar/ test/a11y/calendar_screen_root_matrix_test.dart \
  test/integration/tier2_recurring_sync_test.dart test/smoke/cached_repository_self_reference_test.dart \
  test/core/websocket/websocket_provider_test.dart
→ 00:07 +74: All tests passed!

flutter test -j 2 test/core/routing/                 → +59 All tests passed
flutter test -j 2 test/routing/ (with tier2/smoke/ws) → +70 All tests passed

flutter analyze (whole project) → 0 errors, 0 warnings (177 infos, all pre-existing and outside the calendar)
flutter analyze lib/features/calendar test/features/calendar test/a11y/calendar_screen_root_matrix_test.dart test/integration/tier2_recurring_sync_test.dart → No issues found
```

New or updated tests:
- `test/features/calendar/calendar_screen_test.dart`, rewritten with 16 tests: no spinner/empty flash before the first load; the focused month loads on open; full error vs. per-month error banner with Retry; empty month; statuses (overdue occurrence, completed, localized cycle "Monthly", untitled plan → "Planned outfit"); filter chips narrow the list; filters limited to usable modules; single source hides the bar; **German at 320dp: every chip label is one line**; Arabic RTL at 320dp with no exceptions; month navigation and "Go to today" load the right months; list view groups the month; taps **push** item and subscription detail and Back returns; dark theme.
- `test/features/calendar/calendar_controller_test.dart`, 9 new tests: reload drops removed events; reload forgets other months; no-op before the first load; overlapping loads make one request; a stale error clears on a cached month; filter/`eventDaysInMonth`; provider tests for WS `maintenanceMutated` reload, subscription-revision reload, and group switch → `initial`.
- `test/features/calendar/cached_calendar_repository_test.dart` now targets the unified repository on the Drift-cached maintenance repository. 5 new tests: completed placement, occurrence dates, all sources failing throws, paging terminates, ordering and out-of-month filtering.
- `test/features/calendar/recurrence_expander_test.dart`, 3 new tests: completed on `completedDate`, completed without `scheduledDate`, daily entry from 2001 (jump-ahead).
- `test/a11y/calendar_screen_root_matrix_test.dart`: the **previously skipped "day cells are labeled" guideline test is unskipped and passes**. The stub was updated for the `force` parameter.
- `test/integration/tier2_recurring_sync_test.dart`: moved to the unified repository. It now asserts the completed original sits on its completion day (07-25) and is no longer on 07-01; 07-31 still appears exactly once.

Not verified on a device or emulator. All verification is widget and unit tests.

## Remaining issues and limitations

- **Subscription renewals appear only in the month of the next billing** (backend CAL1). Months further ahead show no renewals until the backend projects them.
- Day cells announce the date and the event count separately: table_calendar wraps cell content in its own `excludeSemantics` label, so the count rides on the marker node.
- Wardrobe plan writes and subscription writes from other devices don't push a WS event (CAL3). Pull-to-refresh covers them.
- Reloads triggered by WS while the same month is already loading are dropped, not queued, so a burst of item edits can leave one change unshown until the next refresh.
- Offline, only maintenance is shown. There is no offline hint in the calendar itself; the app-wide network banner covers it.
- No codegen inputs changed (no freezed/riverpod/manifest edits), so `build_runner` was not needed. Localizations were regenerated with `flutter gen-l10n`.
- Removed the unused ARB key `calendarSwitchToWeekView` (EN/AR). The `calendarNoDayEvents` value now reads "No events on {date}" instead of "No maintenance on {date}".

## Backend handoff

New section **"Calendar module gaps"** in `.planning/BACKEND-HANDOFF-realtime.md`:
- **CAL1:** `GET /subscriptions/calendar` returns only the next billing date. Renewals must be projected by billing cycle, and paused-until is checked against today rather than the requested month.
- **CAL2:** `GET /maintenance` has no `from`/`to` date filter, so the calendar downloads all entries for every month.
- **CAL3 (low):** no WS topic for subscription or outfit-plan CRUD.
- **CAL4 (optional):** an aggregated `GET /calendar?month=` with server-side recurrence.

## Files changed

- `lib/features/calendar/models/calendar_event.dart`
- `lib/features/calendar/data/calendar_repository.dart`
- `lib/features/calendar/data/cached_calendar_repository_provider.dart`
- `lib/features/calendar/data/cached_calendar_repository.dart` (deleted)
- `lib/features/calendar/data/calendar_controller.dart`
- `lib/features/calendar/data/recurrence_expander.dart`
- `lib/features/calendar/ui/calendar_screen.dart`
- `lib/features/calendar/ui/widgets/calendar_event_card.dart`
- `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` and the generated `app_localizations*.dart`
- `test/features/calendar/*` (4 files), `test/a11y/calendar_screen_root_matrix_test.dart`, `test/integration/tier2_recurring_sync_test.dart`
- `.planning/BACKEND-HANDOFF-realtime.md` (new section only)
