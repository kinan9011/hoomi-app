---
phase: 4
plan: 04-05-build-recent-and-maintenance-sections
type: execute
wave: 5
depends_on:
  - 04-04-build-dashboard-shell-and-stats
files_modified:
  - lib/features/dashboard/ui/dashboard_screen.dart
  - lib/features/dashboard/ui/widgets/recent_items_section.dart
  - lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart
  - test/features/dashboard/dashboard_screen_test.dart
autonomous: true
requirements:
  - DASH-04
---

<objective>
Add display-only recent item and maintenance-due alert dashboard sections with loaded, empty, loading, and inline error states.
</objective>

<requirements_addressed>
DASH-04
</requirements_addressed>

<must_haves>
<truths>
- DASH-04: Dashboard UI shows recent items and maintenance alerts.
- D-01: Maintenance alerts mean maintenance due only.
- D-03: Warranty-expiring dashboard content is deferred.
- D-07: Recent items are display-only in Phase 4.
- D-08: Recent item UI may show summary fields but not item-detail affordances.
- D-11: Section-level empty states are explicit and localized.
- UI-SPEC: Recent item rows/cards must not navigate to item detail, open placeholder sheets, or switch tabs.
</truths>
</must_haves>

<threat_model>
<assets>
- item summary data
- maintenance due data
- future item-detail routing boundary
</assets>
<threats>
- HIGH: Recent item rows accidentally navigate to missing Phase 7 item detail.
- HIGH: Maintenance section mixes in warranty-expiring data or copy.
- MEDIUM: Empty/failed sections disappear, hiding data quality and network issues.
</threats>
<mitigations>
- Implement rows as non-tappable widgets.
- Use `MaintenanceAlert` only, never warranty models.
- Render explicit empty and inline error states for both sections.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Build recent items section</title>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
- `lib/core/widgets/empty_state_view.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart`
- `.planning/phases/04-dashboard/04-UI-SPEC.md`
</read_first>
<action>
Create `lib/features/dashboard/ui/widgets/recent_items_section.dart`.

The section must:
- render heading `l10n.dashboardRecentItems`;
- render non-tappable recent item rows/cards with item name, location name if available, and locale-aware created date;
- use a neutral inventory icon or thumbnail placeholder when image data is unavailable;
- render `EmptyStateView` with `dashboardRecentEmptyTitle` and `dashboardRecentEmptyBody` when loaded list is empty;
- render `DashboardInlineError` with `dashboardRecentError` and `dashboardRecentRetry` on recent-section failure;
- avoid `context.go`, `Navigator`, enabled `InkWell`, or a detail placeholder sheet.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `grep -q "dashboardRecentItems" lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `grep -q "dashboardRecentEmptyTitle" lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `grep -q "dashboardRecentError" lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `! grep -q "context.go" lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
- `! grep -q "Navigator" lib/features/dashboard/ui/widgets/recent_items_section.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build maintenance due section</title>
<read_first>
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
- `lib/core/widgets/empty_state_view.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/theme/hoomi_colors.dart`
- `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart`
- `.planning/phases/04-dashboard/04-CONTEXT.md`
- `.planning/phases/04-dashboard/04-RESEARCH.md`
</read_first>
<action>
Create `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`.

The section must:
- render heading `l10n.dashboardMaintenanceDue`;
- render maintenance due rows/cards from `MaintenanceAlert` only;
- show maintenance name, item name, scheduled date/status chip, and description when present;
- use warning color/tone for due/overdue chips, not destructive red by default;
- render `EmptyStateView` with `dashboardMaintenanceEmptyTitle` and `dashboardMaintenanceEmptyBody` when loaded list is empty;
- render `DashboardInlineError` with `dashboardMaintenanceError` and `dashboardMaintenanceRetry` on section failure;
- avoid the words or identifiers `warranty`, `warrantyExpiring`, and `statistics/warranty-expiring`.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` exits 0.
- `grep -q "dashboardMaintenanceDue" lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` exits 0.
- `grep -q "dashboardMaintenanceEmptyTitle" lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` exits 0.
- `grep -q "dashboardMaintenanceError" lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` exits 0.
- `! grep -qi "warranty" lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Wire sections into dashboard screen and tests</title>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`
- `test/features/dashboard/dashboard_screen_test.dart`
</read_first>
<action>
Update `DashboardScreen` to render `RecentItemsSection` after stats and `MaintenanceAlertsSection` after recent items.

Extend `dashboard_screen_test.dart` to verify:
- loaded dashboard renders `Recent Items` and `Maintenance Due`;
- empty recent state renders `No recent inventory yet`;
- empty maintenance state renders `No maintenance due`;
- recent item rows do not navigate when tapped;
- maintenance rows do not navigate or edit when tapped;
- maintenance section test data uses `MaintenanceAlert`, not warranty data.
</action>
<acceptance_criteria>
- `grep -q "RecentItemsSection" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "MaintenanceAlertsSection" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "No recent inventory yet" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "No maintenance due" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/dashboard/dashboard_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Recent items render display-only summary data.
- Maintenance due alerts render scheduled maintenance only.
- Empty and failed section states are explicit and localized.
</success_criteria>
