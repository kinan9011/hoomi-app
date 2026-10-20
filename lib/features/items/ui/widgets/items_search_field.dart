import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// Pill search field in the `HField` look (`hoomi-core.jsx:252`) with the
/// tips / clear button inside and the filter button (active-filter badge)
/// beside it. Not an [HField]: it needs a [focusNode] for Ctrl+F.
class ItemsSearchField extends StatelessWidget {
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
    this.showSort = true,
    this.activeFilterCount = 0,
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

  /// Hosts may move sort elsewhere (the items list puts it in its header
  /// row) so the search box keeps a usable width on 320dp phones.
  final bool showSort;

  /// Badge on the filter button; 0 hides it.
  final int activeFilterCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    final field = Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 2, 0),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 22, color: g.inkMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              style: hText(context, 16),
              cursorColor: g.accent,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                hintText: hintText,
                hintStyle: hText(
                  context,
                  16,
                  color: g.ink.withValues(alpha: 0.55),
                ),
              ),
            ),
          ),
          // Rebuilds with the text: this widget itself only rebuilds when
          // the host does, so the clear button used to appear only after
          // the search debounce fired.
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              if (value.text.isNotEmpty) {
                return IconButton(
                  tooltip: l10n.itemsClearSearch,
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                  icon: Icon(Icons.cancel_rounded, size: 20, color: g.inkMuted),
                );
              }
              if (onInfoTap != null) {
                return IconButton(
                  tooltip: l10n.itemsSearchTipsTitle,
                  onPressed: onInfoTap,
                  icon: Icon(
                    Icons.info_outline_rounded,
                    size: 20,
                    color: g.inkMuted,
                  ),
                );
              }
              return const SizedBox(width: 8);
            },
          ),
        ],
      ),
    );

    return Row(
      children: [
        Expanded(child: field),
        AnimatedSize(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: isExpanded
              ? const SizedBox(width: 0)
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    HIconButton(
                      icon: Icons.tune_rounded,
                      label: filterTooltip,
                      size: 48,
                      badgeCount: activeFilterCount,
                      onPressed: onFilterTap,
                    ),
                    if (showSort) ...[
                      const SizedBox(width: 4),
                      ItemsSortButton(
                        tooltip: sortTooltip,
                        sort: selectedSort,
                        onSelected: onSortSelected,
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

/// Sort popup with a check on the active option.
class ItemsSortButton extends StatelessWidget {
  const ItemsSortButton({
    super.key,
    required this.tooltip,
    required this.sort,
    required this.onSelected,
  });

  final String tooltip;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<ItemsSort>(
      tooltip: tooltip,
      initialValue: sort,
      icon: Icon(Icons.sort_rounded, color: context.glass.ink),
      onSelected: onSelected,
      itemBuilder: (context) => [
        for (final (value, label) in [
          (ItemsSort.newest, l10n.itemsSortNewest),
          (ItemsSort.updated, l10n.itemsSortUpdated),
          (ItemsSort.name, l10n.itemsSortName),
          (ItemsSort.valueHigh, l10n.itemsSortValueHigh),
          (ItemsSort.valueLow, l10n.itemsSortValueLow),
        ])
          CheckedPopupMenuItem(
            value: value,
            checked: value == sort,
            child: Text(label),
          ),
      ],
    );
  }
}
