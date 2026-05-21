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
import '../../../features/settings/data/appearance_notifier.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'shopping_templates_screen.dart';
import 'widgets/shopping_create_list_sheet.dart';
import 'widgets/shopping_list_card.dart';
import 'widgets/shopping_sse_indicator.dart';
import 'widgets/shopping_template_card.dart';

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
          const ShoppingSSEIndicator(isSseConnected: false),
          IconButton(
            icon: const Icon(Icons.store_outlined),
            tooltip: 'Stores',
            onPressed: () => context.push(AppRoutes.shoppingStores),
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: 'Analytics',
            onPressed: () => context.push(AppRoutes.shoppingAnalytics),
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final templatesAsync = ref.watch(shoppingTemplatesProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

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
                    onTap: () => context
                        .push(AppRoutes.shoppingListDetail(activeItems[i].id)),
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
                actionLabel: 'See all',
                onAction: () => context.push(AppRoutes.shoppingTemplates),
              ),
            ),
          ),
          templatesAsync.when(
            loading: () => const SliverToBoxAdapter(
              child: LinearProgressIndicator(),
            ),
            error: (_, __) => const SliverToBoxAdapter(child: SizedBox.shrink()),
            data: (templates) {
              if (templates.isEmpty) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: density.cardPad),
                    child: Text(
                      'No templates yet.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                    ),
                  ),
                );
              }
              final preview = templates.take(3).toList();
              return SliverPadding(
                padding: EdgeInsets.all(density.cardPad),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => Padding(
                      padding: EdgeInsets.only(bottom: density.gap),
                      child: ShoppingTemplateCard(
                        template: preview[i],
                        onUse: () => ref
                            .read(shoppingListsControllerProvider.notifier)
                            .createListFromTemplate(preview[i].id),
                      ),
                    ),
                    childCount: preview.length,
                  ),
                ),
              );
            },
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

    final filtered =
        state.items.where((l) => l.status == status).toList();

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
        separatorBuilder: (_, __) => SizedBox(height: density.gap),
        itemBuilder: (context, i) => ShoppingListCard(
          list: filtered[i],
          onTap: () =>
              context.push(AppRoutes.shoppingListDetail(filtered[i].id)),
        ),
      ),
    );
  }
}
