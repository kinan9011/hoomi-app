import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Lists'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
            Tab(text: 'Archived'),
          ],
        ),
        actions: [
          // ponytail: SSE indicator disabled in hub — wire it to a stateful
          // controller (not constant false) to avoid dead UI.
          IconButton(
            icon: const Icon(Icons.store_outlined),
            tooltip: 'Stores',
            onPressed: () => context.push(Routes.shoppingStores_),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: 'Analytics',
            onPressed: () => context.push(Routes.shoppingAnalytics_),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ActiveTab(onCreateList: _showCreateSheet),
          const _FilteredTab(
            status: ShoppingListStatus.completed,
            emptyHeading: 'No completed lists',
            emptyBody: 'Completed lists will appear here.',
          ),
          const _FilteredTab(
            status: ShoppingListStatus.archived,
            emptyHeading: 'No archived lists',
            emptyBody: 'Archived lists will appear here.',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Create list',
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

  void _showAllTemplates(
    BuildContext context,
    WidgetRef ref,
    List<ShoppingListOut> templates,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final t in templates)
              ListTile(
                leading: const Icon(Icons.dashboard_customize_outlined),
                title: Text(t.name),
                onTap: () {
                  Navigator.of(context).pop();
                  ref
                      .read(shoppingListsControllerProvider.notifier)
                      .createFromTemplate(t.id);
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final templates = state.items.where((l) => l.isTemplate).toList();

    // Filter items locally so we don't mutate shared state
    final activeItems = state.items
        .where((l) => l.status == ShoppingListStatus.active)
        .toList();

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return const LoadingView(message: 'Loading lists...');
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: 'Could not load lists. Check your connection and try again.',
        retryLabel: 'Retry',
        onRetry: controller.retry,
      );
    }

    if (state.status == ShoppingListsStatus.empty || activeItems.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: 'No active lists',
          subtitle: 'Create a shopping list to get started.',
          action: FilledButton(
            onPressed: onCreateList,
            child: const Text('Create list'),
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
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => Padding(
                  padding: EdgeInsets.only(bottom: density.gap),
                  child: ShoppingListCard(
                    list: activeItems[i],
                    onTap: () => context.push(
                      Routes.shoppingListDetail_(id: activeItems[i].id),
                    ),
                  ),
                ),
                childCount: activeItems.length,
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: density.cardPad),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                label: 'Templates',
                // ponytail: render templates inline; backend folds them into
                // lists via isTemplate=true. "Use this template" creates a
                // new active list from it.
                actionLabel: templates.length > 3 ? 'View all' : null,
                onAction: templates.length > 3
                    ? () => _showAllTemplates(context, ref, templates)
                    : null,
              ),
            ),
          ),
          if (templates.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: density.cardPad),
                child: Text(
                  'No templates yet.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.all(density.cardPad),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => Padding(
                    padding: EdgeInsets.only(bottom: density.gap),
                    child: ShoppingListCard(
                      list: templates[i],
                      onTap: () => ref
                          .read(shoppingListsControllerProvider.notifier)
                          .createFromTemplate(templates[i].id),
                    ),
                  ),
                  childCount: templates.take(3).length,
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

    final filtered = state.items.where((l) => l.status == status).toList();

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return const LoadingView(message: 'Loading lists...');
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: 'Could not load lists. Check your connection and try again.',
        retryLabel: 'Retry',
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
      child: ListView.separated(
        padding: EdgeInsets.all(density.cardPad),
        itemCount: filtered.length,
        separatorBuilder: (_, _) => SizedBox(height: density.gap),
        itemBuilder: (context, i) => ShoppingListCard(
          list: filtered[i],
          onTap: () =>
              context.push(Routes.shoppingListDetail_(id: filtered[i].id)),
        ),
      ),
    );
  }
}
