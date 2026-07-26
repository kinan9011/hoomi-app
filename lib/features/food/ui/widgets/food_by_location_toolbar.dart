part of '../food_by_location_screen.dart';

class _LocationToolbar extends StatelessWidget {
  const _LocationToolbar({
    required this.searchController,
    required this.searchFocusNode,
    required this.query,
    required this.filter,
    required this.sortKey,
    required this.ascending,
    required this.viewMode,
    required this.totalLocations,
    required this.visibleLocations,
    required this.totalItems,
    required this.onQueryChanged,
    required this.onClearSearch,
    required this.onFilterChanged,
    required this.onSortChanged,
    required this.onDirectionChanged,
    required this.onViewModeChanged,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final String query;
  final _LocationFilter filter;
  final _LocationSortKey sortKey;
  final bool ascending;
  final _LocationViewMode viewMode;
  final int totalLocations;
  final int visibleLocations;
  final int totalItems;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<_LocationFilter> onFilterChanged;
  final ValueChanged<_LocationSortKey> onSortChanged;
  final VoidCallback onDirectionChanged;
  final ValueChanged<_LocationViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;
        final showViewLabels = constraints.maxWidth >= 1100;

        final searchField = TextField(
          controller: searchController,
          focusNode: searchFocusNode,
          onChanged: onQueryChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            labelText: l10n.foodByLocationSearchHint,
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    onPressed: onClearSearch,
                    tooltip: l10n.foodByLocationClearSearch,
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: colors.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              borderSide: BorderSide(color: colors.accent, width: 1.5),
            ),
          ),
        );

        final sortButton = PopupMenuButton<_LocationSortKey>(
          tooltip: l10n.foodByLocationSortTooltip,
          initialValue: sortKey,
          onSelected: onSortChanged,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: _LocationSortKey.name,
              child: _MenuOption(
                icon: Icons.sort_by_alpha_outlined,
                label: l10n.foodByLocationSortName,
                selected: sortKey == _LocationSortKey.name,
              ),
            ),
            PopupMenuItem(
              value: _LocationSortKey.itemCount,
              child: _MenuOption(
                icon: Icons.numbers_outlined,
                label: l10n.foodByLocationSortItemCount,
                selected: sortKey == _LocationSortKey.itemCount,
              ),
            ),
          ],
          child: _ToolbarButton(
            icon: Icons.sort_outlined,
            label: sortKey == _LocationSortKey.name
                ? l10n.foodByLocationSortName
                : l10n.foodByLocationSortItemCount,
          ),
        );

        final directionButton = IconButton.filledTonal(
          onPressed: onDirectionChanged,
          tooltip: ascending
              ? l10n.foodByLocationSortAscending
              : l10n.foodByLocationSortDescending,
          icon: Icon(
            ascending
                ? Icons.arrow_upward_rounded
                : Icons.arrow_downward_rounded,
          ),
        );

        final viewSelector = SegmentedButton<_LocationViewMode>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: _LocationViewMode.list,
              icon: const Icon(Icons.view_agenda_outlined),
              label: showViewLabels ? Text(l10n.foodViewList) : null,
              tooltip: l10n.foodViewList,
            ),
            ButtonSegment(
              value: _LocationViewMode.grid,
              icon: const Icon(Icons.grid_view_outlined),
              label: showViewLabels ? Text(l10n.foodViewGrid) : null,
              tooltip: l10n.foodViewGrid,
            ),
            ButtonSegment(
              value: _LocationViewMode.table,
              icon: const Icon(Icons.table_rows_outlined),
              label: showViewLabels ? Text(l10n.foodViewTable) : null,
              tooltip: l10n.foodViewTable,
            ),
          ],
          selected: {viewMode},
          onSelectionChanged: (selection) {
            if (selection.isNotEmpty) onViewModeChanged(selection.first);
          },
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.foodByLocationTitle,
                          style: textTheme.headlineSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.foodByLocationSubtitle,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.lg),
                  _Metric(
                    icon: Icons.place_outlined,
                    value: l10n.foodByLocationLocationCount(totalLocations),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _Metric(
                    icon: Icons.inventory_2_outlined,
                    value: l10n.foodByLocationItemCount(totalItems),
                  ),
                ],
              )
            else ...[
              Text(
                l10n.foodByLocationSubtitle,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: _Metric(
                      icon: Icons.place_outlined,
                      value: l10n.foodByLocationLocationCount(totalLocations),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: _Metric(
                      icon: Icons.inventory_2_outlined,
                      value: l10n.foodByLocationItemCount(totalItems),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            if (isWide)
              Row(
                children: [
                  Expanded(child: searchField),
                  const SizedBox(width: HoomiSpacing.sm),
                  sortButton,
                  const SizedBox(width: HoomiSpacing.xs),
                  directionButton,
                  const SizedBox(width: HoomiSpacing.sm),
                  viewSelector,
                ],
              )
            else ...[
              searchField,
              const SizedBox(height: HoomiSpacing.sm),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    sortButton,
                    const SizedBox(width: HoomiSpacing.xs),
                    directionButton,
                    const SizedBox(width: HoomiSpacing.sm),
                    viewSelector,
                  ],
                ),
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(l10n.foodByLocationFilterAll),
                    selected: filter == _LocationFilter.all,
                    onSelected: (_) => onFilterChanged(_LocationFilter.all),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  ChoiceChip(
                    label: Text(l10n.foodByLocationFilterAssigned),
                    selected: filter == _LocationFilter.assigned,
                    onSelected: (_) =>
                        onFilterChanged(_LocationFilter.assigned),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  ChoiceChip(
                    label: Text(l10n.foodByLocationFilterUnassigned),
                    selected: filter == _LocationFilter.unassigned,
                    onSelected: (_) =>
                        onFilterChanged(_LocationFilter.unassigned),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Text(
                    l10n.foodByLocationResultsCount(
                      visibleLocations,
                      totalLocations,
                    ),
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: colors.accent),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: HoomiSpacing.sm),
          Text(label),
          const SizedBox(width: HoomiSpacing.xs),
          const Icon(Icons.arrow_drop_down, size: 20),
        ],
      ),
    );
  }
}

class _MenuOption extends StatelessWidget {
  const _MenuOption({
    required this.icon,
    required this.label,
    required this.selected,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(child: Text(label)),
        if (selected) ...[
          const SizedBox(width: HoomiSpacing.md),
          Icon(
            Icons.check_rounded,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
      ],
    );
  }
}
