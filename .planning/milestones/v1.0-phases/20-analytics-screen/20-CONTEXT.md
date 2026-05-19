# Phase 20: Analytics Screen - Context

**Gathered:** 2026-05-16
**Status:** Ready for planning

<domain>
## Phase Boundary

Replace the `AnalyticsScreen` placeholder with a fully functional analytics screen using the existing `fl_chart ^0.70.2` dependency. Implement `analytics_repository.dart` and `analytics_controller.dart` following dashboard patterns. Render 7 data sections: Value by Category (donut), Value by Location (donut), Most Expensive Items (list), Warranty Expiring (list), Lent Items count card, Maintenance Costs (bar chart), and Total Value Over Time (area line chart with period selector).

</domain>

<decisions>
## Implementation Decisions

### Screen Layout
- Single scrollable `ListView` with section cards — consistent with Dashboard, all data visible
- Period filter is per-chart where applicable: only "Total value over time" card gets a period chips row (1M/3M/6M/1Y/All); other endpoints don't support time filtering
- Pull-to-refresh on the full screen (standard mobile pattern)
- Per-section empty state messages using `DashboardSection.empty` pattern — each section handles its own empty/error independently

### Chart Visual Style
- Pie/donut charts (Category and Location): Donut style with total value shown as center label inside the hollow — `fl_chart PieChart` with `centerSpaceRadius` and `badgeWidget` or `centerWidget`
- Legend placement: Below each donut chart as a color-coded list of labels+values
- "Total value over time" chart: `LineChart` with gradient area fill below the line + period chips row (1M/3M/6M/1Y/All) inside the card header
- "Maintenance costs" chart: `BarChart` with columns per month — visually distinct from the line chart above

### Data Loading UX
- Fetch all 7 API endpoints in parallel using `Future.wait` — matches CalendarRepository pattern, faster UX
- Per-section shimmer skeleton while loading — graceful degradation, faster sections appear first
- Per-section retry button appears on individual section failure — isolated error recovery
- Period selector: Chip row inside the "value over time" card (not SegmentedButton) — lightweight, common analytics pattern

### Lists within Analytics
- Most expensive items: Top 10 shown by default, scrollable within the card
- Warranty expiring: Labeled "Expiring within 30 days" — specific and actionable
- Item rows are tappable — navigate to item detail screen (consistent with all item references in app)
- Lent items: Summary card showing count + "View all" button that navigates to items list filtered by lending status

### Claude's Discretion
- Exact shimmer widget implementation (use existing shimmer pattern from dashboard if available, or simple `CircularProgressIndicator` fallback)
- Exact color palette for donut/bar chart segments (use theme colors, colorScheme variants)
- Card elevation and spacing between sections
- ARB localization key naming for new analytics-specific strings

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/analytics/ui/analytics_screen.dart` — existing placeholder to replace (keeps class name `AnalyticsScreen`)
- `lib/features/dashboard/data/dashboard_repository.dart` — `_guard()` pattern, Dio usage, `Provider<>` wiring
- `lib/features/dashboard/data/dashboard_controller.dart` — `DashboardSection<T>` state model, `StateNotifier` approach
- `lib/features/dashboard/models/dashboard_models.dart` — freezed models including `GroupStatistics` (some fields may overlap)
- `lib/features/calendar/data/calendar_repository.dart` — parallel fetch pattern with `Future.wait`
- `lib/core/widgets/feature_placeholder_view.dart` — used in empty/error section fallbacks if needed

### Established Patterns
- Feature-first arch: new files go in `lib/features/analytics/data/` and `lib/features/analytics/models/`
- Repository: `Provider<AnalyticsRepository>` consuming `dioProvider`, `_guard()` for all HTTP calls
- Controller: `StateNotifier` with state class holding `DashboardSection<T>` per analytics section
- Models: `freezed` + `json_serializable` for API response types
- Riverpod: `@riverpod` codegen annotation pattern used elsewhere in features
- l10n: New ARB keys added to `lib/l10n/app_en.arb` (and other locales)

### Integration Points
- Route: `/analytics` already exists (screen registered in GoRouter); just replace the body implementation
- Navigation: Analytics is already in the bottom nav / drawer — no nav changes needed
- `dioProvider` from `lib/core/api/dio_provider.dart`
- `ApiErrorMapper` from `lib/core/api/api_error_mapper.dart`
- Item detail navigation: `context.push('/items/${item.id}')` for tappable item rows

</code_context>

<specifics>
## Specific Ideas

- No "reports" functionality in this phase — analytics only (reports are Phase 21)
- The 7 API endpoints map directly to 7 screen sections; each section is independently loaded and rendered
- `GET /api/v1/groups/statistics/purchase-price` for value over time — period param TBD from API (check backend routes)
- Use `fl_chart ^0.70.2` exclusively — no additional chart packages

</specifics>

<deferred>
## Deferred Ideas

- Export analytics as PDF/image — out of scope for this phase
- Date range picker (custom range) for value over time — deferred, chips row covers common cases
- Comparison mode (this month vs last month) — out of scope, would require API changes

</deferred>
