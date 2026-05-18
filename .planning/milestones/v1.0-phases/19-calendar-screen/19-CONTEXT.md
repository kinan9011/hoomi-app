# Phase 19: Calendar Screen — Context

> Note (CTRL-03): This CONTEXT.md was produced by the autonomous smart-discuss process. It is structurally identical to what gsd-discuss-phase would produce.

## Domain

Calendar view for maintenance events — a read-only aggregation screen that surfaces scheduled and completed maintenance entries across all items, organized by date.

## Decisions

### Data Loading Strategy
- **API**: Reuse `maintenanceRepository` (existing `MaintenancePage`/`MaintenanceEntrySummary`) — fetch all pages eagerly when month changes
- **Loading**: Load all pages for the visible month range, cache by month in `CalendarController`
- **Controller**: New `CalendarController` + `CalendarRepository` in `features/calendar/data/` — mirrors Phase 16 maintenance feature structure (not reusing `maintenanceControllerProvider`)

### Visual Design
- **Default view**: Month view on open (broader overview)
- **Event markers**: Colored dots on calendar cells — scheduled = `HoomiColors.primary`, completed = green (`Colors.green`) — max 1 dot per status type per day
- **Drawer placement**: `pinnedModuleDestinations` in `navigation_destinations.dart` with `Icons.calendar_today_outlined`, after templates entry
- **Day content**: List of events for the selected day displayed below the calendar widget

### Navigation & Interaction
- **Event tap**: Navigate directly to `/items/:id` deep-linking to maintenance tab — no intermediate bottom sheet
- **Month/week toggle**: AppBar action icon (`Icons.view_week_outlined` / `Icons.calendar_month_outlined`) to switch between `CalendarFormat.month` and `CalendarFormat.week`
- **Empty day state**: Inline text "No maintenance on [date]" in the list area (not hidden)

## Code Context

### Existing maintenance infrastructure (Phase 16)
- `lib/features/maintenance/data/maintenance_controller.dart` — `maintenanceControllerProvider`, `MaintenanceState`, pagination
- `lib/features/maintenance/data/maintenance_repository.dart` — fetches `MaintenancePage` from `/api/v1/maintenance`
- `lib/features/maintenance/ui/maintenance_screen.dart` — tab-based screen (scheduled/completed tabs)
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — reusable card widget

### Maintenance model fields used by calendar
```dart
class MaintenanceEntrySummary {
  final String id;
  final String itemId;
  final DateTime? completedDate;   // non-null → completed
  final DateTime? scheduledDate;   // non-null → scheduled
  final String name;
  final String? itemName;
  final String? itemID;            // human-readable asset ID
}
```
Status derivation: `completedDate != null` → completed; else `scheduledDate != null` → scheduled.

### Routing (go_router 14.8.1)
- `lib/core/routing/app_router.dart` — add `/calendar` route pointing to `CalendarScreen`
- `lib/core/routing/navigation_destinations.dart` — add `HoomiNavigationDestination` to `pinnedModuleDestinations`

### Navigation to item detail (maintenance tab)
- Existing route: `/items/:id` — check if deep-link to maintenance tab is supported via query param or extra
- Pattern from Phase 16: `context.go('/items/$itemId')` — investigate maintenance tab deep-link support in `item_detail_screen.dart`

### Dependency to add
- `table_calendar: ^3.1.3` (or latest stable) to `pubspec.yaml`

## Specifics

- Phase depends on Phase 16 (maintenance CRUD complete ✅)
- `table_calendar` is **not** in pubspec — must be added
- Calendar route `/calendar` does not exist yet
- Navigation destination for calendar does not exist yet
- Use `intl` (already in pubspec `^0.20.2`) for date formatting
- Color-code: scheduled = primary color, completed = `Colors.green` (consistent with maintenance tab view checkmarks)
- The calendar screen is a module screen — it uses the same `Scaffold` + `AppBar` pattern as `MaintenanceScreen`

## Deferred Ideas
- None captured
