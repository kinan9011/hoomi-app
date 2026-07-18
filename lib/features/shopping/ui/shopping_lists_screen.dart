import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../../../core/routing/app_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_create_list_sheet.dart';
import 'widgets/shopping_list_card.dart';

class ShoppingListsScreen extends ConsumerStatefulWidget {
  const ShoppingListsScreen({super.key, this.showCreateSheet = false});

  final bool showCreateSheet;

  @override
  ConsumerState<ShoppingListsScreen> createState() =>
      _ShoppingListsScreenState();
}

class _ShoppingListsScreenState extends ConsumerState<ShoppingListsScreen>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    if (widget.showCreateSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const ShoppingCreateListSheet(),
        );
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showCreateSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const ShoppingCreateListSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.shoppingListsTitle),
        bottom: TabBar(
          controller: _tabController,
          // Center the tabs for larger screens
          tabAlignment: TabAlignment.center,
          isScrollable: true,
          tabs: [
            Tab(text: l10n.shoppingListTabActive),
            Tab(text: l10n.shoppingListTabCompleted),
            Tab(text: l10n.shoppingListTabArchived),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.store_outlined),
            tooltip: l10n.shoppingStoresTitle,
            onPressed: () => context.push(Routes.shoppingStores_),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: l10n.shoppingAnalyticsTitle,
            onPressed: () => context.push(Routes.shoppingAnalytics_),
          ),
          IconButton(
            icon: const Icon(Icons.grid_3x3),
            tooltip: l10n.shoppingTemplatesTitle,
            onPressed: () => context.push(Routes.shoppingTemplates_),
          ),
        ],
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            _ActiveTab(onCreateList: _showCreateSheet),
            _FilteredTab(
              status: ShoppingListStatus.completed,
              emptyHeading: l10n.shoppingNoCompletedListsTitle,
              emptyBody: l10n.shoppingNoCompletedListsSubtitle,
            ),
            _FilteredTab(
              status: ShoppingListStatus.archived,
              emptyHeading: l10n.shoppingNoArchivedListsTitle,
              emptyBody: l10n.shoppingNoArchivedListsSubtitle,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        tooltip: l10n.shoppingCreateListTooltip,
        onPressed: _showCreateSheet,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ─── Active Tab ───────────────────────────────────────────────────────────────

class _ActiveTab extends ConsumerWidget {
  const _ActiveTab({required this.onCreateList});

  final VoidCallback onCreateList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;

    // Filter items locally so we don't mutate shared state
    final activeItems = state.items
        .where((l) => l.status == ShoppingListStatus.active && !l.isTemplate)
        .toList();

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return LoadingView(message: l10n.shoppingListsLoading);
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.shoppingRetry,
        onRetry: controller.retry,
      );
    }

    if (state.status == ShoppingListsStatus.empty || activeItems.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: l10n.shoppingNoActiveListsTitle,
          subtitle: l10n.shoppingNoActiveListsSubtitle,
          action: FilledButton(
            onPressed: onCreateList,
            child: Text(l10n.shoppingCreateListTooltip),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.all(density.cardPad),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400,
                mainAxisExtent: 140, // Height mapping active cards
                mainAxisSpacing: density.gap,
                crossAxisSpacing: density.gap,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => ShoppingListCard(
                  list: activeItems[i],
                  onTap: () => context.push(
                    Routes.shoppingListDetail_(id: activeItems[i].id),
                  ),
                ),
                childCount: activeItems.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Completed / Archived Tabs ────────────────────────────────────────────────

class _FilteredTab extends ConsumerWidget {
  const _FilteredTab({
    required this.status,
    required this.emptyHeading,
    required this.emptyBody,
  });

  final ShoppingListStatus status;
  final String emptyHeading;
  final String emptyBody;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;

    final filtered = state.items
        .where((l) => l.status == status && !l.isTemplate)
        .toList();

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return LoadingView(message: l10n.shoppingListsLoading);
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.shoppingRetry,
        onRetry: controller.retry,
      );
    }

    if (filtered.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: emptyHeading,
          subtitle: emptyBody,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.all(density.cardPad),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400,
                mainAxisExtent: 140, // Height mapping completed/archived cards
                mainAxisSpacing: density.gap,
                crossAxisSpacing: density.gap,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => ShoppingListCard(
                  list: filtered[i],
                  onTap: () => context.push(
                    Routes.shoppingListDetail_(id: filtered[i].id),
                  ),
                ),
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
