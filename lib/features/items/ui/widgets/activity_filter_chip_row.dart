import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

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
    final chips = <(String, String?)>[
      (l10n.activityFilterAll, null),
      (l10n.activityFilterMoves, 'move'),
      (l10n.activityFilterFieldChanges, 'field_change'),
      (l10n.activityFilterConditionChanges, 'condition_change'),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          for (final (i, (label, value)) in chips.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            HChip(
              label: label,
              selected: selectedFilter == value,
              // Tapping the selected chip again falls back to "All".
              onTap: () =>
                  onFilterChanged(selectedFilter == value ? null : value),
            ),
          ],
        ],
      ),
    );
  }
}
