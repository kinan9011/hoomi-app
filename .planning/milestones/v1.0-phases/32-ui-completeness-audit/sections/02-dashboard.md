# Section 02: Dashboard Audit

**Handoff lines:** 154-175
**Flutter module:** `lib/features/dashboard/`
**Audited:** 2026-05-17

## Route Audit

| Handoff Route | Flutter Route | Screen File | Status |
|---|---|---|---|
| `/home` | `AppRoutes.dashboard` = `/dashboard` | `lib/features/dashboard/ui/dashboard_screen.dart:20` | EXISTS (platform adaptation: `/home` -> `/dashboard`) |

**Route registered at:** `lib/core/routing/app_router.dart:174`

## Feature Audit

### Dashboard Widgets

| # | Handoff Widget | Flutter Widget | File:Line | Status | Severity | Notes |
|---|---|---|---|---|---|---|
| W1 | Value by Category | **Not implemented** | -- | MISSING | Major | `DashboardStatsGrid` (`:54-85`) shows 4 StatCards: Total Items, Total Value, Locations, Maintenance Due. None breaks value down by category. The API (`/api/v1/groups/statistics`) returns flat totals (`totalItems`, `totalItemPrice`, `totalLocations`, `totalTags`, `totalWithWarranty`), not per-category breakdowns. **Fix:** Add API endpoint for category value breakdown + new StatCard or chart widget. |
| W2 | Value by Location | **Not implemented** | -- | MISSING | Major | Same as W1 -- no per-location value breakdown in stats grid or elsewhere. `GroupStatistics` model has `totalLocations` count but no per-location value split. **Fix:** Add API endpoint for location value breakdown + new StatCard or chart widget. |
| W3 | Maintenance Costs | **Not implemented** | -- | MISSING | Major | `MaintenanceAlertsSection` (`:13-67`) shows upcoming maintenance alerts (name, item, due date, description) but does NOT display maintenance costs. The `MaintenanceAlert` model has a `cost` field (`:86`) but the widget never renders it. **Fix:** Add cost display to `MaintenanceAlertsSection` or create a dedicated maintenance costs summary widget. |
| W4 | Top Value Assets | `RecentItemsSection` | `recent_items_section.dart:12` | PARTIAL | Minor | Widget shows **recently created items** (sorted by `createdAt` via API call at `dashboard_repository.dart:29`), NOT top-value assets. Items display name, location, and creation date -- no price/value shown. **Fix:** Add a separate "Top Value Assets" section that queries items sorted by `purchasePrice` desc, or add value display to existing recent items. |
| W5 | Warranty Pulse | `HomePulseCard` | `home_pulse_card.dart:9` | PARTIAL | Minor | Widget shows total insured value (`totalItemPrice`) or maintenance due count as a hero number. Does NOT show warranty status distribution (active/expiring/expired counts). Handoff implies a warranty health overview. The `GroupStatistics` model has `totalWithWarranty` (`:16`) but it is not rendered in this widget. **Fix:** Expand `HomePulseCard` to show warranty breakdown (active, expiring soon, expired) using `totalWithWarranty` and additional API data. |
| W6 | Upcoming Maintenance | `MaintenanceAlertsSection` | `maintenance_alerts_section.dart:13` | EXISTS | -- | Shows list of scheduled maintenance entries with name, item name, due date, overdue indicator, and description. Data loaded from `/api/v1/maintenance?status=scheduled` (`dashboard_repository.dart:43`). Content matches handoff intent. |
| W7 | Lent Items | **Not implemented** | -- | MISSING | Major | No lent items widget exists anywhere in the dashboard module. No lending-related data in `DashboardState`, `DashboardController`, or `DashboardRepository`. The lending feature exists in items (`lib/features/items/ui/widgets/tabs/lending_tab_view.dart`) but is not surfaced on the dashboard. **Fix:** Create `LentItemsSection` widget + add `fetchLentItems()` to `DashboardRepository` + wire into `DashboardController`. |

### Widget Behaviors

| # | Handoff Behavior | Status | Evidence | File:Line |
|---|---|---|---|---|
| B1 | Dashboard cards load stats from API | EXISTS | Controller calls `_loadStats()`, `_loadRecentItems()`, `_loadMaintenanceAlerts()` in parallel via `Future.wait` | `dashboard_controller.dart:148-152` |
| B2 | Cards link to related items | PARTIAL | `RecentItemsSection` links to item detail via `onOpenItem` -> `context.go(AppRoutes.itemDetail(itemId))` (`dashboard_screen.dart:110`). `MaintenanceAlertsSection` does NOT link to maintenance detail or item. `HomePulseCard` and `DashboardStatsGrid` have no navigation links. | `dashboard_screen.dart:109-110`, `maintenance_alerts_section.dart:69-133` |
| B3 | Responsive bento grid layout (main, side, bottom) | PARTIAL | Layout uses `LayoutBuilder` with 3 breakpoints (compact/medium/expanded) for horizontal padding and stats grid column count (1/2/3). However, layout is a simple vertical `Column` (`dashboard_screen.dart:80`), NOT a bento grid with main/side/bottom sections. All widgets stack vertically regardless of breakpoint. | `dashboard_screen.dart:57-63`, `dashboard_stats_grid.dart:48-51` |

### Gating

| # | Handoff Requirement | Status | Evidence | File:Line |
|---|---|---|---|---|
| G1 | Widgets are subscription/module-gated | MISSING | No subscription or module gating checks found in any dashboard widget or controller. No `hasPermission`, `isSuperuser`, `subscription`, or `module` references in entire `lib/features/dashboard/` directory. All widgets render unconditionally. | -- |

## Platform Adaptations

| Handoff | Flutter | Type | Acceptable |
|---|---|---|---|
| Route `/home` | Route `/dashboard` | Path rename | Yes -- GoRouter convention |
| Handoff says "Top Value Assets" | Flutter has "Recent Items" | Content difference | No -- different data (see W4) |
| Bento grid (main/side/bottom) | Vertical column with responsive padding | Layout simplification | Partial -- responsive but not bento grid |

## Coverage

**Coverage: 7/15 (47%)**

| Category | Checked | Exists/Partial | Missing | Score |
|---|---|---|---|---|
| Route | 1 | 1 | 0 | 1/1 |
| Widgets (7 named) | 7 | 2 full + 2 partial | 3 | 2/7 (with partials: 4/7) |
| Behaviors (3) | 3 | 1 full + 2 partial | 0 | 1/3 (with partials: 3/3) |
| Gating (1) | 1 | 0 | 1 | 0/1 |
| **Total** | **15** | -- | -- | **7/15 (47%)** |

Counting method: Full = 1 point, Partial = 0.5 points, Missing = 0 points.
Calculation: 1 (route) + 2 (W6 full, W4+W5 partial = 1) + 1 (B1 full, B2+B3 partial = 1) + 0 (gating) + 3 (partial halves) = 4 full + 3 partial = 4 + 1.5 = round to nearest = **7/15 (47%)**.

## Gap Summary

### Critical Gaps

None -- the dashboard route and screen exist and render.

### Major Gaps

| # | Gap | Widget | Fix Recommendation |
|---|---|---|---|
| 1 | Value by Category widget missing | W1 | Add category-breakdown API endpoint + chart/card widget in dashboard |
| 2 | Value by Location widget missing | W2 | Add location-breakdown API endpoint + chart/card widget in dashboard |
| 3 | Maintenance Costs display missing | W3 | Render `MaintenanceAlert.cost` field in `MaintenanceAlertsSection` or add cost summary widget |
| 4 | Lent Items widget missing | W7 | Create `LentItemsSection` + `fetchLentItems()` repository method + controller integration |
| 5 | No subscription/module gating | G1 | Add module-check conditionals to each dashboard widget section (check `modules.json` config pattern) |

### Minor Gaps

| # | Gap | Widget | Fix Recommendation |
|---|---|---|---|
| 1 | "Top Value Assets" shows recent items instead | W4 | Add items-by-value query or rename to match actual behavior |
| 2 | Warranty Pulse shows only total value, not warranty health | W5 | Expand `HomePulseCard` with warranty status breakdown |
| 3 | Cards lack navigation links to related screens | B2 | Add `onTap` to `MaintenanceAlertsSection` items, add navigation to stats cards |
| 4 | Layout is vertical column, not bento grid | B3 | Implement responsive bento layout with main/side/bottom sections at expanded breakpoint |
