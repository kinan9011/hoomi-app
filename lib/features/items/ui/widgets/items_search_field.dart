import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemsSearchField extends StatelessWidget {
  const ItemsSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.filterTooltip,
    required this.sortTooltip,
    required this.onChanged,
    required this.onFilterTap,
    required this.onSortSelected,
    required this.selectedSort,
    this.onInfoTap,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hintText;
  final String filterTooltip;
  final String sortTooltip;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final ValueChanged<ItemsSort> onSortSelected;
  final ItemsSort selectedSort;
  final VoidCallback? onInfoTap;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      tooltip: l10n.itemsClearSearch,
                      onPressed: () {
                        controller.clear();
                        onChanged('');
                      },
                      icon: const Icon(Icons.close),
                    )
                  : onInfoTap != null
                      ? IconButton(
                          icon: const Icon(Icons.info_outline),
                          onPressed: onInfoTap,
                        )
                      : null,
            ),
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Tooltip(
          message: filterTooltip,
          child: IconButton(
            onPressed: onFilterTap,
            icon: const Icon(Icons.tune),
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        PopupMenuButton<ItemsSort>(
          tooltip: sortTooltip,
          initialValue: selectedSort,
          icon: const Icon(Icons.sort),
          onSelected: onSortSelected,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: ItemsSort.newest,
              child: Text(l10n.itemsSortNewest),
            ),
            PopupMenuItem(
              value: ItemsSort.updated,
              child: Text(l10n.itemsSortUpdated),
            ),
            PopupMenuItem(
              value: ItemsSort.name,
              child: Text(l10n.itemsSortName),
            ),
            PopupMenuItem(
              value: ItemsSort.valueHigh,
              child: Text(l10n.itemsSortValueHigh),
            ),
            PopupMenuItem(
              value: ItemsSort.valueLow,
              child: Text(l10n.itemsSortValueLow),
            ),
          ],
        ),
      ],
    );
  }
}
