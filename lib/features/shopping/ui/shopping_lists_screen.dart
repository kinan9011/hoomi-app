import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_create_list_sheet.dart';
import 'widgets/shopping_list_card.dart';
import 'widgets/shopping_ui_helpers.dart';

class ShoppingListsScreen extends ConsumerStatefulWidget {
  const ShoppingListsScreen({
    super.key,
    this.showCreateSheet = false,
    required this.showAppBar,
  });

  final bool showCreateSheet;

  final bool showAppBar;

  @override
  ConsumerState<ShoppingListsScreen> createState() =>
      _ShoppingListsScreenState();
}

class _ShoppingListsScreenState extends ConsumerState<ShoppingListsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    if (widget.showCreateSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _showCreateSheet();
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _showCreateSheet() {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const ShoppingCreateListSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final active = state.items
        .where(
          (list) =>
              list.status == ShoppingListStatus.active && !list.isTemplate,
        )
        .toList(growable: false);
    final completed = state.items
        .where(
          (list) =>
              list.status == ShoppingListStatus.completed && !list.isTemplate,
        )
        .toList(growable: false);
    final archived = state.items
        .where(
          (list) =>
              list.status == ShoppingListStatus.archived && !list.isTemplate,
        )
        .toList(growable: false);

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: ShoppingHingeAwarePane(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final widthClass = _ShoppingWindowClass.fromWidth(
                constraints.maxWidth,
              );
              final isCompact = widthClass == _ShoppingWindowClass.compact;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ListsHeader(
                    activeCount: active.length,
                    isCompact: isCompact,
                    onCreate: _showCreateSheet,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      isCompact ? HoomiSpacing.md : HoomiSpacing.lg,
                      HoomiSpacing.xs,
                      isCompact ? HoomiSpacing.md : HoomiSpacing.lg,
                      HoomiSpacing.sm,
                    ),
                    child: Material(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: TabBar(
                        controller: _tabController,
                        isScrollable: isCompact,
                        tabAlignment: isCompact
                            ? TabAlignment.start
                            : TabAlignment.fill,
                        dividerColor: Colors.transparent,
                        tabs: [
                          Tab(text: l10n.shoppingListTabActive),
                          Tab(text: l10n.shoppingListTabCompleted),
                          Tab(text: l10n.shoppingListTabArchived),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _ListsTab(
                          items: active,
                          state: state,
                          emptyIcon: Icons.shopping_cart_outlined,
                          emptyHeading: l10n.shoppingNoActiveListsTitle,
                          emptyBody: l10n.shoppingNoActiveListsSubtitle,
                          onRetry: controller.retry,
                          onRefresh: controller.refresh,
                          onCreateList: _showCreateSheet,
                          widthClass: widthClass,
                        ),
                        _ListsTab(
                          items: completed,
                          state: state,
                          emptyIcon: Icons.task_alt_outlined,
                          emptyHeading: l10n.shoppingNoCompletedListsTitle,
                          emptyBody: l10n.shoppingNoCompletedListsSubtitle,
                          onRetry: controller.retry,
                          onRefresh: controller.refresh,
                          widthClass: widthClass,
                        ),
                        _ListsTab(
                          items: archived,
                          state: state,
                          emptyIcon: Icons.inventory_2_outlined,
                          emptyHeading: l10n.shoppingNoArchivedListsTitle,
                          emptyBody: l10n.shoppingNoArchivedListsSubtitle,
                          onRetry: controller.retry,
                          onRefresh: controller.refresh,
                          widthClass: widthClass,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        tooltip: l10n.shoppingCreateListTooltip,
        onPressed: _showCreateSheet,
        icon: const Icon(Icons.add),
        label: Text(l10n.shoppingListNew),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
  }
}

class _ListsHeader extends StatelessWidget {
  const _ListsHeader({
    required this.activeCount,
    required this.isCompact,
    required this.onCreate,
  });

  final int activeCount;
  final bool isCompact;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final horizontal = isCompact ? HoomiSpacing.md : HoomiSpacing.lg;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        horizontal,
        HoomiSpacing.lg,
        horizontal,
        HoomiSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.shoppingListsTitle,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingActiveListsSummary(activeCount),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          if (!isCompact)
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add),
              label: Text(l10n.shoppingListNew),
            ),
          _ShoppingDestinationsMenu(isCompact: isCompact),
        ],
      ),
    );
  }
}

class _ShoppingDestinationsMenu extends StatelessWidget {
  const _ShoppingDestinationsMenu({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (isCompact) {
      return PopupMenuButton<_ShoppingDestination>(
        tooltip: l10n.shoppingMoreActions,
        icon: const Icon(Icons.more_vert),
        onSelected: (destination) => _open(context, destination),
        itemBuilder: (_) => [
          PopupMenuItem(
            value: _ShoppingDestination.stores,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.store_outlined),
              title: Text(l10n.shoppingStoresTitle),
            ),
          ),
          PopupMenuItem(
            value: _ShoppingDestination.templates,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.grid_view_outlined),
              title: Text(l10n.shoppingTemplatesTitle),
            ),
          ),
          PopupMenuItem(
            value: _ShoppingDestination.analytics,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.analytics_outlined),
              title: Text(l10n.shoppingAnalyticsTitle),
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.store_outlined),
          tooltip: l10n.shoppingStoresTitle,
          onPressed: () => _open(context, _ShoppingDestination.stores),
        ),
        IconButton(
          icon: const Icon(Icons.grid_view_outlined),
          tooltip: l10n.shoppingTemplatesTitle,
          onPressed: () => _open(context, _ShoppingDestination.templates),
        ),
        IconButton(
          icon: const Icon(Icons.analytics_outlined),
          tooltip: l10n.shoppingAnalyticsTitle,
          onPressed: () => _open(context, _ShoppingDestination.analytics),
        ),
      ],
    );
  }

  void _open(BuildContext context, _ShoppingDestination destination) {
    switch (destination) {
      case _ShoppingDestination.stores:
        context.push(Routes.shoppingStores_);
        break;
      case _ShoppingDestination.templates:
        context.push(Routes.shoppingTemplates_);
        break;
      case _ShoppingDestination.analytics:
        context.push(Routes.shoppingAnalytics_);
        break;
    }
  }
}

class _ListsTab extends ConsumerWidget {
  const _ListsTab({
    required this.items,
    required this.state,
    required this.emptyIcon,
    required this.emptyHeading,
    required this.emptyBody,
    required this.onRetry,
    required this.onRefresh,
    required this.widthClass,
    this.onCreateList,
  });

  final List<ShoppingListOut> items;
  final ShoppingListsState state;
  final IconData emptyIcon;
  final String emptyHeading;
  final String emptyBody;
  final VoidCallback onRetry;
  final Future<void> Function() onRefresh;
  final _ShoppingWindowClass widthClass;
  final VoidCallback? onCreateList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return LoadingView(message: l10n.shoppingListsLoading);
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.shoppingRetry,
        onRetry: onRetry,
      );
    }

    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: EmptyStateView(
                  icon: emptyIcon,
                  title: emptyHeading,
                  subtitle: emptyBody,
                  action: onCreateList == null
                      ? null
                      : FilledButton.icon(
                          onPressed: onCreateList,
                          icon: const Icon(Icons.add),
                          label: Text(l10n.shoppingCreateListTooltip),
                        ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final density = ref.watch(appearanceNotifierProvider).density;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final horizontalPadding = widthClass == _ShoppingWindowClass.compact
        ? density.cardPad
        : HoomiSpacing.lg;
    final cardHeight = math.max(176.0, 168.0 * scale);

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (state.status == ShoppingListsStatus.failure)
            SliverToBoxAdapter(child: _InlineLoadWarning(onRetry: onRetry)),
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontalPadding,
              HoomiSpacing.sm,
              horizontalPadding,
              104,
            ),
            sliver: widthClass == _ShoppingWindowClass.compact
                ? SliverList.separated(
                    itemCount: items.length,
                    itemBuilder: (context, index) => SizedBox(
                      height: cardHeight,
                      child: _buildCard(context, items[index]),
                    ),
                    separatorBuilder: (_, __) => SizedBox(height: density.gap),
                  )
                : SliverGrid.builder(
                    itemCount: items.length,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 440,
                      mainAxisExtent: cardHeight,
                      mainAxisSpacing: density.gap,
                      crossAxisSpacing: density.gap,
                    ),
                    itemBuilder: (context, index) =>
                        _buildCard(context, items[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, ShoppingListOut list) {
    return ShoppingListCard(
      key: ValueKey(list.id),
      list: list,
      onTap: () => context.push(Routes.shoppingListDetail_(id: list.id)),
    );
  }
}

class _InlineLoadWarning extends StatelessWidget {
  const _InlineLoadWarning({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Material(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: theme.colorScheme.onErrorContainer,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.shoppingListsShowingCachedData,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onErrorContainer,
                  ),
                ),
              ),
              TextButton(onPressed: onRetry, child: Text(l10n.shoppingRetry)),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ShoppingDestination { stores, templates, analytics }

enum _ShoppingWindowClass {
  compact,
  medium,
  expanded;

  static _ShoppingWindowClass fromWidth(double width) {
    if (width < 600) return _ShoppingWindowClass.compact;
    if (width < 840) return _ShoppingWindowClass.medium;
    return _ShoppingWindowClass.expanded;
  }
}
