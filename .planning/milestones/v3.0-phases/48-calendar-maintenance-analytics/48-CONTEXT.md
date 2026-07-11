# Phase 48: Calendar, Maintenance & Analytics - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 48 delivers web-parity closure for the three remaining feature domains: Calendar (add list/agenda view to existing month/week screen), Maintenance (add create, snooze, and date-range filter to existing global list screen), and Analytics (verify all 7 sections render with drill-down interactions). All three features have substantial existing code — this is audit + targeted gap closure, not greenfield.

</domain>

<decisions>
## Implementation Decisions

### CAL-01: Calendar List/Agenda View
- Add list/agenda mode to `CalendarScreen` — toggled via the existing top-right icon button
- List mode replaces the `TableCalendar` widget with a date-grouped flat list of all events in the focused month
- Toggle icon: `view_list_outlined` (month → list) / `calendar_month_outlined` (list → month); replaces current month/week toggle
- No extra data fetch needed — list mode reuses `calState.eventsByDay` already loaded for the focused month
- Event tap in list mode: `context.go('/items/${entry.itemId}')` — identical to month mode behavior
- Week view (CalendarFormat.week) is dropped in favor of the more useful list/agenda view

### MAINT-01: Maintenance Create + Snooze + Date Filter
- **Create new task**: FAB or AppBar action opens an item picker dialog (searchable) → on item selected, shows `MaintenanceFormSheet(itemId: selectedId)`. The existing form handles create (when `existing` is null).
- **Snooze**: new bottom sheet with 3 chips: "1 week / 2 weeks / 1 month". On select, calls PUT /api/v1/maintenance/{id} with updated `scheduledDate` (existing `markComplete` pattern but different field). Add `snooze(entry, Duration)` to `MaintenanceRepository` and `MaintenanceController`.
- **Date-range filter**: filter chip row above the list in each tab — "All / This week / This month". Client-side filter on `scheduledDate` (or `completedDate` for completed tab). No extra API call.
- **Linked item tap**: add `onItemTap: () => context.go('/items/${entry.itemId}')` to `MaintenanceEntryCard` (may already be partial — verify and add if missing)
- **No overdue tab**: current scheduled/completed split stays; overdue items show within scheduled tab (already handled by `_isOverdue` bool on the card)

### ANA-01: Analytics 7-Section Verification + Gap Closure
- 7 sections to verify/add: (1) Category/tag breakdown (donut), (2) Location breakdown (donut), (3) Value over time (line + period filter), (4) Maintenance cost (bar), (5) Most expensive items (list + item tap), (6) Warranty expiring (list + item tap), (7) Active lending (lent card)
- `activeLending` state already exists in `AnalyticsController` — if not rendered in `AnalyticsScreen`, add it as section 7 using `AnalyticsLentCard`
- Drill-down: items in sections 5 and 6 tap to `/items/${item.id}` — confirm `AnalyticsListCard` passes `onTap`
- All sections use `AnalyticsSectionShell` with retry — verify each is wired
- Period filter (1M/3M/6M/1Y/All) applies only to value-over-time section — stays as-is

### Claude's Discretion
- Item picker UI for create task: standard `showDialog` with a `ListView.builder` of items fetched from the existing item list provider. Simple search via `TextField` filtering. If the items list provider is expensive to initialize, use a dedicated lightweight fetch.
- Snooze bottom sheet: `showModalBottomSheet` with `ChoiceChip`-style rows — consistent with other action sheets in the app.
- Date filter chips: `SingleChildScrollView(scrollDirection: Axis.horizontal)` row of `FilterChip` widgets — same pattern as analytics period filter chips.

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `MaintenanceFormSheet` (`lib/features/items/ui/widgets/maintenance_form_sheet.dart`) — supports create (existing=null) and edit; requires `itemId`
- `MaintenanceEntryCard` (`lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`) — has edit button, mark-complete, delete; add snooze action
- `AnalyticsSectionShell` — generic section wrapper with loading/error/retry/empty states; use for all analytics sections
- `AnalyticsDonutCard`, `AnalyticsBarCard`, `AnalyticsLineCard`, `AnalyticsListCard`, `AnalyticsLentCard` — chart widgets already implemented
- `HoomiColors`, `HoomiSpacing` — design tokens; all new UI must use these

### Established Patterns
- `StateNotifier` + `StateNotifierProvider` for controllers (CalendarController, MaintenanceController, AnalyticsController)
- `ConsumerStatefulWidget` for screens with local state (CalendarScreen, MaintenanceScreen)
- Bottom sheet via `showModalBottomSheet` (see `MaintenanceFormSheet` usage)
- Error snackbar via `ref.listenManual<MaintenanceState>` + `ScaffoldMessenger` (MaintenanceEntryCard pattern)
- `context.go('/items/${entry.itemId}')` for item navigation
- `SliverAppBar` + `SliverFillRemaining` layout in maintenance and calendar screens

### Integration Points
- `CalendarController` (`calendarControllerProvider`) — add no new methods; calendar list mode is pure UI
- `MaintenanceController` (`maintenanceControllerProvider`) — add `snooze(entry, Duration)` method
- `MaintenanceRepository` — add `snoozeEntry(id, newDate)` method (PUT /api/v1/maintenance/{id})
- `AnalyticsController` — verify `activeLending` is loaded in `load()`; may need `reloadActiveLending()` method
- `app_router.dart` — no new routes needed (all features are within existing screens)
- Item list: use existing `itemsControllerProvider` or a search-specific provider for item picker

</code_context>

<specifics>
## Specific Ideas

- Calendar toggle replaces month/week with month/list — keep `_calendarFormat` local state but use a bool flag (`_isListMode`) instead of `CalendarFormat` enum for cleaner list mode switch
- Maintenance snooze durations: 1 week = 7 days, 2 weeks = 14 days, 1 month = add 1 month (DateTime arithmetic)
- Analytics active lending card: `AnalyticsLentCard` widget exists — just verify it's wired to `state.activeLending` in the screen

</specifics>

<deferred>
## Deferred Ideas

- Condition distribution, label stats, purchase date histogram (ROADMAP terms) — these map to different web frontend sections; verify backend APIs before adding. Defer unless the audit reveals clear API endpoints for them.
- Calendar: multi-month list view (show events across months in one scroll) — current scope is per-month
- Maintenance: server-side pagination for large lists — current implementation fetches all pages
- Analytics: cross-section filtering (e.g., filter all sections by location) — out of scope for v3.0

</deferred>

<canonical_refs>
## Canonical References

### Calendar Feature
- `lib/features/calendar/ui/calendar_screen.dart` — existing screen with month/week toggle
- `lib/features/calendar/data/calendar_controller.dart` — CalendarState with eventsByDay
- `lib/features/calendar/data/calendar_repository.dart` — fetchMonthEvents
- `lib/features/calendar/ui/widgets/calendar_event_card.dart` — event card widget

### Maintenance Feature
- `lib/features/maintenance/ui/maintenance_screen.dart` — existing screen with tabs
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — card with edit/complete/delete
- `lib/features/maintenance/data/maintenance_controller.dart` — MaintenanceState + controller
- `lib/features/maintenance/data/maintenance_repository.dart` — fetch/markComplete/delete
- `lib/features/items/ui/widgets/maintenance_form_sheet.dart` — reusable create/edit form

### Analytics Feature
- `lib/features/analytics/ui/analytics_screen.dart` — existing screen with 6+ sections
- `lib/features/analytics/data/analytics_controller.dart` — AnalyticsState with 7 data sources
- `lib/features/analytics/data/analytics_repository.dart` — 7 fetch methods
- `lib/features/analytics/models/analytics_models.dart` — TagStat, LocationStat, ValueOverTime, etc.
- `lib/features/analytics/ui/widgets/` — DonutCard, BarCard, LineCard, ListCard, LentCard

### Web Frontend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/pages/calendar.vue`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/pages/maintenance.vue`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/pages/analytics.vue` (if exists)

### Design Patterns
- `lib/core/theme/hoomi_colors.dart` — HoomiColors tokens
- `lib/core/theme/hoomi_spacing.dart` — HoomiSpacing constants
- `lib/core/routing/app_router.dart` — route constants

</canonical_refs>
