# Phase 63: 3D Printing UI Screens - Context

**Gathered:** 2026-05-22
**Status:** Ready for planning
**Depends on:** Phase 62 (models, repo, controllers, routes)

<domain>
## Phase Boundary

Build all UI screens and widgets for the 3D Printing module. Phase 62 provides the data layer (models, repository, controllers, routes). This phase creates 4 screens + ~12 widgets + 1 dashboard integration widget.

Reference implementation: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/frontend/`

### Deliverables

**4 Screens:**
1. `printing_dashboard_screen.dart` — Main `/3d-printing`: KPI stat cards (5), consumption chart, spend chart, usage-by-type donut, spool list, low stock alerts
2. `printing_spool_create_screen.dart` — `/3d-printing/create`: New spool form (material selector, weight, price, dates, location, notes)
3. `printing_spool_detail_screen.dart` — `/3d-printing/:id`: Two-column spool detail + weight gauge + print jobs CRUD
4. `printing_materials_screen.dart` — `/3d-printing/materials`: Material/filament library CRUD list with create/edit dialog

**~12 Widgets:**
- `printing_stats_grid.dart` — 5 KPI stat cards (total/active spools, spend, weight, success rate)
- `printing_consumption_chart.dart` — fl_chart BarChart, monthly consumption
- `printing_spend_chart.dart` — fl_chart LineChart, quarterly spend
- `printing_material_donut.dart` — fl_chart PieChart, usage by material type
- `printing_spool_card.dart` — Card with color swatch, material name, weight gauge
- `printing_low_stock_row.dart` — Warning row for spools below threshold
- `printing_weight_gauge.dart` — Linear gauge (green/yellow/red) for weight remaining
- `printing_filament_picker_sheet.dart` — Modal bottom sheet for filament selection
- `printing_weight_adjust_sheet.dart` — Modal for weight input + notes
- `printing_job_form_sheet.dart` — Modal for creating/editing print job
- `printing_job_tile.dart` — List tile for job (name, weight, duration, status badge)
- `printing_filament_form_dialog.dart` — Dialog for create/edit filament (type toggle: filament vs resin)
- `printing_filament_card.dart` — Card showing color, name, type, manufacturer

**1 Dashboard Widget:**
- `printing_spools_widget.dart` — Top 4 active spools with mini weight gauges for main dashboard

### Reference UI (Vue.js → Flutter mapping)

| Vue Page | Flutter Screen | Key Components |
|----------|---------------|----------------|
| `pages/printing/index.vue` | `printing_dashboard_screen.dart` | StatCards, ConsumptionChart, SpendChart, UsageByTypeChart, LowStockAlerts, spool table |
| `pages/printing/create.vue` | `printing_spool_create_screen.dart` | MaterialSelector, weight/price/date fields, location picker |
| `pages/printing/[id].vue` | `printing_spool_detail_screen.dart` | WeightGauge, weight adjustment, print jobs table |
| `pages/printing/materials.vue` | `printing_materials_screen.dart` | Material table with dialog for create/edit |
| `dashboard/FilamentStock.vue` | `printing_spools_widget.dart` | Mini weight gauges, top 4 spools |

</domain>

<decisions>
## Implementation Decisions

### Charting
- **D-01:** Use `fl_chart` (already in pubspec.yaml). BarChart for consumption, LineChart for spend, PieChart for material breakdown. Follow patterns from `lib/features/analytics/ui/widgets/`.

### Weight Gauge
- **D-02:** Custom `PrintingWeightGauge` widget using `LinearProgressIndicator` or `CustomPaint`. Color thresholds: >50% green, 10-50% yellow, <10% red. Reusable on both dashboard cards and detail screen.

### Form Patterns
- **D-03:** Spool create form follows `SupplyItemCreateScreen` pattern. `ConsumerStatefulWidget` with `Form` + `GlobalKey<FormState>`.
- **D-04:** Filament form uses dialog (not full screen) since the material list is typically managed inline. Toggle between filament and resin field sets.
- **D-05:** Print job form uses modal bottom sheet (same as weight adjustment).

### Dashboard Integration
- **D-06:** Add `PrintingSpoolsWidget` to `dashboard_screen.dart` wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.premium)`.

### Claude's Discretion
- Layout: Use `CustomScrollView` + `SliverList` for dashboard, `ListView` for simpler lists
- Color swatch: simple `Container` with `BoxDecoration(shape: BoxShape.circle, color: hexColor)`
- Material badge: similar to `CategoryBadge` pattern from subscription tracker
- Location picker: reuse existing `TaxonomyPickerField` or equivalent from supplies feature

</decisions>

<existing_patterns>
## Key Reference Files

| Purpose | Path |
|---------|------|
| Dashboard screen pattern | `lib/features/food/ui/food_dashboard_screen.dart` |
| Create screen pattern | `lib/features/supplies/ui/supplies_item_create_screen.dart` |
| Detail screen pattern | `lib/features/supplies/ui/supplies_item_detail_screen.dart` |
| Chart widgets | `lib/features/analytics/ui/widgets/` |
| BarChart reference | `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` |
| Bottom sheet pattern | `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` |
| Dashboard widget pattern | `lib/features/dashboard/ui/widgets/` |
| Stat card widget | `lib/core/widgets/stat_card.dart` (or equivalent in dashboard) |

</existing_patterns>
