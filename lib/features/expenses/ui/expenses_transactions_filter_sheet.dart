import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/transaction_filter_bar.dart';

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
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
      final state =
          ref.watch(transactionsQueryControllerProvider(initialAccountId));
      final controller = ref.read(
        transactionsQueryControllerProvider(initialAccountId).notifier,
      );
      return SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: state.hasActiveFilters
                            ? controller.resetFilters
                            : null,
                        child: Text(l10n.expensesTransactionsAllReset),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(l10n.expensesTransactionsAllApply),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
