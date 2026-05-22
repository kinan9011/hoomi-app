# Phase 65: Subscription Tracker UI Screens — Pattern Map

**Mapped:** 2026-05-22
**Files analyzed:** 13 new files (5 screens + 7 widgets + 1 dashboard integration)
**Analogs found:** 13 / 13

---

## File Classification

| New File | Role | Data Flow | Closest Analog | Match Quality |
|----------|------|-----------|----------------|---------------|
| `subscription_tracker_dashboard_screen.dart` | screen/ConsumerWidget | request-response (FutureProvider) | `lib/features/printing/ui/printing_dashboard_screen.dart` | exact |
| `subscription_tracker_list_screen.dart` | screen/ConsumerStatefulWidget | CRUD + search/filter | `lib/features/supplies/ui/supplies_list_screen.dart` | exact |
| `subscription_tracker_create_screen.dart` | screen/ConsumerStatefulWidget | CRUD (create+edit reuse) | `lib/features/food/ui/food_item_create_screen.dart` | exact |
| `subscription_tracker_detail_screen.dart` | screen/ConsumerWidget | CRUD + lifecycle actions | `lib/features/supplies/ui/supply_item_detail_screen.dart` | exact |
| `subscription_tracker_expenses_screen.dart` | screen/ConsumerWidget | request-response (FutureProvider) | `lib/features/printing/ui/printing_dashboard_screen.dart` | role-match |
| `widgets/subscription_tracker_stats_grid.dart` | widget/ConsumerWidget | transform (AsyncValue→UI) | `lib/features/printing/ui/widgets/printing_stats_grid.dart` | exact |
| `widgets/subscription_card.dart` | widget/StatelessWidget | display | `lib/features/supplies/ui/widgets/supply_item_card.dart` | role-match |
| `widgets/category_badge.dart` | widget/StatelessWidget | display | `lib/features/supplies/ui/supply_item_detail_screen.dart` (inline badge) | role-match |
| `widgets/billing_cycle_badge.dart` | widget/StatelessWidget | display | same as category_badge | role-match |
| `widgets/spend_breakdown_chart.dart` | widget/StatelessWidget | transform (data→progress bars) | `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` (structural, not fl_chart) | partial |
| `widgets/monthly_expense_chart.dart` | widget/StatelessWidget | transform (data→BarChart) | `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` | exact |
| `widgets/subscription_tracker_widget.dart` | widget/ConsumerWidget (dashboard) | request-response | `lib/features/printing/ui/widgets/printing_spools_widget.dart` | exact |
| `widgets/pause_subscription_sheet.dart` | widget/ConsumerStatefulWidget (bottom sheet) | event-driven | `lib/features/food/ui/widgets/food_filter_sheet.dart` (sheet structure) | role-match |

---

## Pattern Assignments

---

### `subscription_tracker_dashboard_screen.dart` (screen, FutureProvider composition)

**Analog:** `lib/features/printing/ui/printing_dashboard_screen.dart`

**Imports pattern** (lines 1–24):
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
// ADD: subscription_tracker data imports
import '../data/subscription_tracker_stats_provider.dart';
import 'widgets/subscription_tracker_stats_grid.dart';
import 'widgets/spend_breakdown_chart.dart';
// etc.
```

**State guard cascade pattern** (lines 43–83):
```dart
// Guard 1: loading with no data
if (spoolsState.status == PrintingSpoolsStatus.loading &&
    spoolsState.allSpools.isEmpty) {
  return Scaffold(
    body: LoadingView(
      message: l10n.printingLoadingSpools,
      semanticsLabel: l10n.printingLoadingSpools,
    ),
  );
}
// Guard 2: failure with no data
if (spoolsState.status == PrintingSpoolsStatus.failure &&
    spoolsState.allSpools.isEmpty) {
  return Scaffold(
    body: ErrorView(
      message: l10n.printingErrorState,
      retryLabel: l10n.retry,
      onRetry: controller.load,
    ),
  );
}
// Guard 3: empty state
if (spoolsState.status == PrintingSpoolsStatus.empty) {
  return Scaffold(
    appBar: AppBar(title: Text(l10n.printingDashboardTitle)),
    body: EmptyStateView(
      icon: Icons.print_outlined,
      title: l10n.printingEmptyHeading,
      subtitle: l10n.printingEmptyBody,
      action: FilledButton(
        onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
        child: Text(l10n.printingEmptyCta),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      tooltip: l10n.printingFabTooltip,
      onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
      child: const Icon(Icons.add),
    ),
  );
}
```

**DEVIATION for subscription dashboard:** The subscription dashboard uses two FutureProviders (`subscriptionTrackerStatsProvider` + `subscriptionTrackerUpcomingProvider`), not a StateNotifier. Use `AsyncValue.when()` instead of the status-enum cascade:
```dart
final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);

// In build body:
return statsAsync.when(
  loading: () => const LoadingView(message: '...'),
  error: (e, _) => ErrorView(message: '...', onRetry: () => ref.invalidate(subscriptionTrackerStatsProvider)),
  data: (stats) => RefreshIndicator(
    onRefresh: () async {
      ref.invalidate(subscriptionTrackerStatsProvider);
      ref.invalidate(subscriptionTrackerUpcomingProvider);
    },
    child: SingleChildScrollView(/* ... */),
  ),
);
```

**SliverAppBar + CustomScrollView layout** (lines 115–232):
```dart
return Scaffold(
  floatingActionButton: FloatingActionButton(
    tooltip: l10n.printingFabTooltip,
    onPressed: () => context.push(AppRoutes.threeDPrintingCreate),
    child: const Icon(Icons.add),
  ),
  body: SafeArea(
    child: RefreshIndicator(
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
                title: Text(l10n.printingDashboardTitle, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)),
                actions: [
                  IconButton(icon: const Icon(Icons.category_outlined), tooltip: ..., onPressed: ...),
                ],
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(horizontalPadding, HoomiSpacing.lg, horizontalPadding, HoomiSpacing.xl),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    PrintingStatsGrid(statsAsync: analyticsStatsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.printingConsumptionSection),
                    // ... more sections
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

**NOTE:** The UI-SPEC calls for `SingleChildScrollView` (not SliverAppBar). Use the printing dashboard structure as layout reference but follow UI-SPEC layout exactly (regular `AppBar` + `SingleChildScrollView` with `padding: EdgeInsets.all(HoomiSpacing.md)`).

---

### `subscription_tracker_list_screen.dart` (screen, CRUD + search/filter)

**Analog:** `lib/features/supplies/ui/supplies_list_screen.dart`

**Imports pattern** (lines 1–18):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_list_controller.dart';
import 'widgets/subscription_card.dart';
```

**ConsumerStatefulWidget + search controller pattern** (lines 19–39):
```dart
class SuppliesListScreen extends ConsumerStatefulWidget {
  const SuppliesListScreen({super.key});

  @override
  ConsumerState<SuppliesListScreen> createState() => _SuppliesListScreenState();
}

class _SuppliesListScreenState extends ConsumerState<SuppliesListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
```

**State guard (loading + failure before items exist)** (lines 49–69):
```dart
// Guard 1: initial loading
if (state.status == SuppliesStatus.loading && state.items.isEmpty) {
  return Scaffold(
    body: LoadingView(message: l10n.pantrySuppliesLoading, semanticsLabel: l10n.pantrySuppliesLoading),
    floatingActionButton: _fab(context, l10n),
  );
}
// Guard 2: total failure
if (state.status == SuppliesStatus.failure && state.items.isEmpty) {
  return Scaffold(
    body: ErrorView(message: l10n.pantrySuppliesError, retryLabel: l10n.retry, onRetry: controller.retry),
    floatingActionButton: _fab(context, l10n),
  );
}
```

**Search field pattern** (lines 137–168):
```dart
TextField(
  controller: _searchController,
  decoration: InputDecoration(
    hintText: l10n.pantrySuppliesSearchHint,
    prefixIcon: const Icon(Icons.search_outlined),
    suffixIcon: _searchController.text.isNotEmpty
        ? IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () { _searchController.clear(); setState(() {}); },
          )
        : null,
    filled: true,
    fillColor: colors.surfaceAlt,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      borderSide: BorderSide.none,
    ),
  ),
  onChanged: (_) => setState(() {}),
),
```

**ListView.separated with dividers pattern** (lines 220–250):
```dart
ListView.separated(
  physics: const AlwaysScrollableScrollPhysics(),
  itemCount: displayItems.length + 1,
  itemBuilder: (_, i) {
    if (i == displayItems.length) return const SizedBox(height: HoomiSpacing.xl2);
    return SupplyItemCard(
      item: displayItems[i],
      onTap: () => context.push(AppRoutes.pantrySuppliesDetail(displayItems[i].id)),
    );
  },
  separatorBuilder: (_, i) {
    if (i < displayItems.length - 1) {
      return Divider(height: 1, color: colors.hairlineSoft);
    }
    return const SizedBox.shrink();
  },
),
```

**Filter chip inline pattern** (from `food_filter_sheet.dart` lines 89–104):
```dart
// For inline horizontal filter chips on the list screen:
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
    child: Row(
      children: [
        FilterChip(label: Text('All'), selected: _activeFilter == null, onSelected: (_) => setState(() => _activeFilter = null)),
        const SizedBox(width: HoomiSpacing.sm),
        FilterChip(label: Text('Active'), selected: _activeFilter == 'active', onSelected: (_) => ...),
        // etc.
      ],
    ),
  ),
),
```

---

### `subscription_tracker_create_screen.dart` (screen, create+edit reuse)

**Analog:** `lib/features/food/ui/food_item_create_screen.dart`

**Create/edit reuse pattern — optional `itemId` constructor** (lines 17–27):
```dart
class FoodItemCreateScreen extends ConsumerStatefulWidget {
  const FoodItemCreateScreen({super.key, this.itemId});

  final String? itemId;

  bool get isEditMode => itemId != null;

  @override
  ConsumerState<FoodItemCreateScreen> createState() => _FoodItemCreateScreenState();
}
```

Apply as:
```dart
class SubscriptionTrackerCreateScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerCreateScreen({super.key, this.subscriptionId});

  final String? subscriptionId;
  bool get isEditMode => subscriptionId != null;
  // ...
}
```

**Edit mode pre-fill on initState** (lines 66–83):
```dart
if (widget.isEditMode) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final detail = ref.read(foodDetailControllerProvider(widget.itemId!)).detail;
    if (detail != null && mounted) {
      setState(() {
        _nameCtrl.text = detail.name;
        _descCtrl.text = detail.description;
        // ... other fields
      });
    }
  });
}
```

**Form scaffold structure** (lines 115–212):
```dart
return Scaffold(
  appBar: AppBar(
    title: Text(widget.isEditMode ? 'Edit Item' : l10n.foodCreateTitle),
    leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
    // NOTE: subscription create uses AppBar TextButton CTA, not bottomNavigationBar FilledButton
  ),
  body: Form(
    key: _formKey,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(controller: _nameCtrl, decoration: InputDecoration(labelText: l10n.foodNameLabel),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null),
          const SizedBox(height: HoomiSpacing.md),
          DropdownButtonFormField<PantryUnit>(/* ... */),
          const SizedBox(height: HoomiSpacing.xl2),
        ],
      ),
    ),
  ),
  // NOTE: subscription create uses AppBar TextButton, not bottomNavigationBar:
  // actions: [TextButton('Save Subscription', onPressed: _isSubmitting ? null : _doSubmit)]
);
```

**AppBar CTA loading indicator pattern** (based on supplies pattern lines 176–196):
```dart
// In AppBar actions, replace TextButton text with spinner while submitting:
actions: [
  _isSubmitting
      ? const Padding(
          padding: EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
        )
      : TextButton(
          onPressed: _doSubmit,
          child: Text(l10n.subTrackerSaveSubscription),
        ),
],
```

**DatePicker field pattern** (lines 228–237 from supply_item_create_screen.dart):
```dart
ListTile(
  title: Text(l10n.pantryBatchPurchaseDateLabel),
  subtitle: Text(_batchPurchaseDate == null
      ? l10n.pantryBatchPurchaseDateNotSet
      : DateFormat('MMM d, y').format(_batchPurchaseDate!)),
  trailing: const Icon(Icons.calendar_month_outlined),
  onTap: () async {
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (d != null) setState(() => _nextBillingDate = d);
  },
),
```

**Submit + snackbar + pop pattern** (lines 382–477 from food_item_create_screen.dart):
```dart
Future<void> _doSubmit() async {
  if (!_formKey.currentState!.validate()) return;
  final l10n = AppLocalizations.of(context)!;

  if (widget.isEditMode) {
    setState(() => _isSubmitting = true);
    try {
      await ref.read(subscriptionTrackerDetailControllerProvider(widget.subscriptionId!).notifier)
          .updateSubscription(/* request */);
      if (!mounted) return;
      context.pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.subTrackerUpdateSuccess)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.subTrackerSaveError)));
    }
    return;
  }

  // Create mode
  await ref.read(subscriptionTrackerListControllerProvider.notifier).createSubscription(/* request */);
  if (!mounted) return;
  context.pop();
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(l10n.subTrackerCreateSuccess)));
}
```

---

### `subscription_tracker_detail_screen.dart` (screen, CRUD + lifecycle)

**Analog:** `lib/features/supplies/ui/supply_item_detail_screen.dart`

**Imports pattern** (lines 1–18):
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
import '../data/subscription_tracker_detail_controller.dart';
```

**Constructor with required id** (line 19–21):
```dart
class SupplyItemDetailScreen extends ConsumerWidget {
  const SupplyItemDetailScreen({super.key, required this.itemId});
  final String itemId;
```

Apply as:
```dart
class SubscriptionTrackerDetailScreen extends ConsumerWidget {
  const SubscriptionTrackerDetailScreen({super.key, required this.subscriptionId});
  final String subscriptionId;
```

**ref.listen for delete + navigate back pattern** (lines 32–47):
```dart
ref.listen(
  suppliesDetailControllerProvider(itemId).select((s) => s.deleteStatus),
  (prev, next) {
    if (next == SuppliesMutationStatus.success) {
      controller.clearDeleteFeedback();
      if (context.mounted) {
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.pantrySuppliesDeleteSuccess)));
      }
    }
  },
);
```

**State guard cascade** (lines 49–83):
```dart
if (state.status == SuppliesDetailStatus.loading && state.detail == null) {
  return Scaffold(body: LoadingView(message: l10n.pantrySuppliesDetailLoading, semanticsLabel: ...));
}
if (state.status == SuppliesDetailStatus.failure && state.detail == null) {
  return Scaffold(body: ErrorView(message: l10n.pantrySuppliesDetailError, retryLabel: l10n.retry, onRetry: controller.retry));
}
final item = state.detail!;
```

**ConfirmDeleteSheet invocation** (lines 241–268):
```dart
void _showDeleteSheet(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
    ),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline,
      title: l10n.pantrySuppliesDeleteItemTitle,
      description: l10n.pantrySuppliesDeleteItemDescription,
      destructiveLabel: l10n.delete,
      keepLabel: l10n.pantrySuppliesDetailGoBack,
      onConfirm: () {
        ref.read(suppliesDetailControllerProvider(itemId).notifier).deleteItem();
      },
    ),
  );
}
```

**Status banner color pattern** (from `supply_item_detail_screen.dart` low stock chip, lines 217–237):
```dart
// Low stock chip = status banner prototype:
Container(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
  decoration: BoxDecoration(
    color: colors.warning.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
  ),
  child: Text(
    l10n.pantrySuppliesLowStockChip,
    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.warning),
  ),
),
```

Apply for status banner (full-width, no radius):
```dart
Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm, horizontal: HoomiSpacing.md),
  color: _bannerBgColor(status, colors),  // success/warning/danger .withValues(alpha: 0.15)
  child: Row(children: [
    Icon(_statusIcon(status), size: 16, color: _bannerFgColor(status, colors)),
    const SizedBox(width: HoomiSpacing.xs),
    Text(_statusLabel(status, l10n), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _bannerFgColor(status, colors))),
  ]),
),
```

---

### `subscription_tracker_expenses_screen.dart` (screen, FutureProvider)

**Analog:** `lib/features/printing/ui/printing_dashboard_screen.dart` (structure) + `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` (chart)

This screen is simpler than the dashboard — one FutureProvider (`subscriptionTrackerMonthlyHistoryProvider`), no FAB.

**Pattern:** Same `AsyncValue.when()` structure as dashboard, with `PopupMenuButton` for export actions (all disabled per D-04):
```dart
AppBar(
  title: Text(l10n.subTrackerExpensesTitle),
  actions: [
    PopupMenuButton<String>(
      icon: const Icon(Icons.file_download_outlined),
      tooltip: l10n.subTrackerExportTooltip,
      itemBuilder: (_) => [
        PopupMenuItem(
          enabled: false,
          child: Text(l10n.subTrackerExportCsv,
              style: TextStyle(color: colors.inkMuted)),
        ),
        PopupMenuItem(
          enabled: false,
          child: Text(l10n.subTrackerExportJson,
              style: TextStyle(color: colors.inkMuted)),
        ),
        PopupMenuItem(
          enabled: false,
          child: Text(l10n.subTrackerExportPdf,
              style: TextStyle(color: colors.inkMuted)),
        ),
      ],
    ),
  ],
),
```

---

### `widgets/subscription_tracker_stats_grid.dart` (widget, AsyncValue→UI)

**Analog:** `lib/features/printing/ui/widgets/printing_stats_grid.dart`

**Full pattern** (lines 1–99):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/ui/widgets/stat_card.dart';
import '../../../settings/data/appearance_notifier.dart';
import '../../models/subscription_tracker_models.dart';

class SubscriptionTrackerStatsGrid extends ConsumerWidget {
  const SubscriptionTrackerStatsGrid({super.key, required this.stats});
  final SubscriptionTrackerStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final density = ref.watch(appearanceNotifierProvider).density;
    // 2x2 grid using Row pairs + StatCard(value: null for skeleton):
    return Column(children: [
      Row(children: [
        Expanded(child: StatCard(icon: Icons.payments_outlined, label: l10n.subTrackerMonthlyTotal, value: formattedMonthly)),
        SizedBox(width: density.gap),
        Expanded(child: StatCard(icon: Icons.calendar_today_outlined, label: l10n.subTrackerAnnualTotal, value: formattedAnnual)),
      ]),
      SizedBox(height: density.gap),
      Row(children: [
        Expanded(child: StatCard(icon: Icons.check_circle_outline, label: l10n.subTrackerActive, value: '${stats.activeCount}')),
        SizedBox(width: density.gap),
        Expanded(child: StatCard(icon: Icons.cancel_outlined, label: l10n.subTrackerCancelled, value: '${stats.cancelledCount}')),
      ]),
    ]);
  }
}
```

**NOTE:** The UI-SPEC calls for `GridView.count(crossAxisCount: 2, childAspectRatio: 1.4)` wrapping `HoomiCard` directly — not the `StatCard` Row-pair pattern from printing. Both approaches work; use `StatCard` (already handles skeleton) inside a `GridView.count` or use the Row approach from printing. The printing Row approach is simpler and battle-tested.

**StatCard key API** (lines 8–16 of stat_card.dart):
```dart
StatCard({
  required this.icon,     // IconData
  required this.label,    // String
  required this.value,    // String? — null shows loading skeleton
  this.hint,              // optional subtitle text
  this.isLocked = false,
  this.onTap,
})
```

---

### `widgets/subscription_card.dart` (widget, display)

**Analog:** `lib/features/supplies/ui/widgets/supply_item_card.dart` (structure) + inline badge from supply_item_detail_screen.dart

**Category badge inline pattern** (supply_item_detail_screen.dart lines 176–195):
```dart
Container(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
  decoration: BoxDecoration(
    color: colors.surfaceAlt,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
  ),
  child: Text(
    item.category!.name,
    style: textTheme.labelSmall?.copyWith(color: colors.inkSoft),
  ),
),
```

**SubscriptionCard implements** `InkWell(onTap: navigate) > HoomiCard > Padding(density.cardPad) > Row`. Follow the UI-SPEC widget contract exactly; use `Semantics(label: ...)` wrapper per accessibility requirements.

---

### `widgets/category_badge.dart` (widget, display)

**Analog:** Inline badge in `supply_item_detail_screen.dart` (lines 176–195) + category color map per D-01

**Full pattern:**
```dart
import 'package:flutter/material.dart';
import '../../../core/theme/hoomi_spacing.dart';

class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});
  final String category;

  static Color _categoryColor(String category) {
    return switch (category.toLowerCase()) {
      'streaming'  => Colors.purple,
      'software'   => Colors.blue,
      'utilities'  => Colors.green,
      'insurance'  => Colors.orange,
      'fitness'    => Colors.red,
      _            => Colors.grey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(category);
    return Semantics(
      label: 'Category: $category',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          category,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color),
        ),
      ),
    );
  }
}
```

---

### `widgets/billing_cycle_badge.dart` (widget, display)

**Analog:** Same Container pattern as CategoryBadge but uses `colors.surfaceAlt` for background.

```dart
Container(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
  decoration: BoxDecoration(
    color: colors.surfaceAlt,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
  ),
  child: Text(
    _localizedCycleLabel(cycle, l10n),
    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.inkSoft),
  ),
)
```

---

### `widgets/monthly_expense_chart.dart` (widget, fl_chart BarChart)

**Analog:** `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` — **copy this exactly**

**Full pattern** (lines 1–138):

Imports:
```dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/subscription_tracker_models.dart';
```

Chart structure (lines 39–93):
```dart
Card(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl)),
  child: Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Last 12 months', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.ink)),
        const SizedBox(height: HoomiSpacing.md),
        Semantics(
          label: 'Monthly expense bar chart, 12 months',
          child: SizedBox(
            height: 200,
            child: BarChart(BarChartData(
              barGroups: _buildBarGroups(data, colors),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) => _bottomTitle(value, meta, data, colors),
                )),
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              barTouchData: BarTouchData(enabled: true),
            )),
          ),
        ),
      ],
    ),
  ),
)
```

`_buildBarGroups` (lines 95–113):
```dart
List<BarChartGroupData> _buildBarGroups(List<MonthlyExpense> data, HoomiColors colors) {
  return data.asMap().entries.map((entry) {
    return BarChartGroupData(
      x: entry.key,
      barRods: [BarChartRodData(toY: entry.value.amount.toDouble(), color: colors.accent, width: 16)],
    );
  }).toList();
}
```

---

### `widgets/spend_breakdown_chart.dart` (widget, LinearProgressIndicator rows)

**Analog:** `shopping_spending_chart.dart` (Card wrapper only) — **NOT fl_chart, use LinearProgressIndicator per UI-SPEC**

```dart
Card(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl)),
  child: Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: Column(
      children: [
        for (final spend in categoryBreakdown.sorted((a, b) => b.amount.compareTo(a.amount))) ...[
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            CategoryBadge(category: spend.category),
            Text(formattedAmount, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: HoomiSpacing.xs),
          Semantics(
            label: '${spend.category}: ${spend.amount}',
            child: LinearProgressIndicator(
              value: (spend.amount / maxAmount).clamp(0.0, 1.0),
              minHeight: HoomiSpacing.xs,          // 4dp
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation(CategoryBadge.categoryColor(spend.category)),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ],
    ),
  ),
)
```

---

### `widgets/subscription_tracker_widget.dart` (dashboard ConsumerWidget)

**Analog:** `lib/features/printing/ui/widgets/printing_spools_widget.dart`

**Imports pattern** (lines 1–12):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_stats_provider.dart';
import '../../models/subscription_tracker_models.dart';
```

**Empty state pattern** (lines 32–43):
```dart
if (activeSpools.isEmpty) {
  return Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: Center(
      child: Text(
        l10n.printingSpoolsWidgetEmpty,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
      ),
    ),
  );
}
```

**Header row with open-navigation button** (lines 48–66):
```dart
Row(
  children: [
    Icon(Icons.subscriptions_outlined, color: colors.accent, size: 20),
    const SizedBox(width: HoomiSpacing.xs),
    Text(l10n.subTrackerWidgetTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    const Spacer(),
    IconButton(
      icon: const Icon(Icons.open_in_new_outlined),
      tooltip: l10n.subTrackerWidgetOpen,
      onPressed: () => context.push(AppRoutes.subscriptionTracker),
    ),
  ],
),
```

**Loading state in widget card** (per UI-SPEC — CircularProgressIndicator centered, not full-screen):
```dart
// When statsAsync.isLoading:
return const Center(child: CircularProgressIndicator());
// When statsAsync.hasError:
return Text('—', style: TextStyle(color: colors.inkMuted));
```

**Dashboard integration site** (in `lib/features/dashboard/ui/dashboard_screen.dart` — add after PrintingSpoolsWidget section):
```dart
const SizedBox(height: HoomiSpacing.lg),
const SectionHeader(label: 'Subscriptions'),
const SizedBox(height: HoomiSpacing.sm),
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Subscriptions',
  child: SubscriptionTrackerWidget(),
),
```

---

### `widgets/pause_subscription_sheet.dart` (ConsumerStatefulWidget, bottom sheet)

**Analog:** `lib/features/food/ui/widgets/food_filter_sheet.dart`

**Sheet structure pattern** (lines 44–162):
```dart
return Padding(
  padding: EdgeInsets.fromLTRB(
    HoomiSpacing.md,
    HoomiSpacing.lg,
    HoomiSpacing.md,
    viewInsets.bottom + HoomiSpacing.lg,
  ),
  child: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Drag handle
        Center(
          child: Container(
            width: 32, height: 4,
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text('Pause Subscription', style: textTheme.titleLarge),
        const SizedBox(height: HoomiSpacing.md),
        // SwitchListTile for "Pause until a date" (D-03):
        SwitchListTile(
          title: Text(l10n.subTrackerPauseUntilDate),
          value: _hasPauseUntil,
          onChanged: (v) => setState(() => _hasPauseUntil = v),
        ),
        if (_hasPauseUntil) _DatePickerField(/* pauseUntilDate */),
        const SizedBox(height: HoomiSpacing.lg),
        // Action buttons (same Row pattern as food_filter_sheet.dart lines 143-158):
        Row(
          children: [
            Expanded(child: OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: Text('Dismiss'))),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: FilledButton(onPressed: _isSubmitting ? null : _submit, child: Text('Pause subscription'))),
          ],
        ),
      ],
    ),
  ),
);
```

**viewInsets padding** (line 49):
```dart
final viewInsets = MediaQuery.viewInsetsOf(context);
```

---

## Shared Patterns

### AsyncValue state rendering (all screens)
**Source:** `lib/features/printing/ui/printing_dashboard_screen.dart` lines 43–83 (StateNotifier pattern) and `lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart` (FutureProvider pattern)
**Apply to:** All 5 screens

Three-level guards: loading-with-no-data → full-screen LoadingView; failure-with-no-data → full-screen ErrorView; empty → EmptyStateView with CTA.

For FutureProvider screens (dashboard, expenses): use `AsyncValue.when()`. For StateNotifier screens (list, detail): use status-enum cascade guards.

### Error/Empty/Loading core widgets
**Source:** `lib/core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart`
**Apply to:** All 5 screens

```dart
// Loading
LoadingView(message: l10n.subTrackerLoading, semanticsLabel: l10n.subTrackerLoading)

// Error
ErrorView(message: l10n.subTrackerError, retryLabel: l10n.retry, onRetry: controller.retry)

// Empty
EmptyStateView(
  icon: Icons.subscriptions_outlined,
  title: l10n.subTrackerEmptyHeading,
  subtitle: l10n.subTrackerEmptyBody,
  action: FilledButton(onPressed: () => context.push(AppRoutes.subscriptionTrackerCreate), child: Text(l10n.subTrackerEmptyCta)),
)
```

### ConfirmDeleteSheet (delete + cancel confirmation)
**Source:** `lib/core/widgets/confirm_delete_sheet.dart` — full API at lines 25–145
**Apply to:** `subscription_tracker_detail_screen.dart` (delete + cancel subscription)

```dart
showModalBottomSheet<void>(
  context: context,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => ConfirmDeleteSheet(
    icon: Icons.delete_outline,
    title: '...',
    description: '...',
    destructiveLabel: l10n.delete,
    keepLabel: '...',
    onConfirm: () { /* ConfirmDeleteSheet pops itself before calling onConfirm */ },
  ),
);
```

### Navigation: `context.push()` (not `context.go()`)
**Source:** All module screens — `supplies_list_screen.dart` line 237, `printing_dashboard_screen.dart` line 119
**Apply to:** All inter-module navigation (preserves back stack)

```dart
context.push(AppRoutes.subscriptionTrackerCreate)
context.push(AppRoutes.subscriptionTrackerDetail(id))
context.push(AppRoutes.subscriptionTrackerEdit(id))     // NOTE: add to AppRoutes first
context.push(AppRoutes.subscriptionTrackerAll)
context.push(AppRoutes.subscriptionTrackerExpenses)
```

### SnackBar pattern
**Source:** `lib/features/food/ui/food_item_create_screen.dart` lines 406–414, `lib/features/supplies/ui/supply_item_detail_screen.dart` lines 40–46
**Apply to:** All mutation outcomes

```dart
ScaffoldMessenger.of(context)
  ..clearSnackBars()
  ..showSnackBar(SnackBar(content: Text(l10n.subTrackerXxxSuccess)));
```

### Density-aware spacing
**Source:** `lib/features/printing/ui/printing_dashboard_screen.dart` line 39
**Apply to:** All screens and widgets that use gap/padding

```dart
final density = ref.watch(appearanceNotifierProvider).density;
// Use: density.gap, density.cardPad, density.rowPad
```

### HoomiColors access
**Source:** `lib/features/supplies/ui/supply_item_detail_screen.dart` line 27
**Apply to:** All widgets using color tokens

```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

---

## Router Wiring (app_router.dart + AppRoutes)

**WAVE 0 REQUIRED:** Before building any screen, add these two items to `app_router.dart`:

1. Static method in `AppRoutes`:
```dart
static String subscriptionTrackerEdit(String id) => '/subscription-tracker/$id/edit';
```

2. GoRoute sub-route under `/subscription-tracker/:id`:
```dart
GoRoute(
  path: 'edit',
  builder: (c, s) => SubscriptionTrackerCreateScreen(
    subscriptionId: s.pathParameters['id']!,
  ),
),
```

**Existing placeholder routes** (already registered) — replace `_buildPlaceholderScreen(...)` with real constructors:
```dart
// /subscription-tracker          → SubscriptionTrackerDashboardScreen()
// /subscription-tracker/all      → SubscriptionTrackerListScreen()
// /subscription-tracker/create   → SubscriptionTrackerCreateScreen()
// /subscription-tracker/:id      → SubscriptionTrackerDetailScreen(subscriptionId: s.pathParameters['id']!)
// /subscription-tracker/expenses → SubscriptionTrackerExpensesScreen()
```

---

## No Analog Found

All 13 files have analogs. No greenfield patterns required.

---

## Metadata

**Analog search scope:** `lib/features/printing/ui/`, `lib/features/supplies/ui/`, `lib/features/food/ui/`, `lib/features/shopping/ui/widgets/`, `lib/features/dashboard/ui/widgets/`, `lib/core/widgets/`
**Files read:** 12 analog files + 3 planning documents
**Pattern extraction date:** 2026-05-22
