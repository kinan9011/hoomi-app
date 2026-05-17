---
phase: 4
plan: 04-06-add-refresh-responsive-layout-and-verify
type: execute
wave: 6
depends_on:
  - 04-05-build-recent-and-maintenance-sections
files_modified:
  - lib/features/dashboard/ui/dashboard_screen.dart
  - lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart
  - test/features/dashboard/dashboard_screen_test.dart
  - test/app_smoke_test.dart
autonomous: true
requirements:
  - DASH-05
  - INTG-05
---

<objective>
Finish dashboard pull-to-refresh, responsive layout polish, smoke-test updates, and full Phase 4 verification.
</objective>

<requirements_addressed>
DASH-05, INTG-05
</requirements_addressed>

<must_haves>
<truths>
- DASH-05: Dashboard supports pull-to-refresh and responsive card grids.
- D-10: Pull-to-refresh keeps successfully loaded content visible during refresh.
- UI-SPEC: Use a single vertical scroll container with `RefreshIndicator`.
- UI-SPEC: Stats grid is 1 column on phone, 2 columns on tablet, and 3 columns on desktop.
- UI-SPEC: Dashboard content must clear the Phase 3 bottom navigation, rail, and desktop sidebar.
- INTG-05: Each phase runs code generation, Flutter analysis, and a Linux smoke run when feasible.
</truths>
</must_haves>

<threat_model>
<assets>
- dashboard refresh behavior
- responsive shell integration
- Phase 4 verification signal
</assets>
<threats>
- MEDIUM: RefreshIndicator wraps the wrong scrollable and does not trigger reliably.
- MEDIUM: Desktop/RTL/card sizing causes overflow inside the authenticated shell.
- MEDIUM: Smoke tests still expect the old dashboard placeholder.
</threats>
<mitigations>
- Use one always-scrollable dashboard scroll view under `RefreshIndicator`.
- Add widget tests for compact, medium, and expanded widths.
- Update smoke tests to assert real dashboard copy.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add pull-to-refresh behavior</title>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `.planning/phases/04-dashboard/04-UI-SPEC.md`
</read_first>
<action>
Update `DashboardScreen` so the dashboard content is wrapped by:
- `RefreshIndicator(onRefresh: () => ref.read(dashboardControllerProvider.notifier).refresh(), semanticsLabel: l10n.dashboardRefreshing, child: CustomScrollView(...) or SingleChildScrollView(... AlwaysScrollableScrollPhysics ...))`.

During refresh:
- existing loaded stats/recent/maintenance content remains visible;
- a small progress affordance is allowed, but do not replace the whole screen with `LoadingView` when `state.hasAnyData` is true;
- failed sections continue to show their inline retry states.
</action>
<acceptance_criteria>
- `grep -q "RefreshIndicator" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "dashboardRefreshing" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "refresh()" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
- `grep -q "AlwaysScrollableScrollPhysics" lib/features/dashboard/ui/dashboard_screen.dart` exits 0 OR `grep -q "CustomScrollView" lib/features/dashboard/ui/dashboard_screen.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Polish responsive layout and smoke tests</title>
<read_first>
- `lib/features/dashboard/ui/dashboard_screen.dart`
- `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart`
- `lib/core/routing/adaptive_shell.dart`
- `lib/core/theme/breakpoints.dart`
- `test/app_smoke_test.dart`
- `test/features/dashboard/dashboard_screen_test.dart`
</read_first>
<action>
Ensure dashboard layout follows:
- compact width `<600`: one stat column, single-column sections;
- medium width `600-899`: two stat columns;
- expanded width `>=900`: three stat columns and readable max content width;
- no nested `HoomiCard` surfaces;
- no dashboard content hidden behind bottom navigation or shell chrome.

Update `test/app_smoke_test.dart` so authenticated boot expects real dashboard copy such as `Home Pulse` or `Inventory Snapshot`, not `Dashboard Coming Next`.

Extend `dashboard_screen_test.dart` to pump compact, medium, and expanded sizes and assert the dashboard renders without overflow exceptions.
</action>
<acceptance_criteria>
- `grep -q "Dashboard Coming Next" test/app_smoke_test.dart` exits 1.
- `grep -q "Home Pulse" test/app_smoke_test.dart` exits 0 OR `grep -q "Inventory Snapshot" test/app_smoke_test.dart` exits 0.
- `grep -q "390" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "700" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `grep -q "1200" test/features/dashboard/dashboard_screen_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_screen_test.dart test/app_smoke_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Run Phase 4 verification</title>
<read_first>
- `.planning/ROADMAP.md`
- `.planning/phases/04-dashboard/04-VALIDATION.md`
- `pubspec.yaml`
- `l10n.yaml`
</read_first>
<action>
Run the Phase 4 verification sequence:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test test/features/dashboard
flutter test
```

Attempt the roadmap smoke run when feasible:

```bash
flutter run -d linux
```

If Linux smoke cannot run in the current environment, record the exact blocker in the executor summary rather than claiming it passed.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter analyze --no-fatal-infos` exits 0.
- `flutter test test/features/dashboard` exits 0.
- `flutter test` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test test/features/dashboard`
- `flutter test`
- `flutter run -d linux` when feasible
</verification>

<success_criteria>
- Dashboard refresh keeps existing useful content visible.
- Responsive stats/grid layout works across compact, medium, and expanded widths.
- Phase 4 focused and full verification commands pass, with any Linux smoke blocker documented.
</success_criteria>
