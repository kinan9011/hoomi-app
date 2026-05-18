---
phase: 4
plan: 04-04-build-dashboard-shell-and-stats
type: execute
wave: 4
depends_on:
  - 04-03-add-dashboard-controller
files_modified:
  - lib/features/dashboard/ui/dashboard_screen.dart
  - lib/features/dashboard/ui/widgets/dashboard_header.dart
  - lib/features/dashboard/ui/widgets/home_pulse_card.dart
  - lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart
  - lib/features/dashboard/ui/widgets/stat_card.dart
  - lib/features/dashboard/ui/widgets/dashboard_inline_error.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/dashboard/dashboard_screen_test.dart
autonomous: true
requirements:
  - DASH-04
  - DASH-05
---

<objective>
Replace the dashboard placeholder with a localized dashboard screen shell, header, home-pulse summary, stats grid, and section-level inline error pattern.
</objective>

<requirements_addressed>
DASH-04, DASH-05
</requirements_addressed>

<must_haves>
<truths>
- DASH-04: Dashboard UI shows greeting and responsive stats cards.
- DASH-05: Dashboard supports responsive card grids.
- D-04: Follow the high-fidelity dashboard feel using Hoomi tokens, not raw JSX values.
- D-05: Out-of-phase Scan, Add, Lend, Report, module-management, and module feature affordances may appear only as static or disabled UI.
- D-06: Required Phase 4 sections remain stats cards, recent items, and maintenance alerts.
- D-09: Failed sections show localized inline error/retry UI.
- UI-SPEC: Section order is header, home pulse, stats cards, recent items, maintenance due alerts, optional static quick actions/modules.
- UI-SPEC: Stats cards are read-only in Phase 4.
</truths>
</must_haves>

<threat_model>
<assets>
- authenticated dashboard route
- localized dashboard copy
- read-only stats presentation
</assets>
<threats>
- MEDIUM: UI hardcodes English strings and breaks Arabic/localization requirements.
- MEDIUM: Stats cards become tappable links to out-of-scope analytics or filters.
- LOW: Dashboard visual hierarchy becomes generic and misses approved UI contract.
</threats>
<mitigations>
- Add ARB keys and regenerate localizations before widget tests.
- Keep `StatCard` without `onTap` or navigation callback.
- Use `HomePulseCard` as the first focal surface and neutral `HoomiCard` stat cards.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add dashboard localization keys</title>
<read_first>
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `.planning/phases/04-dashboard/04-UI-SPEC.md`
</read_first>
<action>
Add English and Arabic ARB keys for all Phase 4 dashboard copy from the UI-SPEC copywriting table, including:
- `dashboardTitle`
- `dashboardWelcomeBack`
- `dashboardGreetingWithUser`
- `dashboardGreetingWithoutUser`
- `dashboardHomeInventory`
- `dashboardHomePulse`
- `dashboardInsuredValue`
- `dashboardRefresh`
- `dashboardRefreshing`
- `dashboardInventorySnapshot`
- `dashboardTotalItems`
- `dashboardTotalValue`
- `dashboardLocations`
- `dashboardMaintenanceDue`
- `dashboardRecentItems`
- `dashboardRecentEmptyTitle`
- `dashboardRecentEmptyBody`
- `dashboardRecentError`
- `dashboardRecentRetry`
- `dashboardMaintenanceEmptyTitle`
- `dashboardMaintenanceEmptyBody`
- `dashboardMaintenanceError`
- `dashboardMaintenanceRetry`
- `dashboardStatsError`
- `dashboardStatsRetry`
- `dashboardLoading`
- `dashboardError`
- `dashboardRetry`
- `dashboardComingSoon`

Use placeholders for `{firstName}` and `{homeName}` where named above. Run `flutter gen-l10n`.
</action>
<acceptance_criteria>
- `grep -q "dashboardHomePulse" lib/l10n/app_en.arb` exits 0.
- `grep -q "dashboardHomePulse" lib/l10n/app_ar.arb` exits 0.
- `grep -q "dashboardGreetingWithUser" lib/l10n/app_en.arb` exits 0.
- `grep -q "dashboardGreetingWithUser" lib/l10n/app_localizations.dart` exits 0.
- `flutter gen-l10n` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Build dashboard screen shell and stat components</title>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/core/widgets/error_view.dart`
- `lib/core/theme/breakpoints.dart`
- `lib/core/theme/hoomi_colors.dart`
- `lib/core/theme/hoomi_spacing.dart`
- `.planning/phases/04-dashboard/04-UI-SPEC.md`
</read_first>
<action>
Replace `DashboardScreen` with a consumer dashboard screen that:
- reads `dashboardControllerProvider`;
- reads `authControllerProvider` only for user first name if available;
- shows `LoadingView(message: l10n.dashboardLoading, semanticsLabel: l10n.dashboardLoading)` only when no usable data exists and initial loading is active;
- shows `ErrorView(message: l10n.dashboardError, retryLabel: l10n.dashboardRetry, onRetry: controller.load)` only when all sections failed and no usable data exists;
- uses one vertical scroll view with top-level content padding from `HoomiSpacing`;
- renders `DashboardHeader`, `HomePulseCard`, and `DashboardStatsGrid`;
- renders `DashboardInlineError` for stats failure without hiding future recent/maintenance sections.

Create:
- `DashboardHeader` with localized welcome and greeting.
- `HomePulseCard` with total value when stats exists, otherwise total items, using the Terracotta primary surface.
- `DashboardStatsGrid` with 1 column compact, 2 columns medium, 3 columns expanded.
- `StatCard` with icon, label, value, optional helper, no tap callback.
- `DashboardInlineError` with localized message and retry button.

Leave recent and maintenance section bodies as temporary explicit placeholders only if 04-05 has not run yet, but do not keep the old `FeaturePlaceholderView`. Do not add enabled quick-action behavior for Scan, Add Item, Lend Item, Create Report, Manage Modules, or module feature tiles. If a quick-action row is included for visual fidelity, every out-of-phase action must be disabled and use `l10n.dashboardComingSoon`.
</action>
<acceptance_criteria>
- `grep -q "Consumer" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "dashboardControllerProvider" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `test -f lib/features/dashboard/ui/widgets/dashboard_header.dart` exits 0.
- `test -f lib/features/dashboard/ui/widgets/home_pulse_card.dart` exits 0.
- `test -f lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` exits 0.
- `test -f lib/features/dashboard/ui/widgets/stat_card.dart` exits 0.
- `test -f lib/features/dashboard/ui/widgets/dashboard_inline_error.dart` exits 0.
- `grep -q "dashboardHomePulse" lib/features/dashboard/ui/widgets/home_pulse_card.dart` exits 0.
- `grep -q "LayoutBreakpoint" lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` exits 0.
- `! grep -q "FeaturePlaceholderView" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Test loaded stats and total-error rendering</title>
<read_first>
- `test/app_smoke_test.dart`
- `test/core/routing/app_router_test.dart`
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
</read_first>
<action>
Create or extend `test/features/dashboard/dashboard_screen_test.dart` with provider overrides for dashboard state.

Tests must verify:
- loaded stats render `Welcome back`, `Home Pulse`, `Inventory Snapshot`, `Total Items`, `Total Value`, `Locations`, and `Maintenance Due`;
- all-failure/no-data state renders `Hoomi could not load your dashboard. Check the connection and try again.`;
- a stats failure with recent/maintenance data available renders the stats inline error instead of the whole-screen error;
- `StatCard` widgets are not tappable navigation affordances.
</action>
<acceptance_criteria>
- `test -f test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "Home Pulse" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "Inventory Snapshot" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "Hoomi could not load your dashboard" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `flutter test test/features/dashboard/dashboard_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Dashboard placeholder is replaced by a real localized screen shell.
- Header, home pulse, and stats grid meet the Phase 4 UI contract.
- Stats cards remain read-only and section failure can render inline.
</success_criteria>
