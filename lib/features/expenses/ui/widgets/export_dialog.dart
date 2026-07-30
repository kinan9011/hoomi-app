import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/logging/logs.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> showExportDialog(
  BuildContext context, {
  required TransactionQuery filters,
  List<String>? selectedIds,
}) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        final l10n = AppLocalizations.of(ctx)!;
        return AlertDialog(
          title: Text(l10n.expensesTransactionsAllExport),
          content: Text(
            selectedIds == null || selectedIds.isEmpty
                ? 'Export all matching transactions to CSV?'
                : 'Export ${selectedIds.length} selected transactions to CSV?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () async {
                final query = selectedIds == null || selectedIds.isEmpty
                    ? filters.toApiJson()
                    : {...filters.toApiJson(), 'ids': selectedIds};
                try {
                  await ref
                      .read(expensesRepositoryProvider)
                      .exportTransactionsCsv(query: query);
                } catch (error, st) {
                  printError(error, st, '[ExportDialog] export failed');
                }
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: Text(l10n.expensesTransactionsAllExport),
            ),
          ],
        );
      },
    ),
  );
}
