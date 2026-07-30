import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class TransactionSelectionBar extends StatelessWidget {
  const TransactionSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    required this.onDelete,
  });

  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedCount > 0;
    final l10n = AppLocalizations.of(context)!;
    return Material(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Text(l10n.expensesTransactionsAllSelected(selectedCount)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.expensesTransactionsAllClear,
              onPressed: onClear,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: l10n.expensesTransactionsAllDeleteSelected(selectedCount),
              onPressed: hasSelection ? onDelete : null,
            ),
          ],
        ),
      ),
    );
  }
}