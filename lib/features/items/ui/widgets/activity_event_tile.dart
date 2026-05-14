import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ActivityEventTile extends StatelessWidget {
  const ActivityEventTile({super.key, required this.entry});

  final ActivityLogEntry entry;

  String _eventTypeLabel(BuildContext context, String eventType) {
    final l10n = AppLocalizations.of(context)!;
    return switch (eventType) {
      'EventTypeMove' => l10n.activityFilterMoves,
      'EventTypeFieldChange' => l10n.activityFilterFieldChanges,
      'EventTypeConditionChange' => l10n.activityFilterConditionChanges,
      'EventTypeCreated' => 'Created',
      'EventTypeDeleted' => 'Deleted',
      _ => eventType,
    };
  }

  String _eventDescription(ActivityLogEntry entry) {
    return switch (entry.eventType) {
      'EventTypeFieldChange' =>
        '${entry.fieldName ?? 'Field'} changed from ${entry.oldValue ?? '—'} to ${entry.newValue ?? '—'}',
      'EventTypeMove' => 'Moved to new location',
      'EventTypeConditionChange' =>
        'Condition changed to ${entry.newValue ?? '—'}',
      'EventTypeCreated' => 'Item created',
      'EventTypeDeleted' => 'Item deleted',
      _ => entry.eventType,
    };
  }

  Color _chipBackground(BuildContext context, String eventType) {
    final colorScheme = Theme.of(context).colorScheme;
    return switch (eventType) {
      'EventTypeMove' => colorScheme.primaryContainer,
      'EventTypeConditionChange' => colorScheme.secondaryContainer,
      _ => colorScheme.surfaceContainerHighest,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Chip(
        label: Text(
          _eventTypeLabel(context, entry.eventType),
          style: theme.textTheme.labelSmall,
        ),
        backgroundColor: _chipBackground(context, entry.eventType),
        padding: EdgeInsets.zero,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      title: Text(_eventDescription(entry)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (entry.createdAt != null)
            Text(dateFormat.format(entry.createdAt!)),
          if (entry.userId != null)
            Text(
              entry.userId!,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}
