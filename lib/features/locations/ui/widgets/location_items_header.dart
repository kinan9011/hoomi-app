import 'package:flutter/material.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_controller.dart';

class LocationItemsHeader extends StatelessWidget {
  const LocationItemsHeader({
    super.key,
    required this.shownCount,
    required this.total,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final int shownCount;
  final int total;
  final ItemsViewMode viewMode;
  final ValueChanged<ItemsViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final showToggle = context.breakpoint != LayoutBreakpoint.compact;

    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.itemsShownCount(shownCount, total),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (showToggle) ...[
          IconButton(
            icon: const Icon(Icons.grid_view),
            color: viewMode == ItemsViewMode.grid
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
            tooltip: l10n.locationViewToggleGrid,
            onPressed: () => onViewModeChanged(ItemsViewMode.grid),
          ),
          IconButton(
            icon: const Icon(Icons.table_rows),
            color: viewMode == ItemsViewMode.table
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
            tooltip: l10n.locationViewToggleTable,
            onPressed: () => onViewModeChanged(ItemsViewMode.table),
          ),
        ],
      ],
    );
  }
}
