import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

Color _semanticTone(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.58)!
      : tone;
}

class FoodExpiryAlertRow extends StatelessWidget {
  const FoodExpiryAlertRow({
    super.key,
    required this.item,
    required this.onTap,
  });

  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final details = _expiryDetails(context, item.expiryDate);

    return Semantics(
      button: true,
      label: '${item.name}, ${details.label}',
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: details.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Icon(details.icon, size: 20, color: details.color),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    details.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: details.color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Icon(
              Icons.chevron_right,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  ({String label, Color color, IconData icon}) _expiryDetails(
    BuildContext context,
    DateTime? expiryDate,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (expiryDate == null) {
      return (
        label: l10n.foodNoExpiryDate,
        color: colors.inkMuted,
        icon: Icons.event_available_outlined,
      );
    }

    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final days = expiry.difference(today).inDays;
    final locale = Localizations.localeOf(context).toString();

    if (days < 0) {
      return (
        label: l10n.foodBatchExpired,
        color: _semanticTone(context, colors.danger),
        icon: Icons.event_busy_outlined,
      );
    }
    if (days == 0) {
      return (
        label: l10n.foodBatchExpiresToday,
        color: _semanticTone(context, colors.warning),
        icon: Icons.event_outlined,
      );
    }
    if (days == 1) {
      return (
        label: l10n.foodBatchExpiresTomorrow,
        color: _semanticTone(context, colors.warning),
        icon: Icons.event_outlined,
      );
    }
    if (days <= 7) {
      return (
        label: l10n.foodBatchExpiresInDays(days),
        color: _semanticTone(context, colors.warning),
        icon: Icons.event_outlined,
      );
    }
    return (
      label: l10n.foodBatchExpiresOn(
        DateFormat.yMMMd(locale).format(expiryDate),
      ),
      color: _semanticTone(context, colors.success),
      icon: Icons.event_available_outlined,
    );
  }
}
