import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_quantity_format.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

Color _semanticTone(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.65)!
      : tone;
}

class FoodBatchRow extends StatelessWidget {
  const FoodBatchRow({
    super.key,
    required this.batch,
    required this.unitName,
    required this.onEdit,
    required this.onDelete,
  });

  final FoodItemBatchOut batch;
  final String unitName;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final dangerForeground = _semanticTone(context, colors.danger);
    final locale = Localizations.localeOf(context).toString();
    final consumed = batch.consumedAt != null;

    return Semantics(
      container: true,
      child: HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    batch.batchNumber.isEmpty
                        ? l10n.foodBatchUnnamed
                        : batch.batchNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(
                  child: Text(
                    formatPantryQuantityWithUnit(
                      context,
                      batch.quantity,
                      unitName,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.inkSoft,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                if (batch.expiryDate != null)
                  _BatchExpiryChip(expiryDate: batch.expiryDate!),
                if (batch.price != null)
                  _BatchMetaChip(
                    icon: Icons.payments_outlined,
                    label: NumberFormat.simpleCurrency(
                      locale: locale,
                    ).format(batch.price),
                    color: colors.inkSoft,
                  ),
                if (consumed)
                  _BatchMetaChip(
                    icon: Icons.check_circle_outline,
                    label: l10n.foodBatchConsumed,
                    color: colors.inkSoft,
                  ),
              ],
            ),
            if (batch.purchaseDate != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.foodBatchPurchasedOn(
                  DateFormat.yMMMd(locale).format(batch.purchaseDate!),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
              ),
            ],
            if (batch.notes.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                batch.notes,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Wrap(
                spacing: HoomiSpacing.xs,
                children: [
                  TextButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(l10n.pantryBatchEditAction),
                  ),
                  TextButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: Text(l10n.pantryBatchDeleteAction),
                    style: TextButton.styleFrom(
                      foregroundColor: dangerForeground,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BatchExpiryChip extends StatelessWidget {
  const _BatchExpiryChip({required this.expiryDate});

  final DateTime expiryDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final days = daysUntilExpiry(expiryDate, DateTime.now());
    final locale = Localizations.localeOf(context).toString();
    final label = switch (days) {
      < 0 => l10n.foodBatchExpired,
      0 => l10n.foodBatchExpiresToday,
      1 => l10n.foodBatchExpiresTomorrow,
      <= 7 => l10n.foodBatchExpiresInDays(days),
      _ => l10n.foodBatchExpiresOn(DateFormat.yMMMd(locale).format(expiryDate)),
    };
    final color = days < 0
        ? colors.danger
        : days <= 7
        ? colors.warning
        : colors.success;

    return _BatchMetaChip(
      icon: days < 0 ? Icons.event_busy_outlined : Icons.event_outlined,
      label: label,
      color: color,
    );
  }
}

class _BatchMetaChip extends StatelessWidget {
  const _BatchMetaChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final foreground = _semanticTone(context, color);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
