# Phase 63: 3D Printing UI Screens - Research

**Researched:** 2026-05-22
**Domain:** Flutter UI — screens, widgets, fl_chart, Riverpod async patterns
**Confidence:** HIGH

---

## Summary

Phase 63 builds the UI layer for the 3D Printing module on top of Phase 62's complete data layer. All controllers, models, routes, and the repository are already in place. This phase is purely additive: create `lib/features/printing/ui/` with 4 screens and 14 widgets (including 1 dashboard integration widget).

The codebase has mature, stable UI patterns from food, supplies, and analytics features that map directly onto the printing screens. The 63-UI-SPEC.md is fully pre-populated with exact widget contracts, copywriting, color tokens, spacing tokens, and interaction contracts — making this phase primarily a mechanical implementation task with no design ambiguity.

The only non-trivial decisions are: (1) the `PrintingWeightGauge` color-threshold logic, (2) the `_ColorPickerField` in `PrintingFilamentFormDialog` (no existing color picker in codebase — needs inline hex `TextFormField` fallback), and (3) integrating `PrintingSpoolsWidget` into `dashboard_screen.dart` alongside existing `SubscriptionGuard`-wrapped widgets.

**Primary recommendation:** Follow food dashboard + supplies create patterns exactly. The UI-SPEC is the authoritative contract — no design decisions needed during planning.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Use `fl_chart` (already in pubspec.yaml). BarChart for consumption, LineChart for spend, PieChart for material breakdown. Follow patterns from `lib/features/analytics/ui/widgets/`.
- **D-02:** Custom `PrintingWeightGauge` widget using `LinearProgressIndicator`. Color thresholds: >50% green, 10–50% yellow, <10% red. Reusable on both dashboard cards and detail screen.
- **D-03:** Spool create form follows `SupplyItemCreateScreen` pattern. `ConsumerStatefulWidget` with `Form` + `GlobalKey<FormState>`.
- **D-04:** Filament form uses dialog (not full screen). Toggle between filament and resin field sets.
- **D-05:** Print job form uses modal bottom sheet (same as weight adjustment).
- **D-06:** Add `PrintingSpoolsWidget` to `dashboard_screen.dart` wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.premium)`.

### Claude's Discretion
- Layout: Use `CustomScrollView` + `SliverList` for dashboard, `ListView` for simpler lists
- Color swatch: simple `Container` with `BoxDecoration(shape: BoxShape.circle, color: hexColor)`
- Material badge: similar to `CategoryBadge` pattern from subscription tracker
- Location picker: reuse existing `TaxonomyPickerField` or equivalent from supplies feature

### Deferred Ideas (OUT OF SCOPE)
- None specified
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| PRNT-05 | User can view 3D printing dashboard showing 5 KPI stat cards, consumption/spend/material-type charts, spool list, and low stock alerts | `PrintingDashboardScreen` + `PrintingStatsGrid` + 3 chart widgets + `PrintingSpoolCard` + `PrintingLowStockRow` — all specified in 63-UI-SPEC.md |
| PRNT-06 | User can create/view/edit/delete spools and print jobs, with weight gauge visualization and manual weight adjustment | `PrintingSpoolCreateScreen` + `PrintingSpoolDetailScreen` + `PrintingWeightGauge` + `PrintingWeightAdjustSheet` + `PrintingJobFormSheet` + `PrintingJobTile` |
| PRNT-07 | User can manage material/filament library (CRUD) with filament vs resin type toggle, and printing module appears as dashboard widget showing top active spools | `PrintingMaterialsScreen` + `PrintingFilamentFormDialog` + `PrintingFilamentCard` + `PrintingSpoolsWidget` (in dashboard_screen.dart) |
</phase_requirements>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| KPI stat cards | Frontend (Flutter widget) | Controller (data) | Pure display from printingStatsProvider |
| Charts (bar/line/donut) | Frontend (Flutter widget) | Controller (analytics data) | fl_chart renders data from printingAnalyticsControllerProvider |
| Spool list + low stock | Frontend (Flutter widget) | Controller (filtered state) | PrintingSpoolsState.filteredSpools already separates low-stock |
| Spool create form | Frontend (Flutter widget) | API (via controller) | ConsumerStatefulWidget drives repository mutation |
| Weight gauge | Frontend (stateless widget) | — | Pure computation: remaining/initial ratio |
| Print job CRUD | Frontend (modal sheets) | Controller (spool detail family) | printingSpoolDetailControllerProvider(spoolId) owns job list |
| Filament library CRUD | Frontend (dialog) | Controller (filaments list) | printingFilamentsControllerProvider owns list state |
| Dashboard integration | Frontend (dashboard_screen.dart) | SubscriptionGuard | Widget injected into existing dashboard scroll, gated by premium tier |

---

## Standard Stack

### Core (all already in pubspec.yaml) [VERIFIED: codebase]

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_riverpod | in pubspec | State management | Project standard — all features use it |
| go_router | in pubspec | Navigation | AppRoutes.threeDPrinting* constants already registered |
| fl_chart | ^0.70.2 | BarChart, LineChart, PieChart | D-01 locked decision; already used in analytics widgets |
| flutter Material 3 | SDK | UI components | Project standard — HoomiColors/HoomiSpacing/HoomiTypography |

### Supporting

| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| google_fonts | in pubspec | Plus Jakarta Sans | Applied via HoomiTypography — no direct import needed |
| intl | in pubspec | Date/currency formatting | Use `DateFormat` for purchased/opened dates, `NumberFormat` for price |

**No new packages required.** All dependencies are already declared.

---

## Package Legitimacy Audit

No new packages to install. All required libraries are already in `pubspec.yaml`. Registry vetting not needed for this phase.

---

## Architecture Patterns

### System Architecture Diagram

```
User action
    │
    ▼
Screen (ConsumerWidget / ConsumerStatefulWidget)
    │  ref.watch(controller)
    ▼
Controller (Riverpod AsyncNotifier / StateNotifier)     ← Phase 62
    │  state changes trigger rebuild
    ▼
Widget tree renders (StatelessWidget leaves)
    │
    ├─ Modal sheets / dialogs (showModalBottomSheet / showDialog)
    │       │  ref.read(controller.notifier).mutate()
    │       └─ success → Navigator.pop + SnackBar
    │
    └─ Dashboard integration
           PrintingSpoolsWidget → SubscriptionGuard → dashboard_screen.dart
```

### Recommended Project Structure

```
lib/features/printing/
├── data/                          ← Phase 62 (complete)
│   ├── printing_repository.dart
│   ├── printing_spools_controller.dart
│   ├── printing_spool_detail_controller.dart
│   ├── printing_filaments_controller.dart
│   ├── printing_analytics_controller.dart
│   └── printing_stats_provider.dart
├── models/                        ← Phase 62 (complete)
└── ui/                            ← Phase 63 (this phase)
    ├── printing_dashboard_screen.dart
    ├── printing_spool_create_screen.dart
    ├── printing_spool_detail_screen.dart
    ├── printing_materials_screen.dart
    └── widgets/
        ├── printing_stats_grid.dart
        ├── printing_consumption_chart.dart
        ├── printing_spend_chart.dart
        ├── printing_material_donut.dart
        ├── printing_spool_card.dart
        ├── printing_low_stock_row.dart
        ├── printing_weight_gauge.dart
        ├── printing_filament_picker_sheet.dart
        ├── printing_weight_adjust_sheet.dart
        ├── printing_job_form_sheet.dart
        ├── printing_job_tile.dart
        ├── printing_filament_form_dialog.dart
        ├── printing_filament_card.dart
        └── printing_spools_widget.dart
```

Plus one edit to: `lib/features/dashboard/ui/dashboard_screen.dart`

### Pattern 1: Dashboard Screen (food_dashboard_screen.dart model)

**What:** ConsumerWidget with early-exit state guards, then CustomScrollView with Slivers.
**When to use:** PrintingDashboardScreen

```dart
// Source: lib/features/food/ui/food_dashboard_screen.dart
class PrintingDashboardScreen extends ConsumerWidget {
  const PrintingDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spoolsState = ref.watch(printingSpoolsControllerProvider);
    final statsAsync = ref.watch(printingStatsProvider);
    final analyticsAsync = ref.watch(printingAnalyticsControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;

    // State guard: loading with no cache
    if (spoolsState.status == PrintingSpoolsStatus.loading &&
        spoolsState.allSpools.isEmpty) {
      return Scaffold(body: LoadingView(message: l10n.printingLoadingSpools));
    }
    // ... then CustomScrollView with SliverToBoxAdapter sections
  }
}
```

### Pattern 2: Create Screen (supply_item_create_screen.dart model)

**What:** ConsumerStatefulWidget, TextEditingControllers in initState/dispose, Form + GlobalKey, AppBar save action.
**When to use:** PrintingSpoolCreateScreen

```dart
// Source: lib/features/supplies/ui/supply_item_create_screen.dart
class PrintingSpoolCreateScreen extends ConsumerStatefulWidget {
  const PrintingSpoolCreateScreen({super.key});
  @override
  ConsumerState<PrintingSpoolCreateScreen> createState() =>
      _PrintingSpoolCreateScreenState();
}

class _PrintingSpoolCreateScreenState
    extends ConsumerState<PrintingSpoolCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _initialWeightCtrl;
  late final TextEditingController _remainingWeightCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _notesCtrl;
  String? _selectedFilamentId;
  String? _selectedLocationId;
  DateTime? _purchasedAt;
  DateTime? _openedAt;
  bool _submitting = false;

  @override
  void dispose() {
    _initialWeightCtrl.dispose();
    // ...
    super.dispose();
  }
}
```

### Pattern 3: fl_chart BarChart (analytics_bar_card.dart model)

**What:** BarChart with bottom axis labels, no borders, no grid.
**When to use:** PrintingConsumptionChart

```dart
// Source: lib/features/analytics/ui/widgets/analytics_bar_card.dart
BarChart(
  BarChartData(
    barGroups: data.asMap().entries.map((e) => BarChartGroupData(
      x: e.key,
      barRods: [BarChartRodData(
        toY: e.value.weightG.toDouble(),
        color: colors.accent,
        width: density.cardPad,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
      )],
    )).toList(),
    titlesData: FlTitlesData(
      bottomTitles: AxisTitles(sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 28,
        getTitlesWidget: (val, _) => Text(
          data[val.toInt()].month,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
      )),
      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    ),
    gridData: FlGridData(show: false),
    borderData: FlBorderData(show: false),
  ),
)
```

### Pattern 4: Dashboard Widget + SubscriptionGuard

**What:** Widget added to dashboard_screen.dart inside `SubscriptionGuard`.
**When to use:** PrintingSpoolsWidget integration (D-06)

```dart
// Source: lib/features/dashboard/ui/dashboard_screen.dart (lines 152-156 pattern)
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Printing',
  child: PrintingSpoolsWidget(),
),
```

Add after existing `ActiveShoppingListWidget` SubscriptionGuard block, with `SectionHeader('3D Printing')` preceding it.

### Pattern 5: Modal Bottom Sheet

**What:** `showModalBottomSheet` with drag handle, radiusLg top corners, Column layout.
**When to use:** PrintingWeightAdjustSheet, PrintingJobFormSheet, PrintingFilamentPickerSheet

```dart
// Source: lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart pattern
showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusLg),
    ),
  ),
  builder: (ctx) => const PrintingWeightAdjustSheet(spoolId: id),
);
```

### Pattern 6: AsyncValue widget guard (detail screens)

**What:** Standard Riverpod AsyncValue.when for detail screens.
**When to use:** PrintingSpoolDetailScreen, PrintingMaterialsScreen

```dart
// Project-wide pattern
final spoolAsync = ref.watch(printingSpoolDetailControllerProvider(spoolId));
return spoolAsync.when(
  loading: () => const Scaffold(body: LoadingView(message: '...')),
  error: (e, _) => Scaffold(body: ErrorView(message: '...', onRetry: () => ref.refresh(...))),
  data: (state) => _buildContent(context, ref, state),
);
```

### Anti-Patterns to Avoid

- **Raw hex colors:** Never use `Color(0xFF...)` directly — always `Theme.of(context).extension<HoomiColors>()!.accent` etc.
- **Literal spacing doubles:** Never `SizedBox(height: 16)` — use `HoomiSpacing.md` or `density.gap`.
- **Hardcoded strings:** All user-visible text via `AppLocalizations.of(context)!` with `printing.*` key prefix.
- **Optimistic updates:** UI-SPEC explicitly says no optimistic updates — wait for server confirmation before updating lists.
- **Skipping Semantics:** All charts, gauges, cards, and tiles need `Semantics(label: ...)` per UI-SPEC accessibility contract.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Weight gauge colors | Custom threshold widget | `LinearProgressIndicator` + `_gaugeColor` method | D-02 locked; simpler, consistent with system |
| Stat card skeletons | Custom loading animation | `StatCard(value: null)` | Existing behavior already renders skeleton |
| Loading/error states | Custom indicators | `LoadingView` / `ErrorView` from `lib/core/widgets/` | Project-standard, consistent UX |
| Empty states | Custom empty UI | `EmptyStateView` from `lib/core/widgets/` | Project-standard |
| Section headers | Custom text+divider | `SectionHeader` widget from `lib/core/widgets/section_header.dart` | Used across all features |
| Location picker | Custom field | Reuse `TaxonomyPickerField` or supplies category picker sheet pattern | Already implemented |
| Filament color input | Color wheel picker | Hex `TextFormField` with validation | No color picker widget exists in codebase |
| Confirm delete | Custom confirm dialog | Standard `showDialog(AlertDialog(...))` with danger button | Consistent with rest of app |

**Key insight:** Nearly every UI primitive needed already exists. The task is wiring, not inventing.

---

## Common Pitfalls

### Pitfall 1: AppRoutes naming mismatch
**What goes wrong:** Using `AppRoutes.printingDashboard` (doesn't exist) instead of `AppRoutes.threeDPrinting`.
**Why it happens:** Intuitive naming differs from actual constants.
**How to avoid:** The confirmed route constants are:
- `AppRoutes.threeDPrinting` → `/3d-printing`
- `AppRoutes.threeDPrintingCreate` → `/3d-printing/create`
- `AppRoutes.threeDPrintingMaterials` → `/3d-printing/materials`
- `AppRoutes.threeDPrintingDetail(id)` → `/3d-printing/$id`
**Warning signs:** Compile error on `AppRoutes.printingDashboard`.

### Pitfall 2: Weight gauge divide-by-zero
**What goes wrong:** `remaining / initial` crashes when `initial == 0`.
**Why it happens:** New spools or malformed data could have initialWeight = 0.
**How to avoid:** Guard: `initial > 0 ? (remaining / initial).clamp(0.0, 1.0) : 0.0`.

### Pitfall 3: fl_chart PieChart empty data
**What goes wrong:** `PieChart` with empty sections list throws assertion error.
**Why it happens:** Analytics may return empty list before data exists.
**How to avoid:** Guard: `if (data.isEmpty) return SizedBox.shrink()` before building PieChartData.

### Pitfall 4: PrintingSpoolsWidget in dashboard — missing import + SectionHeader
**What goes wrong:** Widget added to dashboard_screen.dart without corresponding `SectionHeader` or with wrong featureName.
**Why it happens:** Mechanical oversight when editing an existing file.
**How to avoid:** Dashboard integration = 3 insertions: (1) import, (2) `SectionHeader('3D Printing')`, (3) `SubscriptionGuard(featureName: 'Printing', child: PrintingSpoolsWidget())`.

### Pitfall 5: L10n keys not added to ARB files
**What goes wrong:** `AppLocalizations.of(context)!.printingXxx` compiles but crashes at runtime with MissingPluginException or lookup error.
**Why it happens:** Keys defined in code but not added to `lib/l10n/app_en.arb` and `app_ar.arb`.
**How to avoid:** Each plan wave that introduces new `printing.*` l10n references must include ARB additions as a prerequisite task.

### Pitfall 6: Color hex parsing from API string
**What goes wrong:** `Color(spool.colorHex!)` fails if colorHex is `"#FF0000"` (string with #) instead of int.
**Why it happens:** Backend may return hex strings; Flutter `Color()` takes int.
**How to avoid:** Parse: `Color(int.parse(hexStr.replaceAll('#', '0xFF')))`. Wrap in try/catch, fallback to `colors.info`.

---

## Code Examples

### PrintingWeightGauge (D-02 complete implementation)
```dart
// Derived from: 63-UI-SPEC.md widget contract + D-02 locked decision
class PrintingWeightGauge extends StatelessWidget {
  const PrintingWeightGauge({
    super.key,
    required this.remaining,
    required this.initial,
  });

  final double remaining;
  final double initial;

  Color _gaugeColor(HoomiColors colors) {
    if (initial <= 0) return colors.success;
    final ratio = remaining / initial;
    if (ratio > 0.50) return colors.success;
    if (ratio >= 0.10) return colors.warning;
    return colors.danger;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ratio = initial > 0 ? (remaining / initial).clamp(0.0, 1.0) : 0.0;
    final gaugeColor = _gaugeColor(colors);

    return Semantics(
      label: 'Weight gauge: ${remaining.toStringAsFixed(0)}g of '
          '${initial.toStringAsFixed(0)}g remaining',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text('Weight remaining',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    )),
            const Spacer(),
            Text('${remaining.toStringAsFixed(0)}g / ${initial.toStringAsFixed(0)}g',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: gaugeColor,
                    )),
          ]),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8, // semantic widget boundary — literal permitted
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation(gaugeColor),
            ),
          ),
        ],
      ),
    );
  }
}
```

### L10n keys needed (Wave 0 prerequisite)
All `printing.*` keys from 63-UI-SPEC.md Copywriting Contract must be added to:
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`

Approximately 80 keys. Phase 62-03 added 58 keys — check which are already present before adding.

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| StatefulWidget for Riverpod screens | ConsumerStatefulWidget | Riverpod 2.x | Required for ref in initState; all create/detail screens use this |
| context.push vs context.go | `context.push` for drill-down, `context.go` for tab-level | — | Detail screens use push (backstack); dashboard tab switches use go |
| fl_chart FlDotData(show: false) | `FlDotData(show: false)` — constructor unchanged | fl_chart 0.70.x | No breaking change; existing analytics_bar_card.dart pattern valid |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | No color picker widget exists in codebase; hex TextFormField is the fallback | Don't Hand-Roll | Low — if one exists (e.g. in shopping), use it; doesn't block implementation |
| A2 | Phase 62 L10n added 58 keys; some printing.* keys from UI-SPEC may already exist in ARB files | Common Pitfalls | Low — duplicate keys fail loudly at build time |
| A3 | `PrintingSpoolsState.filteredSpools` contains active (non-archived) spools suitable for dashboard widget top-4 | Architecture | Medium — if controller doesn't filter by active, widget must apply client-side filter |

---

## Open Questions (RESOLVED)

1. **Edit spool route (`/3d-printing/:id/edit`)**
   - What we know: `PrintingSpoolDetailScreen` AppBar has an "Edit spool" icon that calls `context.push(AppRoutes.printingSpoolEdit(spoolId))`
   - What's unclear: No edit screen is listed in Phase 63 deliverables or routes (Phase 62 registered routes don't include an edit route). The UI-SPEC shows the action but no screen.
   - RESOLVED: Planner chose option (b) — reuse `PrintingSpoolCreateScreen` with an optional `initialSpool` param for pre-population. No separate edit screen. Plan 63-05 implements this.

2. **Top-4 active spools filtering for PrintingSpoolsWidget**
   - What we know: UI-SPEC says "top 4 active spools" from `printingSpoolsControllerProvider`
   - What's unclear: Controller state has `allSpools` and `filteredSpools` — which field, and is "active" defined by `archived == false`?
   - RESOLVED: Use `state.allSpools.where((s) => !s.archived).take(4)` as implemented in plan 63-06.

---

## Environment Availability

Step 2.6: SKIPPED — phase is code-only Flutter UI additions. No external CLI tools, databases, or services beyond the existing Flutter SDK and running Hoomi backend (already verified in Phase 62 planning).

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) |
| Config file | none (standard Flutter project) |
| Quick run command | `flutter test lib/features/printing/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| PRNT-05 | Dashboard renders stat grid and chart widgets | widget | `flutter test lib/features/printing/ -x` | ❌ Wave 0 |
| PRNT-06 | Weight gauge shows correct color at thresholds | unit | `flutter test lib/features/printing/` | ❌ Wave 0 |
| PRNT-07 | FilamentFormDialog toggle switches field sets | widget | `flutter test lib/features/printing/` | ❌ Wave 0 |

### Wave 0 Gaps
- [ ] `test/features/printing/printing_weight_gauge_test.dart` — unit tests for _gaugeColor threshold logic (>50%, 10-50%, <10%, edge cases: 0g, 50%, 10% exact)
- [ ] `test/features/printing/printing_dashboard_screen_test.dart` — smoke test: widget renders without exception with mocked providers

*(Existing test infrastructure: `flutter test` works project-wide — no framework setup needed)*

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V5 Input Validation | yes | Form validators on weight fields (positive number, remaining ≤ initial) |
| V2 Authentication | no | Routes already gated by SubscriptionGuard + GoRouter redirect in Phase 62 |
| V4 Access Control | no | Premium gate handled by SubscriptionGuard(requiredTier: SubscriptionTier.premium) |
| V6 Cryptography | no | UI-only phase, no crypto operations |

No new security surfaces introduced. All API calls go through `PrintingRepository` (Phase 62). Input validation is the only ASVS concern: weight fields must reject negatives and ensure remaining ≤ initial.

---

## Sources

### Primary (HIGH confidence)
- `lib/features/printing/data/printing_spools_controller.dart` — verified PrintingSpoolsState shape, status enum [VERIFIED: codebase]
- `lib/features/food/ui/food_dashboard_screen.dart` — verified dashboard pattern: state guards → CustomScrollView → SliverToBoxAdapter sections [VERIFIED: codebase]
- `lib/features/supplies/ui/supply_item_create_screen.dart` — verified ConsumerStatefulWidget + Form + GlobalKey pattern [VERIFIED: codebase]
- `lib/features/analytics/ui/widgets/analytics_bar_card.dart` — verified fl_chart BarChart API, titlesData pattern [VERIFIED: codebase]
- `lib/features/dashboard/ui/dashboard_screen.dart` — verified SubscriptionGuard usage: requiredTier, featureName, child [VERIFIED: codebase]
- `lib/core/routing/app_router.dart` — verified AppRoutes.threeDPrinting* constant names [VERIFIED: codebase]
- `.planning/phases/63-printing-ui-screens/63-UI-SPEC.md` — authoritative widget contracts, copywriting, color/spacing tokens [VERIFIED: project artifact]
- `.planning/phases/63-printing-ui-screens/63-CONTEXT.md` — locked decisions D-01 through D-06 [VERIFIED: project artifact]

### Secondary (MEDIUM confidence)
- `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart` — dashboard widget structure pattern [VERIFIED: codebase]

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages confirmed in pubspec, no new dependencies
- Architecture: HIGH — all patterns verified in codebase, controllers verified in Phase 62 output
- Pitfalls: HIGH — all verified against actual codebase (route names, controller state shape)

**Research date:** 2026-05-22
**Valid until:** 2026-06-22 (stable patterns; only invalidated if Phase 62 controller APIs change)
