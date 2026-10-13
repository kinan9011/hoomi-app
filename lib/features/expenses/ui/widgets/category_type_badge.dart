import 'package:flutter/material.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// A chip/badge displaying the category type: Income, Expense or Transfer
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

  /// If true, renders a smaller badge suitable for dense list rows.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final (String, Color, IconData)? spec = switch (categoryType) {
      'income' => (
        l10n.expensesCategoryTypeIncome,
        colors.success,
        Icons.arrow_downward_rounded,
      ),
      'expense' => (
        l10n.expensesCategoryTypeExpense,
        colors.danger,
        Icons.arrow_upward_rounded,
      ),
      'transfer' => (
        l10n.expensesTransactionTypeTransfer,
        colors.accent,
        Icons.swap_horiz_rounded,
      ),
      _ => null,
    };
    if (spec == null) return const SizedBox.shrink();
    final (label, color, icon) = spec;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? HoomiSpacing.xs : HoomiSpacing.sm,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 12 : 14, color: color),
          SizedBox(width: compact ? 2 : 4),
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
