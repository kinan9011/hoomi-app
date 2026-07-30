import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/expenses_repository.dart';
import '../../models/transaction_query.dart';

/// One UI compliant export dialog for transactions.
Future<void> showExportDialog(
  BuildContext context, {
  required TransactionQuery filters,
  List<String>? selectedIds,
}) async {
  final hasSelection = selectedIds != null && selectedIds.isNotEmpty;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiOneUi.focusBlockRadius),
      ),
    ),
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        final l10n = AppLocalizations.of(ctx)!;
        final colors =
            Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  l10n.expensesTransactionsAllExport,
                  style: HoomiOneUi.title(ctx),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  hasSelection
                      ? l10n.expensesExportConfirmSelectedBody(
                          selectedIds.length,
                        )
                      : l10n.expensesExportConfirmBody,
                  style: HoomiOneUi.body(ctx)?.copyWith(color: colors.inkMuted),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.xl),
                FilledButton.icon(
                  icon: const Icon(Icons.download),
                  onPressed: () async {
                    final query = !hasSelection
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
                  label: Text(l10n.expensesTransactionsAllExport),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                OutlinedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l10n.commonCancel),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
