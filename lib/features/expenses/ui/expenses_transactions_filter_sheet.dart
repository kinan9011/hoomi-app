import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/transaction_filter_bar.dart';

/// One UI compliant bottom sheet for transaction filtering on compact devices.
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
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiOneUi.focusBlockRadius),
      ),
    ),
    // A Consumer so the sheet itself rebuilds on every filter change; the
    // caller's `ref.watch` would only rebuild the screen underneath.
    builder: (ctx) => Consumer(
      builder: (ctx, ref, _) {
        final l10n = AppLocalizations.of(ctx)!;
        final state = ref.watch(
          transactionsQueryControllerProvider(initialAccountId),
        );
        final controller = ref.read(
          transactionsQueryControllerProvider(initialAccountId).notifier,
        );

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Bottom sheet handle & title header
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    children: [
                      Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        l10n.expensesTransactionsAllFiltersTitle,
                        style: HoomiOneUi.title(context),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // Filter controls body
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
                    child: TransactionFilterBar(
                      state: state,
                      accounts: accounts,
                      categories: categories,
                      tags: tags,
                      tagGroups: tagGroups,
                      referenceLoading: referenceLoading,
                      controller: controller,
                      compactMode: true,
                    ),
                  ),
                ),

                // Bottom actions
                HoomiOneUiBottomActionBar(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: state.hasActiveFilters
                                ? () {
                                    controller.resetFilters();
                                  }
                                : null,
                            child: Text(l10n.expensesTransactionsAllReset),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: FilledButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: Text(l10n.expensesTransactionsAllApply),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    ),
  );
}
