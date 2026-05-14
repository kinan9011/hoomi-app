import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class MaintenanceEntryTile extends StatelessWidget {
  const MaintenanceEntryTile({
    super.key,
    required this.entry,
    required this.onEdit,
    required this.onDelete,
    required this.onMarkComplete,
  });

  final MaintenanceEntrySummary entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onMarkComplete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final isCompleted = entry.completedDate != null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.build_outlined),
            title: Text(entry.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (entry.scheduledDate != null)
                  Text(dateFormat.format(entry.scheduledDate!)),
                if (entry.cost > 0)
                  Text('Cost: ${entry.cost}'),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!isCompleted)
                  IconButton(
                    icon: const Icon(Icons.check_circle_outline),
                    tooltip: l10n.maintenanceMarkCompleteAction,
                    onPressed: onMarkComplete,
                  ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: l10n.maintenanceEditAction,
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outlined,
                    color: colorScheme.error,
                  ),
                  tooltip: l10n.maintenanceDeleteAction,
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 56),
            child: Chip(
              label: Text(
                isCompleted
                    ? l10n.maintenanceStatusCompleted
                    : l10n.maintenanceStatusPending,
              ),
              backgroundColor: isCompleted
                  ? colorScheme.secondaryContainer
                  : colorScheme.surfaceContainerHighest,
              labelStyle: TextStyle(
                color: isCompleted
                    ? colorScheme.onSecondaryContainer
                    : colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
    );
  }
}
