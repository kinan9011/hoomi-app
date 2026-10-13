part of '../food_by_location_screen.dart';

class _LocationToolbar extends StatelessWidget {
  const _LocationToolbar({
    required this.searchController,
    required this.query,
    required this.sortKey,
    required this.ascending,
    required this.viewMode,
    required this.totalLocations,
    required this.visibleLocations,
    required this.totalItems,
    required this.onQueryChanged,
    required this.onClearSearch,
    required this.onSortChanged,
    required this.onDirectionChanged,
    required this.onViewModeChanged,
  });

  final TextEditingController searchController;
  final String query;
  final _LocationSortKey sortKey;
  final bool ascending;
  final _LocationViewMode viewMode;
  final int totalLocations;
  final int visibleLocations;
  final int totalItems;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<_LocationSortKey> onSortChanged;
  final VoidCallback onDirectionChanged;
  final ValueChanged<_LocationViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final searchField = TextField(
      controller: searchController,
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

    String sortLabel(_LocationSortKey key) => switch (key) {
      _LocationSortKey.name => l10n.foodByLocationSortName,
      _LocationSortKey.itemCount => l10n.foodByLocationSortItemCount,
    };

    final controls = <Widget>[
      PopupMenuButton<_LocationSortKey>(
        tooltip: l10n.foodByLocationSortTooltip,
        initialValue: sortKey,
        onSelected: onSortChanged,
        itemBuilder: (context) => [
          for (final (key, icon) in [
            (_LocationSortKey.name, Icons.sort_by_alpha_outlined),
            (_LocationSortKey.itemCount, Icons.numbers_outlined),
          ])
            PopupMenuItem(
              value: key,
              child: _MenuOption(
                icon: icon,
                label: sortLabel(key),
                selected: sortKey == key,
              ),
            ),
        ],
        child: _ToolbarButton(
          icon: Icons.sort_outlined,
          label: sortLabel(sortKey),
        ),
      ),
      IconButton.filledTonal(
        onPressed: onDirectionChanged,
        tooltip: ascending
            ? l10n.foodByLocationSortAscending
            : l10n.foodByLocationSortDescending,
        icon: Icon(
          ascending ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
        ),
      ),
      HoomiViewToggle<_LocationViewMode>(
        options: [
          HoomiViewOption(
            value: _LocationViewMode.list,
            icon: Icons.view_agenda_outlined,
            label: l10n.foodViewList,
          ),
          HoomiViewOption(
            value: _LocationViewMode.grid,
            icon: Icons.grid_view_outlined,
            label: l10n.foodViewGrid,
          ),
          HoomiViewOption(
            value: _LocationViewMode.table,
            icon: Icons.table_rows_outlined,
            label: l10n.foodViewTable,
          ),
        ],
        selected: viewMode,
        showLabels: false,
        onChanged: onViewModeChanged,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.foodByLocationSubtitle,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
            const SizedBox(height: HoomiSpacing.md),
            // Natural-width metrics that wrap, instead of two Expanded halves
            // that cut "3 Standorte" to "3 S…" at 320dp / 2x text.
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              children: [
                _Metric(
                  icon: Icons.place_outlined,
                  value: l10n.foodByLocationLocationCount(totalLocations),
                ),
                _Metric(
                  icon: Icons.inventory_2_outlined,
                  value: l10n.foodByLocationItemCount(totalItems),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (wide)
              Row(
                children: [
                  Expanded(child: searchField),
                  for (final control in controls) ...[
                    const SizedBox(width: HoomiSpacing.sm),
                    control,
                  ],
                ],
              )
            else ...[
              searchField,
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: controls,
              ),
            ],
            if (query.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Semantics(
                liveRegion: true,
                child: Text(
                  l10n.foodByLocationResultsCount(
                    visibleLocations,
                    totalLocations,
                  ),
                  style: textTheme.labelMedium?.copyWith(color: colors.inkSoft),
                ),
              ),
            ],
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
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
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
