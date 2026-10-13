import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_spacing.dart';
import '../../widgets/hoomi_card.dart';
import '../../../features/supplies/models/supplies_models.dart';
import '../../../l10n/app_localizations.dart';

/// Shared batch card widget used by SupplyItemDetailScreen.
/// Displays batch quantity + unit, optional purchase date, notes,
/// and Edit/Delete action buttons.
class PantryBatchCard extends StatelessWidget {
  const PantryBatchCard({
    super.key,
    required this.batch,
    required this.unitName,
    required this.onEdit,
    required this.onDelete,
  });

  final SupplyItemBatchOut batch;
  final String unitName;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    // Locale-formatted: `num.toString()` showed `2.0` / `1.5` in de and ar.
    final quantity = (NumberFormat.decimalPattern(
      locale,
    )..maximumFractionDigits = 3).format(batch.quantity);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$quantity $unitName',
                  style: textTheme.titleMedium,
                ),
              ),
              if (batch.purchaseDate != null)
                // Flexible: an unbounded date label overflowed the row at
                // narrow widths / large text scale.
                Flexible(
                  child: Text(
                    l10n.pantryBatchPurchasedOn(
                      DateFormat.yMMMd(locale).format(batch.purchaseDate!),
                    ),
                    textAlign: TextAlign.end,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ),
            ],
          ),
          if (batch.notes.isNotEmpty) ...[
            SizedBox(height: HoomiSpacing.xs),
            Text(
              batch.notes,
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
          SizedBox(height: HoomiSpacing.sm),
          // OverflowBar wraps instead of overflowing at large text scale;
          // a fixed 44px height used to clip scaled labels (TextButton
          // already guarantees a 48px tap target).
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OverflowBar(
              spacing: HoomiSpacing.xs,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                  onPressed: onEdit,
                  child: Text(
                    l10n.pantryBatchEditAction,
                    style: TextStyle(color: colors.accent),
                  ),
                ),
                TextButton(
                  onPressed: onDelete,
                  child: Text(
                    l10n.pantryBatchDeleteAction,
                    style: TextStyle(color: colors.danger),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
