import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/ui/widgets/room_identity.dart';
import '../../data/items_controller.dart';
import '../../models/item_models.dart';
import 'duplicate_item_dialog.dart';
import 'item_card.dart';

/// Item results as one glass list of rows or a grid of tiles
/// (`hoomi-screens1.jsx:37-60`).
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
    this.layout,
    this.canSelect = true,
    this.canCreate = true,
  });

  /// Renders as a lazily-built sliver for use directly in a
  /// [CustomScrollView]. The default box mode (shrink-wrapped) builds every
  /// row up front, which is fine for short embedded lists only.
  final bool sliver;

  final List<ItemSummary> items;
  final Set<String> selectedItemIds;
  final bool isSelectionMode;
  final ValueChanged<String> onLongPressItem;
  final ValueChanged<String> onTapSelectedItem;
  final ValueChanged<String> onOpenItem;

  /// [ItemCardLayout.row] or [ItemCardLayout.grid]; null keeps rows on
  /// compact widths and tiles on wider ones.
  final ItemCardLayout? layout;

  /// Long-press / "Select" enter multi-select (bulk edit or delete rights).
  final bool canSelect;

  /// "Duplicate" and "Save as template" (create rights).
  final bool canCreate;

  static const _gap = 10.0;

  bool _grid(double width) =>
      (layout ??
          (width < HoomiBreakpoints.compact ? null : ItemCardLayout.grid)) ==
      ItemCardLayout.grid;

  static int _columns(double width) => (width / 220).ceil().clamp(2, 4);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only the tree and the parent map: other taxonomy changes (tags,
    // refresh flags) don't rebuild every row.
    final (tree, parents) = ref.watch(
      taxonomyControllerProvider.select((t) => (t.locationTree, t.parentOfId)),
    );
    final taxonomy = const TaxonomyState.initial().copyWith(
      locationTree: tree,
      parentOfId: parents,
    );
    Widget card(ItemSummary item, ItemCardLayout l) =>
        _buildCard(context, ref, item, l, roomFor(taxonomy, item.location?.id));

    // Large grids drop the per-tile backdrop blur (Wave 12 blur budget).
    return GlassBlurBudget(
      itemCount: items.length,
      child: _results(context, card),
    );
  }

  Widget _results(
    BuildContext context,
    Widget Function(ItemSummary item, ItemCardLayout l) card,
  ) {
    if (sliver) {
      return SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          if (_grid(width)) {
            final cols = _columns(width);
            return SliverList.builder(
              itemCount: (items.length / cols).ceil(),
              itemBuilder: (context, r) => _tileRow([
                for (final it in items.skip(r * cols).take(cols))
                  card(it, ItemCardLayout.grid),
              ], cols),
            );
          }
          final g = context.glass;
          return DecoratedSliver(
            decoration: g.card(radius: g.radius),
            sliver: SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 14, 2),
              sliver: SliverList.separated(
                itemCount: items.length,
                separatorBuilder: (_, _) =>
                    Divider(height: 1, thickness: 1, color: g.hair),
                itemBuilder: (context, i) => card(items[i], ItemCardLayout.row),
              ),
            ),
          );
        },
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (_grid(width)) {
          final cols = _columns(width);
          return Column(
            children: [
              for (var r = 0; r * cols < items.length; r++)
                _tileRow([
                  for (final it in items.skip(r * cols).take(cols))
                    card(it, ItemCardLayout.grid),
                ], cols),
            ],
          );
        }
        return GlassList(
          children: [for (final it in items) card(it, ItemCardLayout.row)],
        );
      },
    );
  }

  /// One grid row; tiles share the tallest tile's height, so text scaling
  /// never overflows a fixed cell.
  Widget _tileRow(List<Widget> tiles, int cols) {
    return Padding(
      padding: const EdgeInsets.only(bottom: _gap),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < cols; i++) ...[
              if (i > 0) const SizedBox(width: _gap),
              Expanded(child: i < tiles.length ? tiles[i] : const SizedBox()),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    WidgetRef ref,
    ItemSummary item,
    ItemCardLayout layout,
    RoomRef? room,
  ) {
    return ItemCard(
      item: item,
      room: room,
      isSelected: selectedItemIds.contains(item.id),
      isSelectionMode: isSelectionMode,
      layout: layout,
      onLongPress: canSelect ? () => onLongPressItem(item.id) : null,
      onSelect: canSelect ? () => onLongPressItem(item.id) : null,
      onTap: isSelectionMode
          ? () => onTapSelectedItem(item.id)
          : () => onOpenItem(item.id),
      onSaveAsTemplate: !canCreate
          ? null
          : () async {
              final controller = ref.read(itemsControllerProvider.notifier);
              final success = await controller.saveAsTemplate(item.id);
              if (context.mounted) {
                final l10n = AppLocalizations.of(context)!;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? l10n.saveAsTemplateSuccess
                          : l10n.saveAsTemplateError,
                    ),
                  ),
                );
              }
            },
      onDuplicate: !canCreate
          ? null
          : () {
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
