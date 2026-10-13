import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

/// Sort orders for the detail list. `custom` is the user's drag order.
enum ShoppingItemSort {
  nameAsc,
  qtyAsc,
  originAsc,
  custom;

  /// Stable key persisted in preferences.
  String get key => switch (this) {
    ShoppingItemSort.nameAsc => 'name_asc',
    ShoppingItemSort.qtyAsc => 'qty_asc',
    ShoppingItemSort.originAsc => 'origin_asc',
    ShoppingItemSort.custom => 'custom',
  };

  static ShoppingItemSort fromKey(String? key) => switch (key) {
    'qty_asc' => ShoppingItemSort.qtyAsc,
    'origin_asc' => ShoppingItemSort.originAsc,
    'custom' => ShoppingItemSort.custom,
    _ => ShoppingItemSort.nameAsc,
  };

  String label(AppLocalizations l10n) => switch (this) {
    ShoppingItemSort.nameAsc => l10n.shoppingFilterSortName,
    ShoppingItemSort.qtyAsc => l10n.shoppingFilterSortQty,
    ShoppingItemSort.originAsc => l10n.shoppingFilterSortOrigin,
    ShoppingItemSort.custom => l10n.shoppingFilterSortCustom,
  };
}

/// Category / store filters and the sort picker above the item list.
class ShoppingDetailFilterStrip extends StatelessWidget {
  const ShoppingDetailFilterStrip({
    super.key,
    required this.category,
    required this.store,
    required this.sort,
    required this.stores,
    required this.categories,
    required this.onCategory,
    required this.onStore,
    required this.onSort,
    required this.onClear,
  });

  final String? category;
  final String? store;
  final ShoppingItemSort sort;
  final List<StoreOut> stores;
  final List<String> categories;
  final ValueChanged<String?> onCategory;
  final ValueChanged<String?> onStore;
  final ValueChanged<ShoppingItemSort> onSort;

  /// Null hides the "clear filters" button.
  final VoidCallback? onClear;

  static const _clearFilter = '__clear_filter__';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String? selectedStoreName;
    for (final candidate in stores) {
      if (candidate.id == store) {
        selectedStoreName = candidate.name;
        break;
      }
    }

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.md,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (categories.isNotEmpty)
            PopupMenuButton<String>(
              tooltip: l10n.shoppingFilterAllCategories,
              onSelected: (value) =>
                  onCategory(value == _clearFilter ? null : value),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _clearFilter,
                  child: Text(l10n.shoppingFilterAllCategories),
                ),
                for (final candidate in categories)
                  PopupMenuItem(
                    value: candidate,
                    child: Text(_categoryLabel(l10n, candidate)),
                  ),
              ],
              child: _FilterChipSurface(
                icon: Icons.category_outlined,
                label: category == null
                    ? l10n.shoppingFilterAllCategories
                    : _categoryLabel(l10n, category!),
                selected: category != null,
              ),
            ),
          if (stores.isNotEmpty)
            PopupMenuButton<String>(
              tooltip: l10n.shoppingFilterAllStores,
              onSelected: (value) =>
                  onStore(value == _clearFilter ? null : value),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _clearFilter,
                  child: Text(l10n.shoppingFilterAllStores),
                ),
                for (final candidate in stores)
                  PopupMenuItem(
                    value: candidate.id,
                    child: Text(candidate.name),
                  ),
              ],
              child: _FilterChipSurface(
                icon: Icons.store_outlined,
                label: selectedStoreName ?? l10n.shoppingFilterAllStores,
                selected: store != null,
              ),
            ),
          PopupMenuButton<ShoppingItemSort>(
            tooltip: l10n.shoppingFilterSort,
            initialValue: sort,
            onSelected: onSort,
            itemBuilder: (_) => [
              for (final value in ShoppingItemSort.values)
                PopupMenuItem(value: value, child: Text(value.label(l10n))),
            ],
            child: _FilterChipSurface(
              icon: Icons.sort,
              label: sort.label(l10n),
              selected: sort != ShoppingItemSort.nameAsc,
            ),
          ),
          if (onClear != null)
            TextButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off),
              label: Text(l10n.shoppingClearFilters),
            ),
        ],
      ),
    );
  }

  static String _categoryLabel(AppLocalizations l10n, String category) {
    return switch (category) {
      'food' => l10n.shoppingCategoryFood,
      'supplies' => l10n.shoppingCategorySupplies,
      _ => category,
    };
  }
}

/// Chip-looking trigger. The transparent vertical padding keeps the tap
/// target at 48 dp while the visible pill stays compact.
class _FilterChipSurface extends StatelessWidget {
  const _FilterChipSurface({
    required this.icon,
    required this.label,
    required this.selected,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foreground = selected
        ? theme.colorScheme.onSecondaryContainer
        : theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.secondaryContainer
              : theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          border: Border.all(
            color: selected
                ? theme.colorScheme.secondaryContainer
                : theme.colorScheme.outlineVariant,
          ),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: HoomiSpacing.xs),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 180),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
              Icon(Icons.arrow_drop_down, size: 18, color: foreground),
            ],
          ),
        ),
      ),
    );
  }
}
