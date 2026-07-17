import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class LendingRecordTile extends StatelessWidget {
  const LendingRecordTile({
    super.key,
    required this.record,
    required this.onMarkReturned,
    required this.onDelete,
  });

  final LendingRecord record;
  final VoidCallback onMarkReturned;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final isReturned = record.isReturned;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        record.borrowerName,
        style: isReturned
            ? theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              )
            : null,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (record.lentDate != null)
            Text(dateFormat.format(record.lentDate!)),
          if (record.expectedReturnDate != null)
            Text('Expected: ${dateFormat.format(record.expectedReturnDate!)}'),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status chip
          Chip(
            label: Text(
              isReturned
                  ? l10n.lendingStatusReturned
                  : l10n.lendingStatusActive,
              style: theme.textTheme.labelSmall?.copyWith(
                color: isReturned
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.primary,
              ),
            ),
            backgroundColor: isReturned
                ? colorScheme.surfaceContainerHighest
                : colorScheme.primaryContainer,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
          const SizedBox(width: 4),
          // Mark returned — only for active records
          if (!isReturned)
            IconButton(
              icon: const Icon(Icons.assignment_return_outlined),
              tooltip: l10n.lendingMarkReturnedAction,
              onPressed: onMarkReturned,
            ),
          // Delete — always visible
          IconButton(
            icon: Icon(Icons.delete_outlined, color: colorScheme.error),
            tooltip: l10n.lendingDeleteAction,
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
