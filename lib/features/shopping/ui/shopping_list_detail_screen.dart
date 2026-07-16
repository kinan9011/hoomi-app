import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_repository.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_add_item_sheet.dart';
import 'widgets/shopping_budget_bar.dart';
import 'widgets/shopping_completion_summary.dart';
import 'widgets/shopping_item_photo_sheet.dart';
import 'widgets/shopping_move_item_sheet.dart';
import 'widgets/shopping_new_items_sheet.dart';
import 'widgets/shopping_sse_indicator.dart';
import 'widgets/shopping_toggle_capture_dialog.dart';
import 'widgets/shopping_unchecked_items_sheet.dart';
import 'widgets/shopping_unlinked_items_sheet.dart';

enum _DetailAction { complete, saveAsTemplate, syncNewItems, delete }

class ShoppingListDetailScreen extends ConsumerWidget {
  const ShoppingListDetailScreen({super.key, required this.listId});

  final String listId;

  Future<void> _completeWithUnlinkedSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      final detailState = ref.read(shoppingDetailControllerProvider(listId));
      final unchecked = detailState.items.where((i) => !i.checked).toList();
      if (unchecked.isNotEmpty) {
        if (!context.mounted) return;
        final choice = await showModalBottomSheet<UncheckedChoice>(
          context: context,
          isScrollControlled: true,
          builder: (_) =>
              ShoppingUncheckedItemsSheet(uncheckedCount: unchecked.length),
        );
        if (!context.mounted) return;
        switch (choice) {
          case UncheckedChoice.checkAll:
            for (final item in unchecked) {
              await ref
                  .read(shoppingDetailControllerProvider(listId).notifier)
                  .toggleItemChecked(item.id, ShoppingItemStatus.checked);
            }
          case UncheckedChoice.moveToNew:
            final newList = await ref
                .read(shoppingRepositoryProvider)
                .createList(ShoppingListCreate(
                  name: '${detailState.list?.name ?? 'Shopping'} (continued)',
                ));
            for (final item in unchecked) {
              await ref
                  .read(shoppingDetailControllerProvider(listId).notifier)
                  .moveItemTo(item.id, newList.id);
            }
          case UncheckedChoice.ignore:
          case null:
            break;
        }
        if (!context.mounted) return;
      }

      await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .completeList();
      if (!context.mounted) return;

      final unlinked = await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .loadUnlinkedItems();
      if (!context.mounted) return;
      if (unlinked.isNotEmpty) {
        final actions = await showModalBottomSheet<List<CompleteItemAction>>(
          context: context,
          isScrollControlled: true,
          builder: (_) => ShoppingUnlinkedItemsSheet(unlinkedItems: unlinked),
        );
        if (!context.mounted) return;
        await ref
            .read(shoppingDetailControllerProvider(listId).notifier)
            .completeList(
              request: (actions == null || actions.isEmpty)
                  ? null
                  : CompleteListRequest(itemActions: actions),
            );
      }

      if (!context.mounted) return;
      final completed = ref.read(shoppingDetailControllerProvider(listId)).list;
      if (completed == null) return;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => ShoppingCompletionSummary(list: completed),
      );
      if (!context.mounted) return;

      if (completed.sourceTemplateId != null) {
        final newItems = await ref
            .read(shoppingDetailControllerProvider(listId).notifier)
            .loadNewItems();
        if (!context.mounted) return;
        if (newItems.isNotEmpty) {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => ShoppingNewItemsSheet(
              listId: listId,
              newItems: newItems,
            ),
          );
        }
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not complete list. Try again.')),
      );
    }
  }

  Future<void> _saveAsTemplate(BuildContext context, WidgetRef ref) async {
    try {
      final template = await ref
          .read(shoppingRepositoryProvider)
          .saveAsTemplate(listId);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved as "${template.name}". Open Templates to rename.'),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save template. Try again.')),
      );
    }
  }

  Future<void> _openSyncNewItemsSheet(BuildContext context, WidgetRef ref) async {
    try {
      final newItems = await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .loadNewItems();
      if (!context.mounted) return;
      if (newItems.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No new items to sync.')),
        );
        return;
      }
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => ShoppingNewItemsSheet(
          listId: listId,
          newItems: newItems,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load new items. Try again.')),
      );
    }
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

  Future<void> _onToggleItem(
    BuildContext context,
    WidgetRef ref,
    ShoppingItemOut item,
  ) async {
    final wasChecked = item.checked;
    if (wasChecked) {
      // Uncheck: server clears actuals automatically (divergence #8).
      await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .toggleItemChecked(item.id, ShoppingItemStatus.pending);
      return;
    }
    // Check on: open capture dialog.
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => ShoppingToggleCaptureDialog(listId: listId, item: item),
    );
    if (saved == null) {
      // User dismissed without saving — revert optimistic toggle.
      await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .toggleItemChecked(item.id, ShoppingItemStatus.pending);
    }
  }

  void _showMoveSheet(BuildContext context, String itemId) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ShoppingMoveItemSheet(
        currentListId: listId,
        itemId: itemId,
      ),
    );
  }

  void _showPhotoSheet(BuildContext context, ShoppingItemOut item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ShoppingItemPhotoSheet(listId: listId, item: item),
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

    // Not found guard
    if (state.status == ShoppingDetailStatus.notFound) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: ErrorView(message: l10n.shoppingListNotFound),
      );
    }

    // Failure guard
    if (state.status == ShoppingDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.shoppingLoadFailure,
          onRetry: controller.retry,
          retryLabel: 'Retry',
        ),
      );
    }

    final isTemplateDerived = state.list?.sourceTemplateId != null;
    final l10n = AppLocalizations.of(context)!;
    final menuItems = <PopupMenuEntry<_DetailAction>>[
      PopupMenuItem(
        value: _DetailAction.complete,
        child: Text(l10n.shoppingCompleteListAction),
      ),
      PopupMenuItem(
        value: _DetailAction.saveAsTemplate,
        child: Text(l10n.shoppingSaveAsTemplate),
      ),
      if (isTemplateDerived)
        PopupMenuItem(
          value: _DetailAction.syncNewItems,
          child: Text(l10n.shoppingSyncToTemplate),
        ),
      PopupMenuItem(
        value: _DetailAction.delete,
        child: Text(l10n.shoppingDeleteListAction),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(state.list?.name ?? l10n.shoppingListsTitle),
        actions: [
          ShoppingSSEIndicator(
            isSseConnected: state.isSseConnected,
            connectedUsers: state.connectedUsers,
          ),
          IconButton(
            icon: const Icon(Icons.directions_walk_outlined),
            tooltip: l10n.shoppingStartTripTooltip,
            onPressed: () =>
                context.push(Routes.shoppingListTrip_(id: listId)),
          ),
          PopupMenuButton<_DetailAction>(
            itemBuilder: (_) => menuItems,
            onSelected: (action) {
              if (action == _DetailAction.complete) {
                _completeWithUnlinkedSheet(context, ref);
              } else if (action == _DetailAction.saveAsTemplate) {
                _saveAsTemplate(context, ref);
              } else if (action == _DetailAction.syncNewItems) {
                _openSyncNewItemsSheet(context, ref);
              } else if (action == _DetailAction.delete) {
                _showDeleteConfirm(context, ref, state.list?.name);
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.shoppingAddItemTooltip,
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
          Expanded(child: _buildItemList(context, ref, state, colors, controller)),
        ],
      ),
    );
  }

  Widget _buildItemList(
    BuildContext context,
    WidgetRef ref,
    ShoppingDetailState state,
    HoomiColors colors,
    ShoppingDetailController controller,
  ) {
    if (state.items.isEmpty &&
        state.status == ShoppingDetailStatus.loaded) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: l10n.shoppingListEmpty,
          subtitle: l10n.shoppingListEmptySubtitle,
        ),
      );
    }

    return ListView.separated(
      itemCount: state.items.length,
      itemBuilder: (_, i) {
        final item = state.items[i];
        return CheckboxListTile(
          value: item.checked,
          title: Text(item.name),
          subtitle: Text('${item.quantity} ${item.unit}'.trim()),
          onChanged: (_) => _onToggleItem(context, ref, item),
          secondary: PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'delete') {
                controller.removeItem(item.id);
              } else if (v == 'edit') {
                showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => ShoppingAddItemSheet(
                    listId: listId,
                    existingItem: item,
                  ),
                );
              } else if (v == 'move') {
                _showMoveSheet(context, item.id);
              } else if (v == 'photo') {
                _showPhotoSheet(context, item);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'move', child: Text('Move')),
              PopupMenuItem(value: 'photo', child: Text('Photo')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        );
      },
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: colors.hairlineSoft),
    );
  }
}