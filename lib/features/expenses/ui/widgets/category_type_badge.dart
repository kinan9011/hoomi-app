import 'package:flutter/material.dart';

import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Glass status pill for the category type: Income, Expense or Transfer
/// (the backend `category_type` enum).
class CategoryTypeBadge extends StatelessWidget {
  const CategoryTypeBadge({
    super.key,
    required this.categoryType,
    this.compact = false,
  });

  /// Category type: 'income', 'expense' or 'transfer'. Null / unknown values
  /// render nothing.
  final String? categoryType;

  /// Kept for callers; the glass pill has one size.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (String, HTone, IconData)? spec = switch (categoryType) {
      'income' => (
        l10n.expensesCategoryTypeIncome,
        HTone.ok,
        Icons.arrow_downward_rounded,
      ),
      'expense' => (
        l10n.expensesCategoryTypeExpense,
        HTone.danger,
        Icons.arrow_upward_rounded,
      ),
      'transfer' => (
        l10n.expensesTransactionTypeTransfer,
        HTone.info,
        Icons.swap_horiz_rounded,
      ),
      _ => null,
    };
    if (spec == null) return const SizedBox.shrink();
    final (label, tone, icon) = spec;
    return HPill(label: label, tone: tone, icon: icon);
  }
}
