# Phase 04 Research: Dashboard

**Created:** 2026-05-09
**Phase:** 04 - Dashboard
**Question:** What do we need to know to plan the dashboard well?

## Scope Summary

Phase 4 replaces the authenticated `/dashboard` placeholder with a real dashboard home screen. It should add dashboard models, a Dio repository, a Riverpod controller, responsive UI sections, partial failure handling, pull-to-refresh, localized copy, and focused tests. It must not add item-detail navigation, item search/filtering, scanner behavior, module management, subscription gating, or warranty-expiring alert behavior.

## Backend Endpoint Findings

### Inventory Statistics

Use:

```text
GET /api/v1/groups/statistics
```

Evidence:
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` registers `/groups/statistics`.
- `HandleGroupStatistics` returns `repo.GroupStatistics`.
- `repo.GroupStatistics` JSON fields are:
  - `totalUsers`
  - `totalItems`
  - `totalLocations`
  - `totalTags`
  - `totalItemPrice`
  - `totalWithWarranty`

Dashboard stats should map `totalItemPrice` to the UI's "Total Value" copy.

### Recent Items

Use:

```text
GET /api/v1/items?page=1&pageSize=10&orderBy=createdAt
```

Evidence:
- `/api/v1/items` is registered in `mountInventoryRoutes`.
- `HandleItemsGetAll` reads `page`, `pageSize`, `q`, `locations`, `tags`, `parentIds`, `includeArchived`, `fields`, and `orderBy`.
- `QueryByGroup` sorts `orderBy=createdAt` descending, so no separate `order=desc` parameter is required.
- Response shape is `PaginationResult[ItemSummary]`:
  - `page`
  - `pageSize`
  - `total`
  - `items`

Useful `ItemSummary` fields for Phase 4 display:
- `id`
- `assetId`
- `name`
- `description`
- `quantity`
- `purchasePrice`
- `insuranceValue`
- `createdAt`
- `updatedAt`
- `location.name` when present
- `thumbnailId` or `imageId` when present

Recent rows must remain display-only until Phase 7.

### Maintenance Due Alerts

Use:

```text
GET /api/v1/maintenance?status=scheduled
```

Do not use:

```text
GET /api/v1/groups/statistics/maintenance
```

Evidence:
- The source MVP plan mentions `/groups/statistics/maintenance`, but `routes.go` does not register it.
- Registered statistics maintenance endpoint is `/groups/statistics/maintenance-costs`, which is monthly cost analytics, not due alerts.
- Registered warranty endpoint is `/groups/statistics/warranty-expiring`, explicitly out of Phase 4 scope.
- `mountInventoryRoutes` registers `/maintenance`.
- `HandleMaintenanceGetAll` accepts `MaintenanceFilters`.
- `MaintenanceFilters.status` supports `scheduled`, `completed`, and `both`.
- `GetAllMaintenance` defaults to `scheduled` and orders by scheduled date.

Response shape is a list of `MaintenanceEntryWithDetails`, containing:
- `id`
- `itemId`
- `itemName`
- `completedDate`
- `scheduledDate`
- `name`
- `description`
- `cost`
- `recurringIntervalDays`

Repository should request `status=scheduled`, then cap the displayed list client-side, for example the first 5 or 10 entries, because the endpoint has no documented `limit` query parameter.

## Existing App Patterns

### Data and Repository

Use the Phase 2 hand-crafted repository pattern:
- provider in the repository file;
- constructor receives `Dio`;
- endpoint paths live inside the repository;
- `_guard` catches `DioException` and maps to `ApiErrorMapper.map(error)`;
- repository returns typed models, not raw maps.

Closest analog:
- `lib/features/auth/data/auth_repository.dart`

### Models

Use `freezed` and `json_serializable` like auth models:
- `part 'dashboard_models.freezed.dart';`
- `part 'dashboard_models.g.dart';`
- test JSON parsing in `test/features/dashboard/dashboard_models_test.dart`.

Closest analog:
- `lib/features/auth/models/auth_models.dart`

### Controller

Current app uses explicit Riverpod providers and `StateNotifier` for auth. For dashboard partial section state, use a dedicated immutable state object plus `StateNotifier` or an `AsyncNotifier` only if partial data can be preserved cleanly. A `StateNotifier<DashboardState>` is lower risk because Phase 4 needs to keep successful sections visible while others fail.

Recommended controller state:
- `DashboardState.initial()`
- fields for each section:
  - `DashboardSection<GroupStatistics> stats`
  - `DashboardSection<List<RecentDashboardItem>> recentItems`
  - `DashboardSection<List<MaintenanceAlert>> maintenanceAlerts`
- `bool isInitialLoading`
- `bool isRefreshing`
- `bool get hasAnyData`
- `bool get hasTotalFailure`

Each section should independently track loading, data, and `AppException? error`. This supports D-09 through D-11.

### UI

Replace:
- `lib/features/dashboard/ui/dashboard_screen.dart`

Add:
- `lib/features/dashboard/ui/widgets/dashboard_header.dart`
- `lib/features/dashboard/ui/widgets/home_pulse_card.dart`
- `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart`
- `lib/features/dashboard/ui/widgets/stat_card.dart`
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`
- `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart`

Reuse:
- `HoomiCard`
- `LoadingView`
- `ErrorView`
- `EmptyStateView`
- `HoomiSpacing`
- `HoomiColors`
- `HoomiBreakpoints`
- `Theme.of(context).textTheme`

Keep a single scroll container under `RefreshIndicator`.

### Localization

Add all dashboard strings to:
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`

Then regenerate:

```bash
flutter gen-l10n
```

Tests should assert visible English copy such as:
- `Welcome back`
- `Home Pulse`
- `Inventory Snapshot`
- `Recent Items`
- `Maintenance Due`
- `No maintenance due`

## Validation Architecture

Test framework:
- Flutter widget/unit tests through `flutter test`.

Fast feedback commands:

```bash
flutter test test/features/dashboard/dashboard_models_test.dart test/features/dashboard/dashboard_repository_test.dart test/features/dashboard/dashboard_controller_test.dart
flutter test test/features/dashboard/dashboard_screen_test.dart
```

Full phase verification:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test test/features/dashboard
flutter test
```

Required automated coverage:
- model parsing for statistics, recent items pagination, and maintenance alerts;
- exact repository endpoint paths and query parameters;
- controller parallel/partial success behavior;
- controller refresh preserving previous successful data;
- dashboard loaded state renders the required sections;
- dashboard total failure renders `ErrorView`;
- recent item rows do not navigate or expose enabled tap behavior;
- responsive stat grid changes columns at compact, medium, and expanded widths where practical.

Manual verification:
- Linux smoke run remains the roadmap standard when feasible:

```bash
flutter run -d linux
```

## Planning Recommendations

1. Plan models first so repository and tests can use concrete types.
2. Plan repository second, with tests for exact backend paths:
   - `/api/v1/groups/statistics`
   - `/api/v1/items` with `page=1`, `pageSize=10`, `orderBy=createdAt`
   - `/api/v1/maintenance` with `status=scheduled`
3. Plan controller third, with partial section state as the core behavior.
4. Plan UI after controller state exists, starting with header, pulse, stats grid, and localization.
5. Add recent and maintenance sections after the screen shell can render loaded state.
6. Finish with pull-to-refresh, responsive polish, l10n generation, build runner, analysis, and dashboard tests.

## Risks and Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| Maintenance endpoint confusion | Dashboard shows warranty or wrong analytics as maintenance alerts | Lock repository to `/api/v1/maintenance?status=scheduled`; cite D-01 through D-03 in plans |
| Partial failures collapse into whole-screen error | Violates D-09 and D-10 | Model each section independently and test mixed success/failure |
| Recent items become accidental navigation | Pulls Phase 7 scope into Phase 4 | Keep row widgets non-tappable and assert no `InkWell`/navigation callback |
| UI overuses Terracotta | One-note palette and weak hierarchy | Reserve accent for home pulse/retry/focus and use neutral cards elsewhere |
| L10n generated files omitted | Build fails after ARB changes | Include `flutter gen-l10n` in UI plan verification |

## RESEARCH COMPLETE
