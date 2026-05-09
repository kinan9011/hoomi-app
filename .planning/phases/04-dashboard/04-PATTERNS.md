# Phase 04 Pattern Map

**Created:** 2026-05-09
**Phase:** 04 - Dashboard

## Purpose

Map planned Phase 4 files to existing project patterns so execution can replace the dashboard placeholder without reintroducing stale `lib/src` code, generated OpenAPI clients, or out-of-scope feature behavior.

## Existing Analogs

| Planned File | Closest Existing Analog | Reuse Guidance |
|--------------|-------------------------|----------------|
| `lib/features/dashboard/models/dashboard_models.dart` | `lib/features/auth/models/auth_models.dart` | Use `freezed`/`json_serializable`, generated `*.freezed.dart` and `*.g.dart`, and small model tests. |
| `lib/features/dashboard/data/dashboard_repository.dart` | `lib/features/auth/data/auth_repository.dart` | Inject shared `Dio`, own endpoint paths, parse typed models, and map `DioException` through `ApiErrorMapper`. |
| `lib/features/dashboard/data/dashboard_controller.dart` | `lib/features/auth/auth_controller.dart` | Use explicit Riverpod provider plus state object; prefer section-level state over one `AsyncValue` so partial failures render. |
| `lib/features/dashboard/ui/dashboard_screen.dart` | `lib/core/routing/app_router.dart`, `lib/features/dashboard/ui/dashboard_screen.dart` | Replace placeholder only; keep route path and shell ownership unchanged. |
| `lib/features/dashboard/ui/widgets/*.dart` | `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, `empty_state_view.dart` | Compose local dashboard widgets from core primitives; do not nest `HoomiCard` inside `HoomiCard`. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Phase 2 and Phase 3 l10n additions | Add dashboard-specific strings, then run `flutter gen-l10n`; never hardcode visible dashboard copy. |
| `test/features/dashboard/*` | `test/features/auth/*`, `test/core/routing/*` | Use fake Dio adapters for repository tests and provider overrides for widget/controller tests. |

## Concrete Current Patterns

### Repository Guard

`AuthRepository` uses this pattern:

```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) {
      throw mapped;
    }

    throw ApiErrorMapper.map(error);
  }
}
```

Dashboard repository should copy this pattern so `ErrorInterceptor` and `ApiErrorMapper` behavior stay consistent.

### Current Dashboard Route

`lib/core/routing/app_router.dart` already imports `DashboardScreen` and maps `/dashboard` in the first `StatefulShellBranch`. Phase 4 should only replace the widget implementation and add feature files. It should not change route constants, shell branch order, module drawer behavior, auth redirects, or primary navigation metadata.

### Current Dashboard Placeholder

`lib/features/dashboard/ui/dashboard_screen.dart` is a `StatelessWidget` using `FeaturePlaceholderView`. Phase 4 replaces this with a `ConsumerWidget` or widget that consumes `dashboardControllerProvider`.

### Responsive Tokens

Use:
- `BuildContext.breakpoint`
- `LayoutBreakpoint.compact`
- `LayoutBreakpoint.medium`
- `LayoutBreakpoint.expanded`
- `HoomiSpacing` constants
- `HoomiColors` theme extension

Do not copy raw JSX design values such as 10px gaps, 22px radii, or decorative background circles.

## Planned File Ownership

| File | Role |
|------|------|
| `lib/features/dashboard/models/dashboard_models.dart` | Stats, recent item, maintenance alert, pagination, and section-state data types. |
| `lib/features/dashboard/data/dashboard_repository.dart` | Calls `/groups/statistics`, `/items`, and `/maintenance`. |
| `lib/features/dashboard/data/dashboard_controller.dart` | Loads sections in parallel, preserves partial data, owns refresh/retry behavior. |
| `lib/features/dashboard/ui/dashboard_screen.dart` | Single scrollable dashboard screen with `RefreshIndicator`. |
| `lib/features/dashboard/ui/widgets/dashboard_header.dart` | Greeting and home context. |
| `lib/features/dashboard/ui/widgets/home_pulse_card.dart` | Primary total value or total item summary. |
| `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` | Responsive stats grid. |
| `lib/features/dashboard/ui/widgets/stat_card.dart` | Read-only dashboard stat card. |
| `lib/features/dashboard/ui/widgets/recent_items_section.dart` | Display-only recent items section. |
| `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` | Maintenance-due-only alerts section. |
| `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart` | Section-level error and retry surface. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Dashboard copy in English and Arabic. |
| `test/features/dashboard/*` | Model, repository, controller, and UI tests. |

## Constraints Extracted

- Do not use `/api/v1/groups/statistics/maintenance`; it is not registered by the backend.
- Do not use `/api/v1/groups/statistics/warranty-expiring` for Phase 4 maintenance alerts.
- Do not add real quick action behavior, module management, item detail navigation, scanner behavior, or analytics charts.
- Do not make recent item rows navigate or open placeholder detail sheets.
- Do not replace successful section data with a whole-screen error during refresh.
- Do not hardcode user-facing dashboard copy outside ARB/localizations.
- Do not import from `lib/src` or `packages/hoomi_api`.

## Pattern Mapping Complete
