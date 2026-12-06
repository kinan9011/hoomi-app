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
    final g = context.glass;

    final searchField = PantrySearchField(
      controller: searchController,
      onChanged: onQueryChanged,
      hint: l10n.foodByLocationSearchHint,
      label: l10n.foodByLocationSearchHint,
      clearTooltip: l10n.foodByLocationClearSearch,
      onClear: onClearSearch,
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
            (_LocationSortKey.name, Icons.sort_by_alpha_rounded),
            (_LocationSortKey.itemCount, Icons.numbers_rounded),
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
          icon: Icons.sort_rounded,
          label: sortLabel(sortKey),
        ),
      ),
      HIconButton(
        onPressed: onDirectionChanged,
        label: ascending
            ? l10n.foodByLocationSortAscending
            : l10n.foodByLocationSortDescending,
        size: 48,
        icon: ascending
            ? Icons.arrow_upward_rounded
            : Icons.arrow_downward_rounded,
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
            // Natural-width metrics that wrap, instead of two Expanded halves
            // that cut "3 Standorte" to "3 S…" at 320dp / 2x text.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _Metric(
                  icon: Icons.place_rounded,
                  value: l10n.foodByLocationLocationCount(totalLocations),
                ),
                _Metric(
                  icon: Icons.inventory_2_rounded,
                  value: l10n.foodByLocationItemCount(totalItems),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (wide)
              Row(
                children: [
                  Expanded(child: searchField),
                  for (final control in controls) ...[
                    const SizedBox(width: 8),
                    control,
                  ],
                ],
              )
            else ...[
              searchField,
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: controls,
              ),
            ],
            if (query.isNotEmpty) ...[
              const SizedBox(height: 10),
              Semantics(
                liveRegion: true,
                child: Text(
                  l10n.foodByLocationResultsCount(
                    visibleLocations,
                    totalLocations,
                  ),
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w600,
                    color: g.inkSoft,
                  ),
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
    return HPill(label: value, icon: icon);
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    return GlassSurface(
      decoration: g.bar.copyWith(borderRadius: pill),
      blur: g.barBlur,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 10, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: g.ink),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 14, weight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down_rounded, size: 22, color: g.inkSoft),
          ],
        ),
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
        const SizedBox(width: 8),
        Expanded(child: Text(label)),
        if (selected) ...[
          const SizedBox(width: 16),
          Icon(Icons.check_rounded, size: 20, color: context.glass.accentText),
        ],
      ],
    );
  }
}
