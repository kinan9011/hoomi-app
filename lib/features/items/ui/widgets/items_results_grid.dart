import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/items_controller.dart';
import '../../models/item_models.dart';
import 'duplicate_item_dialog.dart';
import 'item_card.dart';

class ItemsResultsGrid extends ConsumerWidget {
  const ItemsResultsGrid({
    super.key,
    required this.items,
    required this.selectedItemIds,
    required this.isSelectionMode,
    required this.onLongPressItem,
    required this.onTapSelectedItem,
    required this.onOpenItem,
    this.sliver = false,
  });

  /// Renders as a lazily-built [SliverList]/[SliverGrid] for use directly in
  /// a [CustomScrollView]. The default box mode (shrink-wrapped) builds every
  /// card up front, which is fine for short embedded lists only.
  final bool sliver;

  final List<ItemSummary> items;
  final Set<String> selectedItemIds;
  final bool isSelectionMode;
  final ValueChanged<String> onLongPressItem;
  final ValueChanged<String> onTapSelectedItem;
  final ValueChanged<String> onOpenItem;

  static const _gridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 320,
    mainAxisSpacing: HoomiSpacing.md,
    crossAxisSpacing: HoomiSpacing.md,
    childAspectRatio: 1.08,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (sliver) {
      return SliverLayoutBuilder(
        builder: (context, constraints) {
          if (constraints.crossAxisExtent < HoomiBreakpoints.compact) {
            return SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.md),
              itemBuilder: (context, i) =>
                  _buildCard(context, ref, items[i], isGrid: false),
            );
          }
          return SliverGrid.builder(
            gridDelegate: _gridDelegate,
            itemCount: items.length,
            itemBuilder: (context, i) =>
                _buildCard(context, ref, items[i], isGrid: true),
          );
        },
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final breakpoint = constraints.breakpoint;
        if (breakpoint == LayoutBreakpoint.compact) {
          // Lazy list — only builds visible cards. For 1000+ items this
          // keeps first-frame bounded; the eager Column+for pattern was
          // a perf trap identified in Phase 125 audit.
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.md),
            itemBuilder: (_, i) =>
                _buildCard(context, ref, items[i], isGrid: false),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: _gridDelegate,
          itemBuilder: (context, index) =>
              _buildCard(context, ref, items[index], isGrid: true),
        );
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    WidgetRef ref,
    ItemSummary item, {
    required bool isGrid,
  }) {
    return ItemCard(
      item: item,
      isSelected: selectedItemIds.contains(item.id),
      isSelectionMode: isSelectionMode,
      layout: isGrid ? ItemCardLayout.grid : ItemCardLayout.list,
      onLongPress: () => onLongPressItem(item.id),
      onSelect: () => onLongPressItem(item.id),
      onTap: isSelectionMode
          ? () => onTapSelectedItem(item.id)
          : () => onOpenItem(item.id),
      onSaveAsTemplate: () async {
        final controller = ref.read(itemsControllerProvider.notifier);
        final success = await controller.saveAsTemplate(item.id);
        if (context.mounted) {
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                success ? l10n.saveAsTemplateSuccess : l10n.saveAsTemplateError,
              ),
            ),
          );
        }
      },
      onDuplicate: () {
        final controller = ref.read(itemsControllerProvider.notifier);
        showDialog<void>(
          context: context,
          builder: (_) => DuplicateItemDialog(
            itemId: item.id,
            onSuccess: (_) {
              controller.refreshAfterItemMutation();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context)!.duplicateItemConfirm,
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }
}
