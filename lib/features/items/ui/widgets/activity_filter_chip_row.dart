import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_spacing.dart';

/// D-12: Moves is a filter chip, not a separate tab.
class ActivityFilterChipRow extends StatelessWidget {
  const ActivityFilterChipRow({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  /// null = "All" selected.
  final String? selectedFilter;
  final ValueChanged<String?> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    Widget chip({
      required String label,
      required String? filterValue,
    }) {
      final isSelected = selectedFilter == filterValue;
      return FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) =>
            onFilterChanged(selected ? filterValue : null),
        backgroundColor: isSelected ? colorScheme.primaryContainer : null,
        labelStyle: isSelected
            ? TextStyle(color: colorScheme.primary)
            : null,
        showCheckmark: false,
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          chip(label: l10n.activityFilterAll, filterValue: null),
          const SizedBox(width: HoomiSpacing.sm),
          chip(label: l10n.activityFilterMoves, filterValue: 'move'),
          const SizedBox(width: HoomiSpacing.sm),
          chip(
            label: l10n.activityFilterFieldChanges,
            filterValue: 'field_change',
          ),
          const SizedBox(width: HoomiSpacing.sm),
          chip(
            label: l10n.activityFilterConditionChanges,
            filterValue: 'condition_change',
          ),
        ],
      ),
    );
  }
}
