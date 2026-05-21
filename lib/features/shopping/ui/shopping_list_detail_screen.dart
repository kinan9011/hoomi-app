import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_add_item_sheet.dart';
import 'widgets/shopping_budget_bar.dart';
import 'widgets/shopping_complete_sheet.dart';
import 'widgets/shopping_item_row.dart';
import 'widgets/shopping_sse_indicator.dart';

enum _DetailAction { complete, delete }

class ShoppingListDetailScreen extends ConsumerWidget {
  const ShoppingListDetailScreen({super.key, required this.listId});

  final String listId;

  void _showCompleteSheet(
    BuildContext context,
    ShoppingDetailState state,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ShoppingCompleteSheet(
        listId: listId,
        uncheckedItems: state.items
            .where((i) => i.status != ShoppingItemStatus.checked)
            .toList(),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, WidgetRef ref, String? name) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete "${name ?? 'this list'}"?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor:
                  Theme.of(context).extension<HoomiColors>()?.danger,
            ),
            onPressed: () async {
              Navigator.of(ctx).pop();
              await ref
                  .read(shoppingDetailControllerProvider(listId).notifier)
                  .deleteList();
              if (context.mounted) {
                context.pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('List deleted')),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(shoppingDetailControllerProvider(listId));
    final controller =
        ref.read(shoppingDetailControllerProvider(listId).notifier);

    // Loading guard
    if (state.status == ShoppingDetailStatus.loading && state.items.isEmpty) {
      return const Scaffold(body: LoadingView(message: 'Loading list...'));
    }

    // Failure guard
    if (state.status == ShoppingDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: 'Could not load list. Pull to refresh.',
          onRetry: controller.retry,
          retryLabel: 'Retry',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(state.list?.name ?? 'Shopping List'),
        actions: [
          ShoppingSSEIndicator(isSseConnected: state.isSseConnected),
          IconButton(
            icon: const Icon(Icons.directions_walk_outlined),
            tooltip: 'Start trip',
            onPressed: () =>
                context.push(AppRoutes.shoppingListTrip(listId)),
          ),
          PopupMenuButton<_DetailAction>(
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: _DetailAction.complete,
                child: Text('Complete list'),
              ),
              PopupMenuItem(
                value: _DetailAction.delete,
                child: Text('Delete list'),
              ),
            ],
            onSelected: (action) {
              if (action == _DetailAction.complete) {
                _showCompleteSheet(context, state);
              } else if (action == _DetailAction.delete) {
                _showDeleteConfirm(context, ref, state.list?.name);
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add item',
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => ShoppingAddItemSheet(listId: listId),
        ),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (state.list != null) ShoppingBudgetBar(list: state.list!),
          Expanded(child: _buildItemList(context, state, colors, controller)),
        ],
      ),
    );
  }

  Widget _buildItemList(
    BuildContext context,
    ShoppingDetailState state,
    HoomiColors colors,
    ShoppingDetailController controller,
  ) {
    if (state.items.isEmpty &&
        state.status == ShoppingDetailStatus.loaded) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: 'List is empty',
          subtitle: 'Tap + to add your first item.',
        ),
      );
    }

    return ListView.separated(
      itemCount: state.items.length,
      itemBuilder: (_, i) {
        final item = state.items[i];
        return ShoppingItemRow(
          item: item,
          onToggle: () => controller.toggleItemChecked(
            item.id,
            item.status == ShoppingItemStatus.checked
                ? ShoppingItemStatus.pending
                : ShoppingItemStatus.checked,
          ),
          onDelete: () => controller.removeItem(item.id),
          onEdit: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => ShoppingAddItemSheet(
              listId: listId,
              existingItem: item,
            ),
          ),
        );
      },
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: colors.hairlineSoft),
    );
  }
}
