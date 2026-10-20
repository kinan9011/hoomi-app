import 'dart:async';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/shimmer_box.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../food/data/food_repository.dart';
import '../../food/data/food_sync.dart';
import '../../food/models/food_models.dart';
import '../../food/ui/expiry_format.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shopping_analytics_controller.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/add_to_shopping_list_sheet.dart';
import 'widgets/shopping_create_list_sheet.dart';
import 'widgets/shopping_list_card.dart';

/// How many "You often buy" chips and "Running out" rows the home shows.
const _homeQuickCount = 6;
const _runningOutCount = 4;

/// Pantry food that is expired, expires by tomorrow or is low on stock —
/// the design's "Running out at home" (`hoomi-details1.jsx:200`). Read-only;
/// only watched while the food module is usable.
final shoppingRunningOutProvider =
    FutureProvider.autoDispose<List<FoodItemOut>>((ref) async {
      watchFoodDataChanges(ref);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final repo = ref.watch(foodRepositoryProvider);
      Future<FoodItemPaginatedResult> fetch(FoodItemQuery query) =>
          repo.fetchFoodItems(query, cancelToken: cancelToken);
      final pages = await Future.wait([
        fetch(
          const FoodItemQuery(
            expired: true,
            sort: FoodItemQuery.sortByExpiryDate,
            limit: _runningOutCount,
          ),
        ),
        fetch(
          const FoodItemQuery(
            expiresWithinDays: 1,
            sort: FoodItemQuery.sortByExpiryDate,
            limit: _runningOutCount,
          ),
        ),
        fetch(const FoodItemQuery(lowStock: true, limit: _runningOutCount)),
      ]);
      final seen = <String>{};
      return [
        for (final page in pages)
          for (final item in page.items)
            if (seen.add(item.id)) item,
      ].take(_runningOutCount).toList(growable: false);
    });

/// Shopping home (`ShoppingHome`, `hoomi-details1.jsx:175`): list cards with
/// progress, frequent buys and pantry items running out. Completed and
/// archived lists stay one segment away.
class ShoppingListsScreen extends ConsumerStatefulWidget {
  const ShoppingListsScreen({
    super.key,
    this.showCreateSheet = false,
    required this.showAppBar,
  });

  final bool showCreateSheet;

  /// The manifest gives `/shopping` shell chrome (show_drawer), so the router
  /// passes `false`; `true` is only for hosting the screen outside the shell.
  final bool showAppBar;

  @override
  ConsumerState<ShoppingListsScreen> createState() =>
      _ShoppingListsScreenState();
}

class _ShoppingListsScreenState extends ConsumerState<ShoppingListsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _search = '';
  ShoppingListStatus _tab = ShoppingListStatus.active;
  bool _createSheetOpen = false;

  @override
  void initState() {
    super.initState();
    if (widget.showCreateSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _showCreateSheet();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showCreateSheet() async {
    if (_createSheetOpen) return;
    _createSheetOpen = true;
    final created = await showModalBottomSheet<ShoppingListOut>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const ShoppingCreateListSheet(),
    );
    _createSheetOpen = false;
    if (!mounted || created == null) return;
    // New lists are active; land the user in the list so they can add items.
    setState(() => _tab = ShoppingListStatus.active);
    context.push(Routes.shoppingListDetail_(id: created.id));
  }

  /// Picks the target list in the shared sheet: never a silent write.
  void _addToList(String name, {PantryUnit? unit, String? foodItemId}) {
    showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => AddToShoppingListSheet(
        name: name,
        unit: (unit ?? PantryUnit.piece).toJson(),
        foodItemId: foodItemId,
      ),
    );
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _search = '');
  }

  Future<void> _refresh() async {
    ref.invalidate(frequencyProvider(_homeQuickCount));
    ref.invalidate(shoppingRunningOutProvider);
    await ref.read(shoppingListsControllerProvider.notifier).refresh();
  }

  void _onCardAction(ShoppingListOut list, ShoppingListCardAction action) {
    switch (action) {
      case ShoppingListCardAction.archive:
        _archiveWithUndo(list);
      case ShoppingListCardAction.restore:
        _unarchive(
          ProviderScope.containerOf(context, listen: false),
          AppLocalizations.of(context)!,
          ScaffoldMessenger.of(context),
          list.id,
        );
      case ShoppingListCardAction.delete:
        _confirmDelete(list);
    }
  }

  /// Archives right away; Undo unarchives. The controller moves the list to
  /// the Archived tab before the request returns and back if it fails.
  Future<void> _archiveWithUndo(ShoppingListOut list) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    // Undo can outlive this screen, so it must not use `context` or `ref`.
    final container = ProviderScope.containerOf(context, listen: false);
    final ok = await container
        .read(shoppingListsControllerProvider.notifier)
        .archive(list.id);
    if (!messenger.mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.shoppingListArchived : l10n.shoppingListArchiveFailure,
          ),
          action: ok
              ? SnackBarAction(
                  label: l10n.shoppingUndo,
                  onPressed: () =>
                      _unarchive(container, l10n, messenger, list.id),
                )
              : null,
        ),
      );
  }

  static Future<void> _unarchive(
    ProviderContainer container,
    AppLocalizations l10n,
    ScaffoldMessengerState messenger,
    String id,
  ) async {
    final ok = await container
        .read(shoppingListsControllerProvider.notifier)
        .unarchive(id);
    if (!messenger.mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.shoppingListRestored : l10n.shoppingListRestoreFailure,
          ),
        ),
      );
  }

  Future<void> _confirmDelete(ShoppingListOut list) async {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingListDeleteConfirmTitle(list.name)),
        content: Text(l10n.shoppingListDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    await controller.deleteList(list.id);
    if (!mounted) return;
    final succeeded =
        ref.read(shoppingListsControllerProvider).deleteStatus ==
        ShoppingMutationStatus.success;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            succeeded
                ? l10n.shoppingListDeleted
                : l10n.shoppingListDeleteFailure,
          ),
        ),
      );
  }

  bool _matchesSearch(ShoppingListOut list) {
    if (_search.isEmpty) return true;
    final needle = _search.toLowerCase();
    return list.name.toLowerCase().contains(needle) ||
        list.description.toLowerCase().contains(needle);
  }

  /// Newest first: the backend returns oldest first, which buries a list the
  /// user just created at the bottom.
  List<ShoppingListOut> _listsFor(
    List<ShoppingListOut> all,
    ShoppingListStatus status,
  ) {
    DateTime sortKey(ShoppingListOut list) =>
        (status == ShoppingListStatus.completed ? list.completedAt : null) ??
        list.updatedAt ??
        list.createdAt ??
        DateTime.fromMillisecondsSinceEpoch(0);

    return all
        .where((list) => list.status == status && _matchesSearch(list))
        .toList(growable: false)
      ..sort((a, b) => sortKey(b).compareTo(sortKey(a)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final lists = state.items
        .where((list) => !list.isTemplate)
        .toList(growable: false);
    final hasTemplates = state.items.any((list) => list.isTemplate);
    final shown = _listsFor(lists, _tab);
    final activeCount = lists
        .where((list) => list.status == ShoppingListStatus.active)
        .length;
    final foodUsable = ref.watch(
      usableModulesProvider.select((m) => m.contains(HoomiModule.food.id)),
    );
    final frequent =
        ref
            .watch(frequencyProvider(_homeQuickCount))
            .valueOrNull
            ?.items
            .take(_homeQuickCount)
            .toList() ??
        const <FrequencyItem>[];
    final runningOut = foodUsable
        ? ref.watch(shoppingRunningOutProvider).valueOrNull ??
              const <FoodItemOut>[]
        : const <FoodItemOut>[];

    final hasData = state.items.isNotEmpty;
    final loading =
        !hasData &&
        (state.status == ShoppingListsStatus.initial ||
            state.status == ShoppingListsStatus.loading);
    final failed = !hasData && state.status == ShoppingListsStatus.failure;
    // The controller keeps the previous status when a reload fails with data
    // on screen, so the error itself is the stale-data signal.
    final stale = hasData && state.error != null;

    final Widget listsBody;
    if (loading) {
      listsBody = _ListsSkeleton(label: l10n.shoppingListsLoading);
    } else if (failed) {
      listsBody = ErrorView(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.shoppingRetry,
        onRetry: controller.retry,
      );
    } else if (shown.isEmpty) {
      listsBody = _search.isNotEmpty
          ? EmptyStateView(
              icon: Icons.search_off_outlined,
              title: l10n.shoppingNoMatchingLists,
              action: TextButton.icon(
                onPressed: _clearSearch,
                icon: const Icon(Icons.close),
                label: Text(l10n.shoppingClearSearch),
              ),
            )
          : switch (_tab) {
              ShoppingListStatus.active => EmptyStateView(
                icon: Icons.shopping_cart_outlined,
                title: l10n.shoppingNoActiveListsTitle,
                subtitle: l10n.shoppingNoActiveListsSubtitle,
                action: _ActiveEmptyActions(
                  onCreate: _showCreateSheet,
                  onBrowseTemplates: hasTemplates
                      ? () => context.push(Routes.shoppingTemplates_)
                      : null,
                ),
              ),
              ShoppingListStatus.completed => EmptyStateView(
                icon: Icons.task_alt_outlined,
                title: l10n.shoppingNoCompletedListsTitle,
                subtitle: l10n.shoppingNoCompletedListsSubtitle,
              ),
              ShoppingListStatus.archived => EmptyStateView(
                icon: Icons.inventory_2_outlined,
                title: l10n.shoppingNoArchivedListsTitle,
                subtitle: l10n.shoppingNoArchivedListsSubtitle,
              ),
            };
    } else {
      listsBody = _CardGrid(
        children: [
          for (final list in shown)
            ShoppingListCard(
              key: ValueKey(list.id),
              list: list,
              onTap: () =>
                  context.push(Routes.shoppingListDetail_(id: list.id)),
              onAction: (action) => _onCardAction(list, action),
            ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar
          // BigTitle names the page and carries the actions: no bar title
          // and no default search button.
          ? shellTopBar(context, actions: const [])
          : null,
      floatingActionButton: HFab(
        label: l10n.shoppingListNew,
        onPressed: _showCreateSheet,
      ),
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                // GlassScreen gutters: 16 on phones; 32+ and centred at 1120.
                final side = width >= 900
                    ? math.max(32.0, (width - GlassScreen.maxContentWidth) / 2)
                    : 16.0;
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  // Bottom inset keeps the last row clear of the FAB.
                  padding: EdgeInsetsDirectional.fromSTEB(side, 4, side, 120),
                  children: [
                    _HomeHeader(activeCount: activeCount, stacked: width < 600),
                    if (stale)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: HoomiInlineErrorBanner(
                          message: l10n.shoppingListsShowingCachedData,
                          retryLabel: l10n.shoppingRetry,
                          onRetry: controller.retry,
                          icon: Icons.cloud_off_outlined,
                        ),
                      ),
                    if (lists.isNotEmpty) ...[
                      HField(
                        controller: _searchController,
                        icon: Icons.search_rounded,
                        hint: l10n.shoppingSearchListsHint,
                        onChanged: (value) =>
                            setState(() => _search = value.trim()),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: HoomiViewToggle<ShoppingListStatus>(
                          showLabels: true,
                          selected: _tab,
                          onChanged: (tab) => setState(() => _tab = tab),
                          options: [
                            HoomiViewOption(
                              value: ShoppingListStatus.active,
                              icon: Icons.shopping_cart_outlined,
                              label: l10n.shoppingListTabActive,
                            ),
                            HoomiViewOption(
                              value: ShoppingListStatus.completed,
                              icon: Icons.task_alt_outlined,
                              label: l10n.shoppingListTabCompleted,
                            ),
                            HoomiViewOption(
                              value: ShoppingListStatus.archived,
                              icon: Icons.inventory_2_outlined,
                              label: l10n.shoppingListTabArchived,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    listsBody,
                    if (frequent.isNotEmpty) ...[
                      SecTitle(title: l10n.shopHomeOftenBuy),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final item in frequent)
                            HChip(
                              label: item.name,
                              icon: Icons.add_rounded,
                              onTap: () => _addToList(item.name),
                            ),
                        ],
                      ),
                    ],
                    if (runningOut.isNotEmpty) ...[
                      SecTitle(title: l10n.shopHomeRunningOut),
                      _RunningOutList(
                        items: runningOut,
                        onAdd: (food) => _addToList(
                          food.name,
                          unit: food.unit,
                          foodItemId: food.id,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// `BigTitle` plus the Stores / Templates / Analytics buttons (the design's
/// top-bar icons; the shell owns the bar here). On phones the buttons sit
/// above the title so it keeps its width.
class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.activeCount, required this.stacked});

  final int activeCount;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = BigTitle(
      title: l10n.moduleShortShopping,
      subtitle: l10n.shoppingActiveListsSummary(activeCount),
      module: HoomiModule.shopping,
    );
    final buttons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (icon, label, route) in [
          (
            Icons.store_outlined,
            l10n.shoppingStoresTitle,
            Routes.shoppingStores_,
          ),
          (
            Icons.dashboard_customize_outlined,
            l10n.shoppingTemplatesTitle,
            Routes.shoppingTemplates_,
          ),
          (
            Icons.analytics_outlined,
            l10n.shoppingAnalyticsTitle,
            Routes.shoppingAnalytics_,
          ),
        ])
          HIconButton(
            icon: icon,
            label: label,
            size: 48,
            onPressed: () => context.push(route),
          ),
      ],
    );
    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(alignment: AlignmentDirectional.centerEnd, child: buttons),
          title,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: title),
        buttons,
      ],
    );
  }
}

/// 1 column on phones, 2 from 600, 3 from 900 (design `useCols(1, 3)`).
class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 860
            ? 3
            : width >= 568
            ? 2
            : 1;
        const gap = 12.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i += cols) ...[
              if (i > 0) const SizedBox(height: gap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var c = 0; c < cols; c++) ...[
                    if (c > 0) const SizedBox(width: gap),
                    Expanded(
                      child: i + c < children.length
                          ? children[i + c]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _RunningOutList extends StatelessWidget {
  const _RunningOutList({required this.items, required this.onAdd});

  final List<FoodItemOut> items;
  final ValueChanged<FoodItemOut> onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final today = DateUtils.dateOnly(DateTime.now());
    String reason(FoodItemOut food) {
      final expiry = food.expiryDate;
      if (expiry != null) {
        final days = DateTime(
          expiry.year,
          expiry.month,
          expiry.day,
        ).difference(today).inDays;
        if (days < 0) return l10n.foodExpiredWarning;
        if (days <= 1) return l10n.shopHomeExpires(expiryLabel(days, l10n));
      }
      return l10n.foodLowStockWarning;
    }

    return GlassList(
      children: [
        for (final food in items)
          HRow(
            leading: HThumb(
              icon: HoomiModule.food.glyph,
              hue: HoomiModule.food.hue,
              size: 42,
            ),
            title: Text(
              food.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              reason(food),
              style: hText(context, 13.5, color: g.inkSoft),
            ),
            trailing: HButton.tonal(
              icon: Icons.add_rounded,
              label: l10n.shoppingAdd,
              onPressed: () => onAdd(food),
            ),
          ),
      ],
    );
  }
}

class _ActiveEmptyActions extends StatelessWidget {
  const _ActiveEmptyActions({required this.onCreate, this.onBrowseTemplates});

  final VoidCallback onCreate;
  final VoidCallback? onBrowseTemplates;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        HButton(
          onPressed: onCreate,
          icon: Icons.add_rounded,
          label: l10n.shoppingCreateListTooltip,
        ),
        if (onBrowseTemplates != null)
          HButton.glass(
            onPressed: onBrowseTemplates,
            icon: Icons.dashboard_customize_outlined,
            label: l10n.shoppingStartFromTemplate,
          ),
      ],
    );
  }
}

class _ListsSkeleton extends StatelessWidget {
  const _ListsSkeleton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      label: label,
      liveRegion: true,
      child: ExcludeSemantics(
        child: Column(
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              ShimmerBox(
                baseColor: g.field,
                highlightColor: g.hair,
                child: Container(
                  height: 132,
                  decoration: BoxDecoration(
                    color: g.field,
                    borderRadius: BorderRadius.circular(g.radius),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
