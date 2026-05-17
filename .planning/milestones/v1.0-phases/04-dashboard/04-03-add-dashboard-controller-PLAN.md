---
phase: 4
plan: 04-03-add-dashboard-controller
type: execute
wave: 3
depends_on:
  - 04-02-add-dashboard-repository
files_modified:
  - lib/features/dashboard/data/dashboard_controller.dart
  - test/features/dashboard/dashboard_controller_test.dart
autonomous: true
requirements:
  - DASH-03
---

<objective>
Add a Riverpod dashboard controller that loads stats, recent items, and maintenance alerts in parallel while preserving section-level data and errors.
</objective>

<requirements_addressed>
DASH-03
</requirements_addressed>

<must_haves>
<truths>
- DASH-03: Dashboard controller loads stats, recent items, and alerts in parallel.
- D-09: Mixed endpoint outcomes render a partial dashboard.
- D-10: Pull-to-refresh retries data loading without replacing successfully loaded content with whole-screen error.
- D-11: Section-level empty/error states must be explicit and localized by the UI.
- Research: `StateNotifier<DashboardState>` is lower risk than a single `AsyncValue` for partial failures.
</truths>
</must_haves>

<threat_model>
<assets>
- dashboard section data
- refresh behavior
- user-visible error state
</assets>
<threats>
- HIGH: One failed endpoint hides all successfully loaded dashboard data.
- MEDIUM: Refresh clears existing data and creates unnecessary blank/error states.
- MEDIUM: Exceptions become strings too early, blocking localized UI copy.
</threats>
<mitigations>
- Store each section in `DashboardSection<T>`.
- Keep previous section data during refresh until replacement succeeds.
- Store `AppException?` or generic exception object in section state; UI chooses localized copy.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create dashboard state and controller</title>
<read_first>
- `lib/features/auth/auth_controller.dart`
- `lib/features/dashboard/data/dashboard_repository.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
- `lib/core/api/app_exception.dart`
- `.planning/phases/04-dashboard/04-CONTEXT.md`
- `.planning/phases/04-dashboard/04-RESEARCH.md`
</read_first>
<action>
Create `lib/features/dashboard/data/dashboard_controller.dart`.

Include:
- `enum DashboardSectionStatus { initial, loading, loaded, empty, failure }`.
- immutable `DashboardSection<T>` with fields `status`, `T? data`, `Object? error`, getters `hasData`, `isLoading`, `isFailure`, and factories/helpers for `initial`, `loading`, `loaded`, `empty`, `failure`.
- `DashboardState` with fields:
  - `DashboardSection<GroupStatistics> stats`
  - `DashboardSection<List<RecentDashboardItem>> recentItems`
  - `DashboardSection<List<MaintenanceAlert>> maintenanceAlerts`
  - `bool isRefreshing`
  - getters `hasAnyData`, `hasTotalFailure`, and `isInitialLoading`.
- `final dashboardControllerProvider = StateNotifierProvider<DashboardController, DashboardState>((ref) => DashboardController(repository: ref.read(dashboardRepositoryProvider))..load());`
- `DashboardController.load()` that starts stats, recent, and maintenance requests without serial waiting, then updates each section from its result.
- `DashboardController.refresh()` that sets `isRefreshing: true`, keeps existing section data visible, reloads all sections, and sets `isRefreshing: false`.
- Optional section retry methods `reloadStats`, `reloadRecentItems`, and `reloadMaintenanceAlerts` if they keep the UI simpler.

Do not convert failures into localized strings in the controller.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "dashboardControllerProvider" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "class DashboardState" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "class DashboardSection" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "Future.wait" lib/features/dashboard/data/dashboard_controller.dart` exits 0 OR `grep -q "wait" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "isRefreshing" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
- `grep -q "hasTotalFailure" lib/features/dashboard/data/dashboard_controller.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Test partial loading and refresh behavior</title>
<read_first>
- `test/features/auth/auth_controller_test.dart`
- `lib/features/dashboard/data/dashboard_controller.dart`
- `lib/features/dashboard/data/dashboard_repository.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
</read_first>
<action>
Create `test/features/dashboard/dashboard_controller_test.dart` using a fake or mock `DashboardRepository`.

Tests must verify:
- all three repository calls are made during `load`.
- full success sets stats, recent items, and maintenance alerts to loaded or empty sections.
- stats failure plus recent and maintenance success produces `hasAnyData == true` and `hasTotalFailure == false`.
- full failure produces `hasTotalFailure == true`.
- `refresh()` keeps previous loaded data while refresh is in progress and clears `isRefreshing` when complete.
</action>
<acceptance_criteria>
- `test -f test/features/dashboard/dashboard_controller_test.dart` exits 0.
- `grep -q "hasAnyData" test/features/dashboard/dashboard_controller_test.dart` exits 0.
- `grep -q "hasTotalFailure" test/features/dashboard/dashboard_controller_test.dart` exits 0.
- `grep -q "isRefreshing" test/features/dashboard/dashboard_controller_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_controller_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/dashboard/dashboard_controller_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Controller loads dashboard sections in parallel.
- Mixed failures preserve successful dashboard sections.
- Refresh does not blank usable content.
</success_criteria>
