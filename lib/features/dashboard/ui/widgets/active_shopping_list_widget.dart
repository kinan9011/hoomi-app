import 'package:flutter/material.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_detail_controller.dart';
import '../../../shopping/data/shopping_list_preview_provider.dart';
import '../../../shopping/data/shopping_lists_controller.dart';
import '../../../shopping/models/shopping_models.dart';

class ActiveShoppingListWidget extends ConsumerWidget {
  const ActiveShoppingListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // ponytail: pick the first non-completed/non-archived/non-template list;
    // never silently fall back to a completed one.
    final active = state.items
        .where((l) => l.status == ShoppingListStatus.active && !l.isTemplate)
        .toList();

    if (active.isEmpty) {
      return Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.md),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                  size: 28,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  'No active shopping list',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final list = active.first;
    final totalCount = list.itemCount;
    final checkedCount = list.checkedCount;
    final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;

    return Semantics(
      label: l10n.semanticsOpenActiveShoppingList,
      button: true,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.md),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: InkWell(
          onTap: () => context.push(Routes.shoppingListDetail_(id: list.id)),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        list.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                ClipRRect(
                  borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8.0,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$checkedCount / $totalCount items',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _PreviewSection(listId: list.id),
                const SizedBox(height: HoomiSpacing.xs),
                _QuickAddRow(listId: list.id),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewSection extends ConsumerWidget {
  const _PreviewSection({required this.listId});

  final String listId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(shoppingListPreviewProvider(listId));
    final theme = Theme.of(context);
    return async.when(
      data: (items) {
        if (items.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final item in items.take(5))
              _PreviewRow(item: item, listId: listId, theme: theme),
          ],
        );
      },
      loading: () => const LinearProgressIndicator(minHeight: 2),
      error: (_, _) => HoomiInlineErrorBanner(
        message: AppLocalizations.of(context)!.analyticsSectionError,
        retryLabel: AppLocalizations.of(context)!.commonRetry,
        onRetry: () => ref.invalidate(shoppingListPreviewProvider(listId)),
      ),
    );
  }
}

class _PreviewRow extends ConsumerWidget {
  const _PreviewRow({
    required this.item,
    required this.listId,
    required this.theme,
  });

  final ShoppingItemOut item;
  final String listId;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CheckboxListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      value: item.checked,
      onChanged: (_) => ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .toggleItemChecked(
            item.id,
            item.checked
                ? ShoppingItemStatus.pending
                : ShoppingItemStatus.checked,
          ),
      title: Text(
        item.name,
        style: theme.textTheme.bodySmall?.copyWith(
          decoration: item.checked ? TextDecoration.lineThrough : null,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: item.quantity > 0
          ? Text(
              '${item.quantity} ${item.unit}'.trim(),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          : null,
    );
  }
}

class _QuickAddRow extends ConsumerStatefulWidget {
  const _QuickAddRow({required this.listId});

  final String listId;

  @override
  ConsumerState<_QuickAddRow> createState() => _QuickAddRowState();
}

class _QuickAddRowState extends ConsumerState<_QuickAddRow> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    _controller.clear();
    await ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .addItem(ShoppingItemCreate(name: name, quantity: 1, unit: 'pieces'));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              isDense: true,
              hintText: 'Quick add…',
            ),
            onSubmitted: (_) => _add(),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: _add,
          tooltip: 'Add',
        ),
      ],
    );
  }
}
