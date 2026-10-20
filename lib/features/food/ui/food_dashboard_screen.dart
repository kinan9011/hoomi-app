import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/utils/calendar_days.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../../supplies/ui/supplies_list_screen.dart';
import '../data/food_expiry_stats_provider.dart';
import '../data/food_overview_data.dart';
import '../data/food_repository.dart';
import '../data/food_stats_provider.dart';
import '../data/food_sync.dart';
import '../data/food_warnings_refresh_provider.dart';
import '../models/food_models.dart';
import 'expiry_format.dart';
import 'widgets/food_expiry_stats_chip.dart';
import 'widgets/food_item_visuals.dart';
import 'widgets/food_stats_grid.dart';
import 'widgets/food_warning_banner.dart';

/// The two Pantry segments (design `PantryScreen` `tab0`).
enum PantryTab { food, supplies }

/// Pantry module root (manifest `pantryRoot`, `show_drawer: true`; also
/// `pantrySupplies` with [initialTab] = supplies): the shell draws the top
/// bar, so no AppBar here.
///
/// Design `PantryScreen` (`hoomi-screens2.jsx:1`): title, Food | Supplies
/// switch (only for the usable modules), then the food overview — use-soon
/// carousel, items per storage location with −/+ — or the full supplies
/// list ([SuppliesListScreen] embedded with this header).
///
/// Reads [foodOverviewProvider], not `foodControllerProvider`: that one
/// carries the food list's search/filters and pagination.
class FoodDashboardScreen extends ConsumerStatefulWidget {
  const FoodDashboardScreen({super.key, this.initialTab = PantryTab.food});

  final PantryTab initialTab;

  @override
  ConsumerState<FoodDashboardScreen> createState() =>
      _FoodDashboardScreenState();
}

class _FoodDashboardScreenState extends ConsumerState<FoodDashboardScreen> {
  late PantryTab _tab = widget.initialTab;

  /// Rows with a −/+ write in flight.
  final Set<String> _busy = <String>{};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final usable = ref.watch(usableModulesProvider);
    final hasFood = usable.contains(HoomiModule.food.id);
    final hasSupplies = usable.contains(HoomiModule.supplies.id);
    // `/pantry` is also allowed for shopping/recipes alone: show both then.
    final tabs = [
      if (hasFood || !hasSupplies) PantryTab.food,
      if (hasSupplies || !hasFood) PantryTab.supplies,
    ];
    final tab = tabs.contains(_tab) ? _tab : tabs.first;

    if (tab == PantryTab.supplies) {
      return SuppliesListScreen(
        header: _header(
          context,
          tab: tab,
          tabs: tabs,
          subtitle: l10n.pantrySuppliesSubtitle,
        ),
      );
    }
    return _buildFood(context, l10n, tabs);
  }

  Widget _header(
    BuildContext context, {
    required PantryTab tab,
    required List<PantryTab> tabs,
    String? subtitle,
    Widget? trailing,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final suppliesOnly = tabs.length == 1 && tab == PantryTab.supplies;
    final narrowLarge =
        MediaQuery.sizeOf(context).width < 400 &&
        MediaQuery.textScalerOf(context).scale(1) > 1.3;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The 30 px title broke "Vorrat" letter by letter at 320 px / 2x
        // text: cap its scale at 1.4 and drop the icon on narrow phones.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.4,
          child: BigTitle(
            title: suppliesOnly
                ? l10n.pantrySuppliesTitle
                : l10n.foodDashboardTitle,
            subtitle: subtitle,
            module: narrowLarge
                ? null
                : suppliesOnly
                ? HoomiModule.supplies
                : HoomiModule.food,
          ),
        ),
        if (tabs.length > 1) _tabSwitch(context, tab),
        if (trailing != null) ...[
          if (tabs.length > 1) const SizedBox(height: 12),
          Align(alignment: AlignmentDirectional.centerStart, child: trailing),
        ],
      ],
    );
  }

  /// HoomiViewToggle (48 px) instead of HSeg (42 px): the Wave 7 tap-target
  /// precedent for segment switches. Labels show when they fit; otherwise
  /// icons with the labels as tooltips (long German words at large text).
  Widget _tabSwitch(BuildContext context, PantryTab tab) {
    final l10n = AppLocalizations.of(context)!;
    final labels = [l10n.foodModule, l10n.suppliesModule];
    return LayoutBuilder(
      builder: (context, constraints) {
        final style = hText(context, 13.5, weight: FontWeight.w700);
        var needed = 8.0;
        for (final label in labels) {
          final painter = TextPainter(
            text: TextSpan(text: label, style: style),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            maxLines: 1,
          )..layout();
          // Icon 20 + gap 6 + padding 2 × 14 + label.
          needed += painter.width + 56;
          painter.dispose();
        }
        return Align(
          alignment: AlignmentDirectional.centerStart,
          child: HoomiViewToggle<PantryTab>(
            options: [
              HoomiViewOption(
                value: PantryTab.food,
                icon: Icons.kitchen_rounded,
                label: labels[0],
              ),
              HoomiViewOption(
                value: PantryTab.supplies,
                icon: Icons.cleaning_services_rounded,
                label: labels[1],
              ),
            ],
            selected: tab,
            showLabels: needed <= constraints.maxWidth,
            onChanged: (next) => setState(() => _tab = next),
          ),
        );
      },
    );
  }

  Widget _buildFood(
    BuildContext context,
    AppLocalizations l10n,
    List<PantryTab> tabs,
  ) {
    final overviewAsync = ref.watch(foodOverviewProvider);
    final overview = overviewAsync.valueOrNull;
    final count =
        ref.watch(foodStatsProvider).valueOrNull?.totalItems ??
        overview?.items.length;
    final desk = MediaQuery.sizeOf(context).width >= 900;
    final ready = overview != null && !overview.isEmpty;

    final header = _header(
      context,
      tab: PantryTab.food,
      tabs: tabs,
      subtitle: ready && count != null ? l10n.pantryFoodCount(count) : null,
      trailing: ready ? _Toolbar(onRefresh: desk ? _refresh : null) : null,
    );

    final List<Widget> body;
    if (overview == null) {
      body = [
        SizedBox(
          height: 360,
          child: overviewAsync.hasError
              ? ErrorView(
                  message: l10n.foodDashboardError,
                  retryLabel: l10n.retry,
                  onRetry: _refresh,
                )
              : LoadingView(
                  message: l10n.foodDashboardLoading,
                  semanticsLabel: l10n.foodDashboardLoading,
                ),
        ),
      ];
    } else if (overview.isEmpty) {
      body = [const _FirstRunState()];
    } else {
      body = _foodSections(context, l10n, overview, overviewAsync.hasError);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: ready
          ? HFab(label: l10n.addFoodItemTooltip, onPressed: _openNewFoodItem)
          : null,
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          semanticsLabel: l10n.foodDashboardRefreshing,
          onRefresh: _refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // GlassScreen gutters: 16 on phones; 32+ and centred at 1120
              // on desktop.
              final side = desk
                  ? math.max(
                      32.0,
                      (constraints.maxWidth - GlassScreen.maxContentWidth) / 2,
                    )
                  : 16.0;
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                // Bottom: clear the FAB.
                padding: EdgeInsetsDirectional.fromSTEB(side, 4, side, 120),
                children: [header, ...body],
              );
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _foodSections(
    BuildContext context,
    AppLocalizations l10n,
    FoodOverview overview,
    bool refreshFailed,
  ) {
    final now = DateTime.now();
    int? daysOf(FoodItemOut item) =>
        item.expiryDate == null ? null : daysUntilExpiry(item.expiryDate!, now);

    // Overview `expiring` is already expired + next 7 days, soonest first.
    final soon = overview.expiring
        .where((item) => (daysOf(item) ?? 99) <= 6)
        .toList(growable: false);

    // Existing grouping: the item's storage location, "No location" last.
    final groups = <String, List<FoodItemOut>>{};
    final names = <String, String>{};
    for (final item in overview.items) {
      final id = item.location?.id ?? '';
      groups.putIfAbsent(id, () => []).add(item);
      names[id] = item.location?.name ?? '';
    }
    final groupIds = groups.keys.toList()
      ..sort((a, b) {
        if (a.isEmpty != b.isEmpty) return a.isEmpty ? 1 : -1;
        return names[a]!.toLowerCase().compareTo(names[b]!.toLowerCase());
      });

    return [
      if (refreshFailed) ...[
        const SizedBox(height: 12),
        HoomiInlineErrorBanner(
          message: l10n.foodDashboardError,
          retryLabel: l10n.retry,
          onRetry: _refresh,
        ),
      ],
      if (overview.warnings.isNotEmpty) ...[
        const SizedBox(height: 16),
        FoodWarningBanner(
          warnings: overview.warnings,
          onRefresh: _refreshWarnings,
        ),
      ],
      if (soon.isNotEmpty) ...[
        SecTitle(title: l10n.pantryUseSoon),
        _UseSoonCarousel(
          key: const ValueKey('pantry-use-soon'),
          items: soon,
          daysOf: daysOf,
          onOpen: _openFoodItem,
        ),
      ],
      for (final id in groupIds) ...[
        SecTitle(title: id.isEmpty ? l10n.foodLocationNone : names[id]!),
        GlassList(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 12, 2),
          children: [
            for (final item in groups[id]!)
              _FoodRow(
                key: ValueKey('pantry-food-${item.id}'),
                item: item,
                days: daysOf(item),
                busy: _busy.contains(item.id),
                onOpen: () => _openFoodItem(item.id),
                onUseOne: () => _useOne(item),
                onAddOne: () => _addOne(item),
              ),
          ],
        ),
      ],
      // The sections hold the first kFoodOverviewItemsLimit items by name;
      // past that, the full list is one tap away.
      if (overview.items.length >= kFoodOverviewItemsLimit)
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: HButton.ghost(
              icon: Icons.arrow_forward_rounded,
              label: l10n.foodSeeAll,
              onPressed: () => context.push(Routes.pantryFood_),
            ),
          ),
        ),
      SecTitle(title: l10n.pantryAtAGlance),
      FoodStatsGrid(statsAsync: ref.watch(foodStatsProvider)),
      const SizedBox(height: 12),
      const Align(
        alignment: AlignmentDirectional.centerStart,
        child: FoodExpiryStatsChip(),
      ),
    ];
  }

  Future<void> _refresh() async {
    ref
      ..invalidate(foodStatsProvider)
      ..invalidate(foodExpiryStatsProvider);
    try {
      ref.invalidate(foodOverviewProvider);
      await ref.read(foodOverviewProvider.future);
    } catch (_) {
      // The provider's error state renders the localized error UI.
    }
  }

  void _openNewFoodItem() => context.push(Routes.pantryFoodNew_);

  void _openFoodItem(String id) =>
      context.push(Routes.pantryFoodDetail_(id: id));

  /// "Use one": the existing consume endpoint (FEFO across batches, the
  /// detail screen's semantics). Never below zero; a last fractional amount
  /// is used up whole.
  Future<void> _useOne(FoodItemOut item) async {
    if (item.quantity <= 0 || !_busy.add(item.id)) return;
    setState(() {});
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final updated = await ref
          .read(foodRepositoryProvider)
          .consumeFoodItem(
            item.id,
            ConsumeRequest(quantity: math.min<num>(1, item.quantity)),
          );
      ref.read(foodDataRevisionProvider.notifier).bump();
      // The row stays busy until the overview shows the new quantity, so a
      // fast second tap can't consume against stock that is already gone.
      final reloaded = _overviewReloaded();
      if (!mounted) return;
      if (updated.quantity > 0) {
        await reloaded;
        return;
      }
      // Used up: offer the shopping list, never add silently.
      final canShop = ref
          .read(usableModulesProvider)
          .contains(HoomiModule.shopping.id);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.pantryUsedUp(item.name)),
            action: canShop
                ? SnackBarAction(
                    label: l10n.pantryAddToShoppingListAction,
                    onPressed: () => _addToShopping(item),
                  )
                : null,
          ),
        );
      await reloaded;
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[Pantry] consume one failed');
      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.foodConsumeError)));
    } finally {
      if (mounted) setState(() => _busy.remove(item.id));
    }
  }

  /// Completes once the overview has reloaded after a write (errors are
  /// shown by the overview itself).
  Future<void> _overviewReloaded() async {
    try {
      await ref.read(foodOverviewProvider.future);
    } catch (_) {}
  }

  /// "Add one": the detail screen's restock path — the add-batch form with
  /// one unit filled in, so the new stock gets its own expiry.
  Future<void> _addOne(FoodItemOut item) {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      builder: (sheetContext) => PantryBatchFormSheet(
        mode: PantryBatchFormMode.addBatch,
        kind: PantryBatchKind.food,
        initialQuantity: 1,
        onBatchSubmit: (food, _) async {
          // Errors propagate: the sheet shows them inline and re-enables.
          await ref.read(foodRepositoryProvider).createBatch(item.id, food!);
          ref.read(foodDataRevisionProvider.notifier).bump();
          if (!sheetContext.mounted) return;
          final messenger = ScaffoldMessenger.of(sheetContext);
          Navigator.of(sheetContext).pop(true);
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.foodDetailAddBatchSuccess)),
            );
        },
      ),
    );
  }

  Future<void> _addToShopping(FoodItemOut item) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      builder: (_) => AddToShoppingListSheet(
        name: item.name,
        unit: item.unit.toJson(),
        foodItemId: item.id,
      ),
    );
  }

  Future<void> _refreshWarnings() async {
    final l10n = AppLocalizations.of(context)!;
    ref.invalidate(foodWarningsRefreshProvider);
    try {
      await ref.read(foodWarningsRefreshProvider.future);
      await _refresh();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.foodWarningsRefreshError)));
    }
  }
}

/// Design toolbar icons → the existing pantry screens.
class _Toolbar extends StatelessWidget {
  const _Toolbar({this.onRefresh});

  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = <(IconData, String, String)>[
      (Icons.search_rounded, l10n.allFood, Routes.pantryFood_),
      (Icons.category_rounded, l10n.categories, Routes.pantryFoodCategories_),
      (Icons.shelves, l10n.locations, Routes.pantryLocations_),
      (Icons.history_rounded, l10n.auditLog, Routes.pantryFoodAuditGlobal_),
      (
        Icons.qr_code_scanner_rounded,
        l10n.scanBarcode,
        Routes.foodBarcodeScan_,
      ),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (icon, label, route) in actions)
          HIconButton(
            icon: icon,
            label: label,
            onPressed: () => context.push(route),
          ),
        if (onRefresh != null)
          HIconButton(
            icon: Icons.refresh_rounded,
            label: l10n.foodRefreshTooltip,
            onPressed: onRefresh,
          ),
      ],
    );
  }
}

/// "Use these soon": 138 px cards (grown with the text size), soonest first.
class _UseSoonCarousel extends StatelessWidget {
  const _UseSoonCarousel({
    super.key,
    required this.items,
    required this.daysOf,
    required this.onOpen,
  });

  final List<FoodItemOut> items;
  final int? Function(FoodItemOut) daysOf;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      padding: const EdgeInsetsDirectional.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, item) in items.indexed) ...[
            if (i > 0) const SizedBox(width: 10),
            SizedBox(
              width: 138 * scale,
              child: GlassCard(
                padding: const EdgeInsets.all(14),
                onTap: () => onOpen(item.id),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FoodItemAvatar(item: item, size: 44),
                    const SizedBox(height: 12),
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 15.5, weight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    HPill(
                      label: expiryLabel(daysOf(item)!, l10n),
                      tone: expiryTone(daysOf(item)!),
                      icon: daysOf(item)! < 0
                          ? Icons.error_rounded
                          : Icons.schedule_rounded,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Pantry row: thumb, name, coloured "Good for …" line, −/qty/+.
class _FoodRow extends StatelessWidget {
  const _FoodRow({
    super.key,
    required this.item,
    required this.days,
    required this.busy,
    required this.onOpen,
    required this.onUseOne,
    required this.onAddOne,
  });

  final FoodItemOut item;
  final int? days;
  final bool busy;
  final VoidCallback onOpen;
  final VoidCallback onUseOne;
  final VoidCallback onAddOne;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final d = days;

    final Widget sub;
    if (d == null) {
      sub = Text(l10n.foodNoExpiry, style: TextStyle(color: g.inkMuted));
    } else {
      final fg = g.tone(expiryTone(d)).fg;
      sub = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (d <= 3) ...[
            Icon(
              d < 0 ? Icons.error_rounded : Icons.schedule_rounded,
              size: 16,
              color: fg,
            ),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              d < 0
                  ? l10n.foodExpiredWarning
                  : d == 0
                  ? l10n.pantryGoodForToday
                  : d == 1
                  ? l10n.pantryGoodForTomorrow
                  : l10n.pantryGoodFor(expiryLabel(d, l10n)),
              style: TextStyle(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      );
    }

    final qty = formatPantryQuantity(context, item.quantity);
    final unit = pantryUnitLabel(l10n, item.unit);
    // Design `onClick={e => e.stopPropagation()}`: taps on the stepper
    // (even on a disabled button) never open the item.
    final stepper = GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          HIconButton(
            icon: Icons.remove_rounded,
            label: l10n.pantryUseOne(item.name),
            onPressed: busy || item.quantity <= 0 ? null : onUseOne,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(qty, style: hText(context, 15, weight: FontWeight.w800)),
                  Text(
                    unit,
                    style: hText(
                      context,
                      11,
                      weight: FontWeight.w600,
                      color: g.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          HIconButton(
            icon: Icons.add_rounded,
            label: l10n.pantryAddOne(item.name),
            onPressed: busy ? null : onAddOne,
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // The stepper moves under the name when the title would get
        // narrower than ~110 px (narrow phones, large text, long amounts).
        final scale = MediaQuery.textScalerOf(context).scale(1);
        double width(String text, double size, FontWeight weight) {
          final painter = TextPainter(
            text: TextSpan(
              text: text,
              style: hText(context, size, weight: weight),
            ),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            maxLines: 1,
          )..layout();
          final w = painter.width;
          painter.dispose();
          return w;
        }

        final amount = math.max(
          width(qty, 15, FontWeight.w800),
          width(unit, 11, FontWeight.w600),
        );
        // Row padding 8, thumb 44 + 14, gap 14, buttons 2 × 44, amount.
        final stepperWidth = 88 + math.max(40, amount + 8);
        final stacked = constraints.maxWidth - 80 - stepperWidth < 110 * scale;
        return HRow(
          divider: true,
          onTap: onOpen,
          leading: FoodItemAvatar(item: item, size: 44),
          title: Text(item.name),
          subtitle: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sub,
                    const SizedBox(height: 6),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: stepper,
                    ),
                  ],
                )
              : sub,
          trailing: stacked ? null : stepper,
        );
      },
    );
  }
}

/// Empty pantry: explain the module and offer the two ways to start.
class _FirstRunState extends StatelessWidget {
  const _FirstRunState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: EmptyStateView(
        icon: Icons.kitchen_rounded,
        title: l10n.foodDashboardEmpty,
        subtitle: l10n.foodDashboardEmptyBody,
        action: Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            HButton(
              icon: Icons.add_rounded,
              label: l10n.foodDashboardEmptyCta,
              onPressed: () => context.push(Routes.pantryFoodNew_),
            ),
            HButton.glass(
              icon: Icons.qr_code_scanner_rounded,
              label: l10n.scanBarcode,
              onPressed: () => context.push(Routes.foodBarcodeScan_),
            ),
          ],
        ),
      ),
    );
  }
}
