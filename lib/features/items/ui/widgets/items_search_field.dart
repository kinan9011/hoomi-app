import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemsSearchField extends ConsumerWidget {
  const ItemsSearchField({
    super.key,
    required this.controller,
    this.focusNode,
    required this.hintText,
    required this.filterTooltip,
    required this.sortTooltip,
    required this.onChanged,
    required this.onFilterTap,
    required this.onSortSelected,
    required this.selectedSort,
    this.onInfoTap,
    this.onSubmitted,
    this.isExpanded = false,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hintText;
  final String filterTooltip;
  final String sortTooltip;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final ValueChanged<ItemsSort> onSortSelected;
  final ItemsSort selectedSort;
  final VoidCallback? onInfoTap;
  final ValueChanged<String>? onSubmitted;
  final bool isExpanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: colors.inkMuted),
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: colors.surfaceAlt,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                borderSide: BorderSide(color: colors.hairlineSoft, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                borderSide: BorderSide(color: colors.hairlineSoft, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                borderSide: BorderSide(color: colors.accent, width: 1.5),
              ),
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
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: isExpanded
              ? const SizedBox(width: 0)
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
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
                  ),
                ),
        ),
      ],
    );
  }
}
