# Phase 63: 3D Printing UI Screens - Pattern Map

**Mapped:** 2026-05-22
**Files analyzed:** 18 (4 screens + 13 widgets + 1 dashboard edit)
**Analogs found:** 18 / 18

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/printing/ui/printing_dashboard_screen.dart` | screen | request-response | `lib/features/food/ui/food_dashboard_screen.dart` | exact |
| `lib/features/printing/ui/printing_spool_create_screen.dart` | screen | CRUD | `lib/features/supplies/ui/supply_item_create_screen.dart` | exact |
| `lib/features/printing/ui/printing_spool_detail_screen.dart` | screen | CRUD | `lib/features/supplies/ui/supply_item_detail_screen.dart` | exact |
| `lib/features/printing/ui/printing_materials_screen.dart` | screen | CRUD | `lib/features/supplies/ui/supplies_list_screen.dart` | role-match |
| `lib/features/printing/ui/widgets/printing_stats_grid.dart` | widget | request-response | `lib/features/food/ui/widgets/food_stats_grid.dart` | exact |
| `lib/features/printing/ui/widgets/printing_consumption_chart.dart` | widget | request-response | `lib/features/analytics/ui/widgets/analytics_bar_card.dart` | exact |
| `lib/features/printing/ui/widgets/printing_spend_chart.dart` | widget | request-response | `lib/features/analytics/ui/widgets/analytics_line_card.dart` | exact |
| `lib/features/printing/ui/widgets/printing_material_donut.dart` | widget | request-response | `lib/features/analytics/ui/widgets/analytics_donut_card.dart` | exact |
| `lib/features/printing/ui/widgets/printing_spool_card.dart` | widget | request-response | `lib/features/supplies/ui/widgets/supply_item_card.dart` | exact |
| `lib/features/printing/ui/widgets/printing_low_stock_row.dart` | widget | request-response | `lib/features/supplies/ui/widgets/supply_item_card.dart` (low-stock chip) | role-match |
| `lib/features/printing/ui/widgets/printing_weight_gauge.dart` | widget | transform | — (no existing gauge; use RESEARCH.md spec) | no-analog |
| `lib/features/printing/ui/widgets/printing_filament_picker_sheet.dart` | widget | request-response | `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` | exact |
| `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` | widget | CRUD | `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` | role-match |
| `lib/features/printing/ui/widgets/printing_job_form_sheet.dart` | widget | CRUD | `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` | role-match |
| `lib/features/printing/ui/widgets/printing_job_tile.dart` | widget | request-response | `lib/features/supplies/ui/widgets/supply_item_card.dart` | role-match |
| `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` | widget | CRUD | `lib/features/supplies/ui/supply_item_create_screen.dart` (Form pattern) | role-match |
| `lib/features/printing/ui/widgets/printing_filament_card.dart` | widget | request-response | `lib/features/supplies/ui/widgets/supply_item_card.dart` | exact |
| `lib/features/printing/ui/widgets/printing_spools_widget.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart` | exact |
| `lib/features/dashboard/ui/dashboard_screen.dart` *(edit)* | screen | request-response | self — insert `SubscriptionGuard` block | exact |

---

## Pattern Assignments

### `printing_dashboard_screen.dart` (screen, request-response)

**Analog:** `lib/features/food/ui/food_dashboard_screen.dart`

**Imports pattern** (lines 1-20):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/data/appearance_notifier.dart';
// Replace food imports with printing equivalents:
import '../data/printing_spools_controller.dart';
import '../data/printing_stats_provider.dart';
import '../data/printing_analytics_controller.dart';
import 'widgets/printing_stats_grid.dart';
import 'widgets/printing_consumption_chart.dart';
import 'widgets/printing_spend_chart.dart';
import 'widgets/printing_material_donut.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_low_stock_row.dart';
```

**State guard cascade** (food_dashboard_screen.dart lines 35-74):
```dart
// Guard 1: initial loading
if (state.status == PrintingSpoolsStatus.loading && state.allSpools.isEmpty) {
  return Scaffold(
    body: LoadingView(
      message: l10n.printingLoadingSpools,
      semanticsLabel: l10n.printingLoadingSpools,
    ),
  );
}
// Guard 2: total failure
if (state.status == PrintingSpoolsStatus.failure && state.allSpools.isEmpty) {
  return Scaffold(
    body: ErrorView(
      message: l10n.printingDashboardError,
      retryLabel: l10n.retry,
      onRetry: controller.retry,
    ),
  );
}
// Guard 3: empty state
if (state.status == PrintingSpoolsStatus.empty) {
  return Scaffold(
    appBar: AppBar(title: Text(l10n.printingDashboardTitle)),
    body: EmptyStateView(
      icon: Icons.print_outlined,
      title: l10n.printingDashboardEmpty,
      subtitle: l10n.printingDashboardEmptyBody,
      action: FilledButton(
        onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
        child: Text(l10n.printingDashboardEmptyCta),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      tooltip: l10n.printingAddSpoolTooltip,
      onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
      child: const Icon(Icons.add),
    ),
  );
}
```

**Scaffold + CustomScrollView structure** (food_dashboard_screen.dart lines 87-203):
```dart
return Scaffold(
  floatingActionButton: FloatingActionButton(
    tooltip: l10n.printingAddSpoolTooltip,
    onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
    child: const Icon(Icons.add),
  ),
  body: SafeArea(
    child: RefreshIndicator(
      semanticsLabel: l10n.printingDashboardRefreshing,
      onRefresh: controller.refresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final breakpoint = constraints.breakpoint;
          final horizontalPadding = switch (breakpoint) {
            LayoutBreakpoint.compact => HoomiSpacing.md,
            LayoutBreakpoint.medium => HoomiSpacing.lg,
            LayoutBreakpoint.expanded => HoomiSpacing.xl,
          };
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: colors.bgRaised,
                title: Text(l10n.printingDashboardTitle,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.category_outlined),
                    tooltip: l10n.printingMaterials,
                    onPressed: () => context.push(AppRoutes.threeDPrintingMaterials),
                  ),
                ],
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(horizontalPadding, HoomiSpacing.lg, horizontalPadding, HoomiSpacing.xl),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    PrintingStatsGrid(statsAsync: statsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.printingConsumptionSection),
                    PrintingConsumptionChart(analyticsAsync: analyticsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.printingSpendSection),
                    PrintingSpendChart(analyticsAsync: analyticsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.printingMaterialBreakdown),
                    PrintingMaterialDonut(analyticsAsync: analyticsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(
                      label: l10n.printingSpoolsSection,
                      actionLabel: l10n.printingSeeAll,
                      onAction: () {},
                    ),
                    // low stock rows first
                    ...lowStockSpools.map((s) => PrintingLowStockRow(spool: s)),
                    // spool cards
                    ...state.allSpools.map((s) => PrintingSpoolCard(
                      spool: s,
                      onTap: () => context.push(AppRoutes.threeDPrintingDetail(s.id)),
                    )),
                    const SizedBox(height: HoomiSpacing.xl2),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    ),
  ),
);
```

---

### `printing_spool_create_screen.dart` (screen, CRUD)

**Analog:** `lib/features/supplies/ui/supply_item_create_screen.dart`

**Class structure** (lines 15-57):
```dart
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
  late final TextEditingController _colorHexCtrl;
  String? _selectedFilamentId;
  String? _selectedLocationId;
  DateTime? _purchasedAt;
  DateTime? _openedAt;

  @override
  void initState() {
    super.initState();
    _initialWeightCtrl = TextEditingController();
    _remainingWeightCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
    _colorHexCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _initialWeightCtrl.dispose();
    _remainingWeightCtrl.dispose();
    _priceCtrl.dispose();
    _notesCtrl.dispose();
    _colorHexCtrl.dispose();
    super.dispose();
  }
}
```

**Scaffold + Form layout** (supply_item_create_screen.dart lines 74-197):
```dart
return Scaffold(
  appBar: AppBar(
    title: Text(l10n.printingSpoolCreateTitle),
    leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
  ),
  body: Form(
    key: _formKey,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // FilamentPickerField (InkWell wrapping InputDecorator — same as category picker)
          InkWell(
            onTap: _showFilamentPicker,
            child: InputDecorator(
              decoration: InputDecoration(labelText: l10n.printingFilamentLabel),
              child: Text(filamentName, style: Theme.of(context).textTheme.bodyLarge),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _initialWeightCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.printingInitialWeightLabel),
            validator: (v) {
              final n = double.tryParse(v ?? '');
              if (n == null || n <= 0) return l10n.printingWeightMustBePositive;
              return null;
            },
          ),
          // ... remaining fields same pattern
        ],
      ),
    ),
  ),
  bottomNavigationBar: Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: SizedBox(
      height: 64,
      child: Consumer(
        builder: (context, ref, _) {
          final isSubmitting = ref.watch(
            printingSpoolsControllerProvider.select(
              (s) => s.createStatus == PrintingMutationStatus.submitting,
            ),
          );
          return FilledButton(
            onPressed: isSubmitting ? null : _doSubmit,
            child: isSubmitting
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l10n.printingSpoolCreateCta),
          );
        },
      ),
    ),
  ),
);
```

**Modal bottom sheet invocation** (supply_item_create_screen.dart lines 246-260):
```dart
void _showFilamentPicker() {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => PrintingFilamentPickerSheet(
      selectedFilamentId: _selectedFilamentId,
      onSelected: (id) => setState(() => _selectedFilamentId = id),
    ),
  );
}
```

**Date picker tap** (supply_item_create_screen.dart lines 229-238):
```dart
onTap: () async {
  final d = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
  );
  if (d != null) setState(() => _purchasedAt = d);
},
```

**Submit + error feedback** (supply_item_create_screen.dart lines 262-307):
```dart
Future<void> _doSubmit() async {
  if (!_formKey.currentState!.validate()) return;
  final l10n = AppLocalizations.of(context)!;
  final request = PrintingSpoolCreate(/* fields from controllers */);
  await ref.read(printingSpoolsControllerProvider.notifier).createSpool(request);
  if (!mounted) return;
  final state = ref.read(printingSpoolsControllerProvider);
  if (state.createStatus == PrintingMutationStatus.failure) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.printingSpoolCreateError)));
    return;
  }
  ref.read(printingSpoolsControllerProvider.notifier).refresh();
  ref.read(printingSpoolsControllerProvider.notifier).clearCreateFeedback();
  if (mounted) {
    context.pop();
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.printingSpoolCreateSuccess)));
  }
}
```

---

### `printing_spool_detail_screen.dart` (screen, CRUD)

**Analog:** `lib/features/supplies/ui/supply_item_detail_screen.dart`

**Imports + class header** (lines 1-29):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_spool_detail_controller.dart';
import 'widgets/printing_weight_gauge.dart';
import 'widgets/printing_weight_adjust_sheet.dart';
import 'widgets/printing_job_form_sheet.dart';
import 'widgets/printing_job_tile.dart';

class PrintingSpoolDetailScreen extends ConsumerWidget {
  const PrintingSpoolDetailScreen({super.key, required this.spoolId});
  final String spoolId;
```

**ref.listen delete navigation** (supply_item_detail_screen.dart lines 32-47):
```dart
ref.listen(
  printingSpoolDetailControllerProvider(spoolId).select((s) => s.deleteStatus),
  (prev, next) {
    if (next == PrintingMutationStatus.success) {
      controller.clearDeleteFeedback();
      if (context.mounted) {
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.printingSpoolDeleteSuccess)));
      }
    }
  },
);
```

**State guard cascade** (supply_item_detail_screen.dart lines 50-84):
```dart
if (state.status == PrintingSpoolDetailStatus.loading && state.detail == null) {
  return Scaffold(body: LoadingView(message: l10n.printingSpoolDetailLoading, semanticsLabel: l10n.printingSpoolDetailLoading));
}
if (state.status == PrintingSpoolDetailStatus.notFound) {
  return Scaffold(body: Center(child: EmptyStateView(/* not found */)));
}
if (state.status == PrintingSpoolDetailStatus.failure && state.detail == null) {
  return Scaffold(body: ErrorView(message: l10n.printingSpoolDetailError, retryLabel: l10n.retry, onRetry: controller.retry));
}
```

**AppBar with delete menu** (supply_item_detail_screen.dart lines 88-113):
```dart
appBar: AppBar(
  title: Text(spool.filament?.name ?? l10n.printingUnknownFilament,
    maxLines: 1, overflow: TextOverflow.ellipsis),
  actions: [
    PopupMenuButton<String>(
      itemBuilder: (_) => [
        PopupMenuItem(value: 'delete', child: ListTile(
          leading: Icon(Icons.delete_outline, color: colors.danger),
          title: Text(l10n.printingSpoolDeleteMenu, style: TextStyle(color: colors.danger)),
          dense: true,
        )),
      ],
      onSelected: (v) { if (v == 'delete') _showDeleteSheet(context, ref, l10n); },
    ),
  ],
),
```

**showModalBottomSheet helper** (supply_item_detail_screen.dart lines 270-287):
```dart
void _showWeightAdjustSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
    ),
    builder: (_) => _WeightAdjustSheetWrapper(spoolId: spoolId),
  );
}
```

**Private ConsumerWidget wrapper for modal** (supply_item_detail_screen.dart lines 354-394):
```dart
// Use this pattern for ALL modal sheet wrappers — re-attaches ProviderScope
class _WeightAdjustSheetWrapper extends ConsumerWidget {
  const _WeightAdjustSheetWrapper({required this.spoolId});
  final String spoolId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(printingSpoolDetailControllerProvider(spoolId).notifier);
    return PrintingWeightAdjustSheet(
      spoolId: spoolId,
      onSubmit: (newWeight, notes) async {
        await controller.adjustWeight(newWeight, notes);
        if (!context.mounted) return;
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.printingWeightAdjustSuccess)));
      },
    );
  }
}
```

---

### `printing_materials_screen.dart` (screen, CRUD)

**Analog:** `lib/features/supplies/ui/supplies_list_screen.dart` (role-match — list + dialog)

**Pattern:** ConsumerWidget, ref.watch controller, ListView.builder of `PrintingFilamentCard`, FloatingActionButton to show `PrintingFilamentFormDialog`.

```dart
class PrintingMaterialsScreen extends ConsumerWidget {
  const PrintingMaterialsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingFilamentsControllerProvider);

    // State guards (same cascade as supply_item_detail_screen.dart)
    if (state.status == PrintingFilamentsStatus.loading && state.filaments.isEmpty) {
      return Scaffold(body: LoadingView(message: l10n.printingMaterialsLoading));
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.printingMaterialsTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.printingAddFilamentTooltip,
        onPressed: () => _showFilamentDialog(context, ref, null),
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: ref.read(printingFilamentsControllerProvider.notifier).refresh,
        child: state.filaments.isEmpty
            ? EmptyStateView(/* ... */)
            : ListView.builder(
                itemCount: state.filaments.length,
                itemBuilder: (ctx, i) => PrintingFilamentCard(
                  filament: state.filaments[i],
                  onTap: () => _showFilamentDialog(context, ref, state.filaments[i]),
                ),
              ),
      ),
    );
  }

  void _showFilamentDialog(BuildContext context, WidgetRef ref, PrintingFilament? existing) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingFilamentFormDialog(existing: existing),
    );
  }
}
```

---

### `printing_stats_grid.dart` (widget, request-response)

**Analog:** `lib/features/food/ui/widgets/food_stats_grid.dart`

**Full pattern** (lines 1-73):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/ui/widgets/stat_card.dart';
import '../../../settings/data/appearance_notifier.dart';
import '../../models/printing_models.dart';

class PrintingStatsGrid extends ConsumerWidget {
  const PrintingStatsGrid({super.key, required this.statsAsync});
  final AsyncValue<PrintingStats> statsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsAsync.valueOrNull;
    final isLoading = statsAsync.isLoading;

    return Column(
      children: [
        Row(children: [
          Expanded(child: StatCard(
            icon: Icons.print_outlined,
            label: l10n.printingStatsTotalSpools,
            value: isLoading ? null : '${stats?.totalSpools ?? 0}',
          )),
          SizedBox(width: density.gap),
          Expanded(child: StatCard(
            icon: Icons.circle_outlined,
            label: l10n.printingStatsActiveSpools,
            value: isLoading ? null : '${stats?.activeSpools ?? 0}',
          )),
        ]),
        SizedBox(height: density.gap),
        Row(children: [
          Expanded(child: StatCard(
            icon: Icons.attach_money_outlined,
            label: l10n.printingStatsTotalSpend,
            value: isLoading ? null : NumberFormat.compactSimpleCurrency().format(stats?.totalSpend ?? 0),
          )),
          SizedBox(width: density.gap),
          Expanded(child: StatCard(
            icon: Icons.scale_outlined,
            label: l10n.printingStatsTotalWeight,
            value: isLoading ? null : '${stats?.totalWeightG?.toStringAsFixed(0) ?? 0}g',
          )),
        ]),
        SizedBox(height: density.gap),
        Row(children: [
          Expanded(child: StatCard(
            icon: Icons.check_circle_outline,
            label: l10n.printingStatsSuccessRate,
            value: isLoading ? null : '${stats?.successRate?.toStringAsFixed(0) ?? 0}%',
          )),
          SizedBox(width: density.gap),
          const Expanded(child: SizedBox.shrink()), // 5 cards: last row has 1 + spacer
        ]),
      ],
    );
  }
}
```

**Key:** `StatCard(value: null)` renders loading skeleton automatically — no extra logic needed.

---

### `printing_consumption_chart.dart` (widget, request-response)

**Analog:** `lib/features/analytics/ui/widgets/analytics_bar_card.dart`

**Full fl_chart BarChart pattern** (lines 1-117):
```dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class PrintingConsumptionChart extends StatelessWidget {
  const PrintingConsumptionChart({super.key, required this.data});
  final List<PrintingMonthlyConsumption> data; // {month: String, weightG: double}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (data.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(HoomiSpacing.md, 0, HoomiSpacing.md, HoomiSpacing.md),
      child: SizedBox(
        height: 160,
        child: BarChart(
          BarChartData(
            barGroups: data.asMap().entries.map((e) => BarChartGroupData(
              x: e.key,
              barRods: [BarChartRodData(
                toY: e.value.weightG,
                color: theme.colorScheme.secondary,
                width: 16,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              )],
            )).toList(),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= data.length) return const SizedBox.shrink();
                  String label = data[index].month;
                  try { label = DateFormat('MMM').format(DateFormat('yyyy-MM').parse(data[index].month)); }
                  catch (e) { printLog('[PrintingConsumptionChart] date parse: $e'); }
                  return SideTitleWidget(meta: meta, child: Text(label, style: theme.textTheme.bodySmall));
                },
              )),
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(
              show: true, drawHorizontalLine: true, drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(color: theme.colorScheme.outlineVariant, strokeWidth: 1),
            ),
            borderData: FlBorderData(show: false),
            barTouchData: BarTouchData(enabled: false),
          ),
        ),
      ),
    );
  }
}
```

---

### `printing_spend_chart.dart` (widget, request-response)

**Analog:** `lib/features/analytics/ui/widgets/analytics_line_card.dart`

**fl_chart LineChart pattern** (lines 1-123):
```dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';

class PrintingSpendChart extends StatelessWidget {
  const PrintingSpendChart({super.key, required this.data});
  final List<PrintingSpendByPeriod> data; // {period: String yyyy-MM, total: double}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    if (data.isEmpty) return const SizedBox.shrink();

    final spots = data.asMap().entries.map((e) =>
      FlSpot(e.key.toDouble(), e.value.total)).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(HoomiSpacing.md, 0, HoomiSpacing.md, HoomiSpacing.md),
      child: SizedBox(
        height: 180,
        child: LineChart(LineChartData(
          lineBarsData: [LineChartBarData(
            spots: spots,
            isCurved: true,
            color: theme.colorScheme.primary,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.3),
                  theme.colorScheme.primary.withValues(alpha: 0.0),
                ],
              ),
            ),
          )],
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(sideTitles: SideTitles(
              showTitles: true, reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= data.length) return const SizedBox.shrink();
                String label = data[index].period;
                try { label = DateFormat('MMM').format(DateFormat('yyyy-MM').parse(data[index].period)); }
                catch (_) {}
                return SideTitleWidget(meta: meta, child: Text(label, style: theme.textTheme.bodySmall));
              },
            )),
            leftTitles: AxisTitles(sideTitles: SideTitles(
              showTitles: true, reservedSize: 48,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(NumberFormat.compact(locale: locale).format(value), style: theme.textTheme.bodySmall),
              ),
            )),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(
            show: true, drawHorizontalLine: true, drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(color: theme.colorScheme.outlineVariant, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
        )),
      ),
    );
  }
}
```

---

### `printing_material_donut.dart` (widget, request-response)

**Analog:** `lib/features/analytics/ui/widgets/analytics_donut_card.dart`

**PieChart with legend** (lines 1-137):
```dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class PrintingMaterialDonut extends StatelessWidget {
  const PrintingMaterialDonut({super.key, required this.data});
  final List<({String name, double weightG})> data;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink(); // PITFALL-03: guard empty list
    final theme = Theme.of(context);
    final hoomiColors = theme.extension<HoomiColors>()!;

    return Column(children: [
      SizedBox(
        height: 200,
        child: Stack(alignment: Alignment.center, children: [
          PieChart(PieChartData(
            sections: List.generate(data.length, (i) => PieChartSectionData(
              value: data[i].weightG,
              color: _segmentColor(i, hoomiColors),
              radius: 60,
              title: '',
            )),
            centerSpaceRadius: 60,
            centerSpaceColor: Colors.transparent,
            sectionsSpace: 2,
            startDegreeOffset: -90,
            pieTouchData: PieTouchData(enabled: false),
          )),
          // center label
          Column(mainAxisSize: MainAxisSize.min, children: [
            Text(NumberFormat.compact().format(data.fold<double>(0, (s, e) => s + e.weightG)),
              style: theme.textTheme.titleLarge),
            Text('g total', style: theme.textTheme.bodySmall),
          ]),
        ]),
      ),
      // Legend
      Padding(
        padding: const EdgeInsets.fromLTRB(HoomiSpacing.md, 0, HoomiSpacing.md, HoomiSpacing.md),
        child: Column(children: List.generate(data.length, (i) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [
            Container(width: 10, height: 10,
              decoration: BoxDecoration(shape: BoxShape.circle, color: _segmentColor(i, hoomiColors))),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(data[i].name, style: theme.textTheme.bodySmall, overflow: TextOverflow.ellipsis)),
            Text('${data[i].weightG.toStringAsFixed(0)}g', style: theme.textTheme.labelMedium),
          ]),
        ))),
      ),
    ]);
  }

  Color _segmentColor(int index, HoomiColors c) {
    final palette = [c.primary, c.secondary, c.info, c.success, c.warning, c.danger];
    return palette[index % palette.length];
  }
}
```

---

### `printing_spool_card.dart` (widget, request-response)

**Analog:** `lib/features/supplies/ui/widgets/supply_item_card.dart`

**Semantics + HoomiCard + row layout** (lines 1-97):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';

class PrintingSpoolCard extends ConsumerWidget {
  const PrintingSpoolCard({super.key, required this.spool, required this.onTap});
  final PrintingSpoolOut spool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Color swatch from hex string (PITFALL-06)
    Color swatchColor = colors.info;
    if (spool.colorHex != null) {
      try { swatchColor = Color(int.parse(spool.colorHex!.replaceAll('#', '0xFF'))); }
      catch (_) {}
    }

    return Semantics(
      label: '${spool.filament?.name ?? "Unknown"}, ${spool.remainingWeightG.toStringAsFixed(0)}g remaining',
      child: HoomiCard(
        onTap: onTap,
        child: Row(children: [
          // Color swatch circle
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: swatchColor),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(spool.filament?.name ?? 'Unknown',
                style: Theme.of(context).textTheme.titleLarge,
                maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: HoomiSpacing.xs),
              PrintingWeightGauge(remaining: spool.remainingWeightG, initial: spool.initialWeightG),
            ],
          )),
        ]),
      ),
    );
  }
}
```

---

### `printing_low_stock_row.dart` (widget, request-response)

**Analog:** `lib/features/supplies/ui/widgets/supply_item_card.dart` (low-stock chip pattern, lines 120-139)

**Warning row pattern:**
```dart
class PrintingLowStockRow extends StatelessWidget {
  const PrintingLowStockRow({super.key, required this.spool});
  final PrintingSpoolOut spool;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(children: [
        Icon(Icons.warning_amber_outlined, color: colors.warning, size: 18),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(child: Text(
          spool.filament?.name ?? l10n.printingUnknownFilament,
          style: TextStyle(fontWeight: FontWeight.w600, color: colors.warning),
        )),
        Text(
          '${spool.remainingWeightG.toStringAsFixed(0)}g ${l10n.printingLowStockSuffix}',
          style: TextStyle(fontSize: 13, color: colors.warning),
        ),
      ]),
    );
  }
}
```

---

### `printing_weight_gauge.dart` (widget, transform)

**No codebase analog** — use RESEARCH.md complete spec directly.

**Complete implementation from 63-RESEARCH.md:**
```dart
import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class PrintingWeightGauge extends StatelessWidget {
  const PrintingWeightGauge({super.key, required this.remaining, required this.initial});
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
    // PITFALL-02: divide-by-zero guard
    final ratio = initial > 0 ? (remaining / initial).clamp(0.0, 1.0) : 0.0;
    final gaugeColor = _gaugeColor(colors);
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.printingWeightGaugeSemantics(remaining.toStringAsFixed(0), initial.toStringAsFixed(0)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(l10n.printingWeightRemaining,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
          const Spacer(),
          Text('${remaining.toStringAsFixed(0)}g / ${initial.toStringAsFixed(0)}g',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600, color: gaugeColor)),
        ]),
        const SizedBox(height: HoomiSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: colors.surfaceAlt,
            valueColor: AlwaysStoppedAnimation(gaugeColor),
          ),
        ),
      ]),
    );
  }
}
```

---

### `printing_filament_picker_sheet.dart` (widget, request-response)

**Analog:** `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart`

**ConsumerStatefulWidget bottom sheet structure** (lines 23-179):
```dart
class PrintingFilamentPickerSheet extends ConsumerStatefulWidget {
  const PrintingFilamentPickerSheet({super.key, this.selectedFilamentId, required this.onSelected});
  final String? selectedFilamentId;
  final ValueChanged<String> onSelected;

  @override
  ConsumerState<PrintingFilamentPickerSheet> createState() => _PrintingFilamentPickerSheetState();
}

class _PrintingFilamentPickerSheetState extends ConsumerState<PrintingFilamentPickerSheet> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(printingFilamentsControllerProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg, right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Drag handle (shopping_item_link_sheet.dart lines 106-115)
          Center(child: Container(
            width: 32, height: 4,
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
          )),
          const SizedBox(height: HoomiSpacing.md),
          Text(l10n.printingFilamentPickerTitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: HoomiSpacing.sm),
          SizedBox(
            height: 280,
            child: ListView.builder(
              itemCount: state.filaments.length,
              itemBuilder: (ctx, i) {
                final f = state.filaments[i];
                return ListTile(
                  dense: true,
                  leading: Container(width: 20, height: 20,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: _parseColor(f.colorHex, colors))),
                  title: Text(f.name),
                  subtitle: Text(f.type),
                  selected: f.id == widget.selectedFilamentId,
                  onTap: () {
                    widget.onSelected(f.id);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
```

---

### `printing_weight_adjust_sheet.dart` (widget, CRUD)

**Analog:** `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` (sheet structure)

**Pattern:** ConsumerStatefulWidget, drag handle, TextFormField for weight, notes, submit button.

```dart
class PrintingWeightAdjustSheet extends ConsumerStatefulWidget {
  const PrintingWeightAdjustSheet({super.key, required this.spoolId, required this.currentWeight});
  final String spoolId;
  final double currentWeight;
  // Called by parent _WeightAdjustSheetWrapper
}

class _PrintingWeightAdjustSheetState extends ConsumerState<PrintingWeightAdjustSheet> {
  final _weightCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  @override
  void dispose() { _weightCtrl.dispose(); _notesCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg, right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // drag handle (same as FilamentPickerSheet)
          Center(child: Container(width: 32, height: 4,
            decoration: BoxDecoration(color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull)))),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(controller: _weightCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.printingWeightAdjustNewWeightLabel)),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(controller: _notesCtrl, maxLines: 2,
            decoration: InputDecoration(labelText: l10n.printingWeightAdjustNotesLabel)),
          const SizedBox(height: HoomiSpacing.lg),
          SizedBox(width: double.infinity, child: FilledButton(
            onPressed: _doSubmit,
            child: Text(l10n.printingWeightAdjustCta),
          )),
        ]),
      ),
    );
  }
}
```

---

### `printing_job_form_sheet.dart` (widget, CRUD)

**Analog:** `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` (sheet structure) + `supply_item_create_screen.dart` (Form validation)

**Pattern:** Same sheet shell as weight_adjust, but with Form + GlobalKey, fields for name/weight/duration/notes/status, submit via `printingSpoolDetailControllerProvider(spoolId).notifier.createJob(...)`.

```dart
class PrintingJobFormSheet extends ConsumerStatefulWidget {
  const PrintingJobFormSheet({super.key, required this.spoolId, this.existingJob});
  final String spoolId;
  final PrintingJob? existingJob; // null = create, non-null = edit
}
// Internal: Form + GlobalKey<FormState>, same _doSubmit / error-snackbar pattern
// as supply_item_create_screen.dart lines 262-307
```

---

### `printing_job_tile.dart` (widget, request-response)

**Analog:** `lib/features/supplies/ui/widgets/supply_item_card.dart` (list tile variant)

**Pattern:** StatelessWidget, `ListTile` with leading icon, title=job name, subtitle=weight+duration, trailing=status badge chip.

```dart
class PrintingJobTile extends StatelessWidget {
  const PrintingJobTile({super.key, required this.job, required this.onEdit, required this.onDelete});
  final PrintingJob job;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Semantics(
      label: '${job.name}, ${job.weightG}g, ${job.status}',
      child: ListTile(
        leading: Icon(Icons.print_outlined, color: colors.inkSoft),
        title: Text(job.name),
        subtitle: Text('${job.weightG}g · ${job.durationMinutes}min'),
        trailing: _statusBadge(job.status, colors, context),
        onTap: onEdit,
        onLongPress: onDelete,
      ),
    );
  }

  Widget _statusBadge(String status, HoomiColors colors, BuildContext context) {
    // Same badge container pattern as supply_item_card.dart _categoryBadge (lines 99-117)
    final color = switch (status) {
      'completed' => colors.success,
      'failed' => colors.danger,
      _ => colors.inkMuted,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(status, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
    );
  }
}
```

---

### `printing_filament_form_dialog.dart` (widget, CRUD)

**Analog:** `lib/features/supplies/ui/supply_item_create_screen.dart` (Form + GlobalKey + ConsumerStatefulWidget fields)

**Pattern:** `showDialog` (not full screen), `AlertDialog` shell, `Form` + `GlobalKey<FormState>` inside, toggle `isResin` bool switches between filament and resin field sets. No existing color picker — use hex `TextFormField` (RESEARCH.md Don't Hand-Roll).

```dart
class PrintingFilamentFormDialog extends ConsumerStatefulWidget {
  const PrintingFilamentFormDialog({super.key, this.existing});
  final PrintingFilament? existing; // null = create

  @override
  ConsumerState<PrintingFilamentFormDialog> createState() => _PrintingFilamentFormDialogState();
}

class _PrintingFilamentFormDialogState extends ConsumerState<PrintingFilamentFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _colorHexCtrl;
  bool _isResin = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _manufacturerCtrl = TextEditingController(text: widget.existing?.manufacturer ?? '');
    _colorHexCtrl = TextEditingController(text: widget.existing?.colorHex ?? '');
    _isResin = widget.existing?.type == 'resin';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? l10n.printingFilamentCreateTitle : l10n.printingFilamentEditTitle),
      content: Form(
        key: _formKey,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // type toggle (filament / resin)
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(l10n.printingTypeFilament)),
              ButtonSegment(value: true, label: Text(l10n.printingTypeResin)),
            ],
            selected: {_isResin},
            onSelectionChanged: (s) => setState(() => _isResin = s.first),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(controller: _nameCtrl,
            decoration: InputDecoration(labelText: l10n.printingFilamentNameLabel),
            validator: (v) => (v == null || v.trim().isEmpty) ? l10n.printingFilamentNameRequired : null),
          const SizedBox(height: HoomiSpacing.md),
          // Conditional fields based on _isResin
          if (!_isResin) /* filament-specific fields */ ...[],
          if (_isResin) /* resin-specific fields */ ...[],
          // Hex color field (RESEARCH.md: no color picker exists)
          TextFormField(controller: _colorHexCtrl,
            decoration: InputDecoration(labelText: l10n.printingColorHexLabel, hintText: '#FF0000'),
            validator: (v) {
              if (v == null || v.isEmpty) return null;
              try { Color(int.parse(v.replaceAll('#', '0xFF'))); return null; }
              catch (_) { return l10n.printingColorHexInvalid; }
            }),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
        FilledButton(onPressed: _doSubmit, child: Text(l10n.save)),
      ],
    );
  }
}
```

---

### `printing_filament_card.dart` (widget, request-response)

**Analog:** `lib/features/supplies/ui/widgets/supply_item_card.dart`

**Pattern:** `Semantics` > `HoomiCard` > `Row` with circle color swatch + name/type/manufacturer columns.

```dart
class PrintingFilamentCard extends ConsumerWidget {
  const PrintingFilamentCard({super.key, required this.filament, required this.onTap});
  final PrintingFilament filament;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    Color swatchColor = colors.info;
    if (filament.colorHex != null) {
      try { swatchColor = Color(int.parse(filament.colorHex!.replaceAll('#', '0xFF'))); } catch (_) {}
    }

    return Semantics(
      label: '${filament.name}, ${filament.type}',
      child: HoomiCard(
        onTap: onTap,
        child: Row(children: [
          Container(width: 40, height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: swatchColor)),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(filament.name, style: Theme.of(context).textTheme.titleLarge,
              maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: HoomiSpacing.xs),
            Row(children: [
              // type badge — same pattern as supply_item_card.dart _categoryBadge (lines 99-117)
              _typeBadge(filament.type, colors),
              if (filament.manufacturer?.isNotEmpty ?? false) ...[
                const SizedBox(width: HoomiSpacing.sm),
                Text(filament.manufacturer!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkMuted)),
              ],
            ]),
          ])),
          const Icon(Icons.chevron_right, size: 18),
        ]),
      ),
    );
  }
}
```

---

### `printing_spools_widget.dart` (widget, request-response)

**Analog:** `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart`

**Full pattern** (lines 1-61):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_spools_controller.dart';
import 'printing_weight_gauge.dart';

class PrintingSpoolsWidget extends ConsumerWidget {
  const PrintingSpoolsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(printingSpoolsControllerProvider);

    // RESEARCH.md open question 2: filter active spools
    final activeSpools = state.allSpools
        .where((s) => s.archived == false)
        .take(4)
        .toList();

    if (activeSpools.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: const Center(child: Text('No active spools')),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final spool in activeSpools)
        Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(spool.filament?.name ?? 'Unknown',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: HoomiSpacing.xs),
            PrintingWeightGauge(remaining: spool.remainingWeightG, initial: spool.initialWeightG),
          ]),
        ),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => context.push(AppRoutes.threeDPrinting),
          child: Text(AppLocalizations.of(context)!.printingSeeAll),
        ),
      ),
    ]);
  }
}
```

---

### `dashboard_screen.dart` *(edit — D-06)*

**Analog:** self — insert after existing `ActiveShoppingListWidget` block (lines 158-163)

**3 insertions required:**

1. **Import** (at top of file, after existing widget imports):
```dart
import '../../printing/ui/widgets/printing_spools_widget.dart';
```

2. **SectionHeader** (after `ActiveShoppingListWidget` SubscriptionGuard block, ~line 163):
```dart
const SizedBox(height: HoomiSpacing.lg),
const SectionHeader(label: '3D Printing'),
const SizedBox(height: HoomiSpacing.sm),
```

3. **SubscriptionGuard widget** (immediately after SectionHeader):
```dart
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Printing',
  child: PrintingSpoolsWidget(),
),
```

**Exact insertion location in dashboard_screen.dart:**
- After line 163: `const SizedBox(height: HoomiSpacing.md),` (after ActiveShoppingListWidget guard)
- Before line 164: `const SizedBox(height: HoomiSpacing.lg),` (MaintenanceAlertsSection spacer)

---

## Shared Patterns

### HoomiColors access
**Source:** `lib/features/food/ui/food_dashboard_screen.dart` line 32
**Apply to:** All files that use colors
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

### L10n access
**Source:** `lib/features/food/ui/food_dashboard_screen.dart` line 27
**Apply to:** All files with user-visible text
```dart
final l10n = AppLocalizations.of(context)!;
```

### Density-aware gaps
**Source:** `lib/features/food/ui/food_dashboard_screen.dart` line 31
**Apply to:** All screens and list widgets
```dart
final density = ref.watch(appearanceNotifierProvider).density;
// Use: SizedBox(height: density.gap) between sections
// Use: EdgeInsets.all(density.cardPad) for card padding
```

### Breakpoint-responsive horizontal padding
**Source:** `lib/features/food/ui/food_dashboard_screen.dart` lines 98-104
**Apply to:** PrintingDashboardScreen
```dart
final horizontalPadding = switch (breakpoint) {
  LayoutBreakpoint.compact => HoomiSpacing.md,
  LayoutBreakpoint.medium => HoomiSpacing.lg,
  LayoutBreakpoint.expanded => HoomiSpacing.xl,
};
```

### Modal bottom sheet shape
**Source:** `lib/features/supplies/ui/supply_item_create_screen.dart` lines 248-259
**Apply to:** All modal sheets (filament picker, weight adjust, job form, delete confirm)
```dart
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => /* sheet widget */,
);
```

### Drag handle in sheets
**Source:** `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` lines 106-115
**Apply to:** All modal sheets
```dart
Center(child: Container(
  width: 32, height: 4,
  decoration: BoxDecoration(
    color: colors.surfaceAlt,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
  ),
)),
```

### viewInsetsOf keyboard avoidance
**Source:** `lib/features/shopping/ui/widgets/shopping_item_link_sheet.dart` line 100
**Apply to:** Weight adjust sheet, job form sheet (any sheet with TextFormField)
```dart
bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
```

### SubscriptionGuard usage
**Source:** `lib/features/dashboard/ui/dashboard_screen.dart` lines 152-156
**Apply to:** `printing_spools_widget.dart` insertion in dashboard
```dart
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Printing',
  child: PrintingSpoolsWidget(),
),
```

### Hex color parse
**Source:** RESEARCH.md Pitfall 6
**Apply to:** `printing_spool_card.dart`, `printing_filament_card.dart`, `printing_filament_picker_sheet.dart`
```dart
Color swatchColor = colors.info; // fallback
if (hexStr != null) {
  try { swatchColor = Color(int.parse(hexStr.replaceAll('#', '0xFF'))); } catch (_) {}
}
```

### AppRoutes constants (Pitfall 1)
**Source:** `lib/core/routing/app_router.dart` [VERIFIED: codebase]
**Apply to:** All navigation calls
```
AppRoutes.threeDPrinting       → '/3d-printing'
AppRoutes.threeDPrintingCreate → '/3d-printing/create'
AppRoutes.threeDPrintingMaterials → '/3d-printing/materials'
AppRoutes.threeDPrintingDetail(id) → '/3d-printing/$id'
```

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `printing_weight_gauge.dart` | widget | transform | No gauge/progress indicator widget exists; use RESEARCH.md complete implementation |

---

## Metadata

**Analog search scope:** `lib/features/food/`, `lib/features/supplies/`, `lib/features/analytics/`, `lib/features/shopping/`, `lib/features/dashboard/`
**Files scanned:** 14 analog files read
**Pattern extraction date:** 2026-05-22
