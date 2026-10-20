import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/transaction_filter_bar.dart';

/// Glass sheet (dialog on desktop) with every transaction filter, plus
/// Reset filters / Apply.
Future<void> showTransactionsFilterSheet(
  BuildContext context,
  WidgetRef ref, {
  String? initialAccountId,
  List<AccountOut> accounts = const [],
  List<CategoryOut> categories = const [],
  List<TagOut> tags = const [],
  List<TagGroupOut> tagGroups = const [],
  bool referenceLoading = false,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.expensesTransactionsAllFiltersTitle,
    tall: true,
    // A Consumer so the sheet itself rebuilds on every filter change; the
    // caller's `ref.watch` would only rebuild the screen underneath.
    builder: (ctx) => Consumer(
      builder: (ctx, ref, _) {
        final state = ref.watch(
          transactionsQueryControllerProvider(initialAccountId),
        );
        final controller = ref.read(
          transactionsQueryControllerProvider(initialAccountId).notifier,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TransactionFilterBar(
              state: state,
              accounts: accounts,
              categories: categories,
              tags: tags,
              tagGroups: tagGroups,
              referenceLoading: referenceLoading,
              controller: controller,
              compactMode: true,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: HButton.glass(
                    full: true,
                    label: l10n.expensesTransactionsAllReset,
                    onPressed: state.hasActiveFilters
                        ? controller.resetFilters
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HButton(
                    full: true,
                    icon: Icons.check_rounded,
                    label: l10n.expensesTransactionsAllApply,
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
