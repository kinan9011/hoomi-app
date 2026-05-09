---
phase: 4
plan: 04-02-add-dashboard-repository
type: execute
wave: 2
depends_on:
  - 04-01-add-dashboard-models
files_modified:
  - lib/features/dashboard/data/dashboard_repository.dart
  - test/features/dashboard/dashboard_repository_test.dart
autonomous: true
requirements:
  - DASH-02
---

<objective>
Add the hand-crafted dashboard repository that calls group statistics, recent items, and scheduled maintenance endpoints with exact backend paths and query parameters.
</objective>

<requirements_addressed>
DASH-02
</requirements_addressed>

<must_haves>
<truths>
- DASH-02: Dashboard repository calls group statistics, recent items, and maintenance endpoints.
- D-01: Maintenance alerts mean maintenance due only.
- D-02: The old `/api/v1/groups/statistics/maintenance` endpoint is suspect and must not be used.
- D-03: Warranty-expiring dashboard content is deferred.
- Research: stats endpoint is `GET /api/v1/groups/statistics`.
- Research: recent endpoint is `GET /api/v1/items?page=1&pageSize=10&orderBy=createdAt`.
- Research: maintenance endpoint is `GET /api/v1/maintenance?status=scheduled`.
</truths>
</must_haves>

<threat_model>
<assets>
- authenticated dashboard data
- group-scoped inventory data
- maintenance entry data
</assets>
<threats>
- HIGH: Repository calls an unregistered maintenance endpoint and ships a broken dashboard.
- HIGH: Repository uses warranty-expiring data under a maintenance label.
- MEDIUM: Raw `DioException` details leak past the repository boundary.
</threats>
<mitigations>
- Repository tests assert exact paths and query parameters.
- Do not reference `warranty-expiring` in repository code.
- Reuse the auth repository `_guard` pattern and `ApiErrorMapper`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create dashboard repository provider and methods</title>
<read_first>
- `lib/core/api/dio_provider.dart`
- `lib/core/api/api_error_mapper.dart`
- `lib/features/auth/data/auth_repository.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
- `.planning/phases/04-dashboard/04-RESEARCH.md`
</read_first>
<action>
Create `lib/features/dashboard/data/dashboard_repository.dart` with:
- `final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) => DashboardRepository(ref.read(dioProvider)));`
- `class DashboardRepository`.
- `Future<GroupStatistics> fetchStatistics()` calling `_dio.get<Map<String, dynamic>>('/api/v1/groups/statistics')` and parsing `GroupStatistics.fromJson(response.data ?? const {})`.
- `Future<RecentItemsPage> fetchRecentItems({int pageSize = 10})` calling `_dio.get<Map<String, dynamic>>('/api/v1/items', queryParameters: {'page': 1, 'pageSize': pageSize, 'orderBy': 'createdAt'})`.
- `Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({int limit = 10})` calling `_dio.get<List<dynamic>>('/api/v1/maintenance', queryParameters: {'status': 'scheduled'})`, parsing every map with `MaintenanceAlert.fromJson`, and returning `take(limit).toList(growable: false)`.
- `_guard<T>` matching the auth repository pattern for `DioException` and `ApiErrorMapper.map(error)`.

Do not call `/api/v1/groups/statistics/maintenance` or `/api/v1/groups/statistics/warranty-expiring`.
</action>
<acceptance_criteria>
- `test -f lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "dashboardRepositoryProvider" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "/api/v1/groups/statistics" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "/api/v1/items" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "orderBy" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "createdAt" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "/api/v1/maintenance" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `grep -q "scheduled" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `! grep -q "statistics/maintenance" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
- `! grep -q "warranty-expiring" lib/features/dashboard/data/dashboard_repository.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Test repository endpoint paths and query parameters</title>
<read_first>
- `test/features/auth/auth_repository_test.dart`
- `lib/features/dashboard/data/dashboard_repository.dart`
- `lib/features/dashboard/models/dashboard_models.dart`
</read_first>
<action>
Create `test/features/dashboard/dashboard_repository_test.dart` using the existing fake `HttpClientAdapter` style from auth repository tests.

Tests must verify:
- `fetchStatistics` calls path `/api/v1/groups/statistics`.
- `fetchRecentItems(pageSize: 7)` calls path `/api/v1/items` and query parameters `page=1`, `pageSize=7`, `orderBy=createdAt`.
- `fetchMaintenanceAlerts(limit: 2)` calls path `/api/v1/maintenance`, query parameter `status=scheduled`, and returns only 2 parsed alerts from a longer response.
- a Dio failure maps to an `AppException` through the repository guard.

Run:

```bash
flutter test test/features/dashboard/dashboard_repository_test.dart
```
</action>
<acceptance_criteria>
- `test -f test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `grep -q "/api/v1/groups/statistics" test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `grep -q "/api/v1/items" test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `grep -q "pageSize" test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `grep -q "/api/v1/maintenance" test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `grep -q "scheduled" test/features/dashboard/dashboard_repository_test.dart` exits 0.
- `flutter test test/features/dashboard/dashboard_repository_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/dashboard/dashboard_repository_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Dashboard data access uses only verified backend endpoints.
- Maintenance alerts are scheduled maintenance entries, not warranty or cost analytics.
- Repository hides Dio/backend shape behind typed models.
</success_criteria>
