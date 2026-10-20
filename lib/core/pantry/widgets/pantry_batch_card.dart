import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../pantry_quantity_format.dart';
import '../../theme/hoomi_glass.dart';
import '../../theme/hoomi_spacing.dart';
import '../../widgets/glass/glass.dart';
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  formatPantryQuantityWithUnit(
                    context,
                    batch.quantity,
                    unitName,
                  ),
                  style: hText(context, 16, weight: FontWeight.w700),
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
                    style: hText(context, 13, color: g.inkMuted),
                  ),
                ),
            ],
          ),
          if (batch.notes.isNotEmpty) ...[
            SizedBox(height: HoomiSpacing.xs),
            Text(batch.notes, style: hText(context, 13.5, color: g.inkSoft)),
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
                    style: TextStyle(color: g.accentText),
                  ),
                ),
                TextButton(
                  onPressed: onDelete,
                  child: Text(
                    l10n.pantryBatchDeleteAction,
                    style: TextStyle(color: g.danger.fg),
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
