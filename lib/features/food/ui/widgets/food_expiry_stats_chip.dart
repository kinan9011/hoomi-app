import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/food_expiry_stats_provider.dart';

class FoodExpiryStatsChip extends ConsumerWidget {
  const FoodExpiryStatsChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final stats = ref.watch(foodExpiryStatsProvider).valueOrNull;

    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        _ExpiryCountChip(
          icon: Icons.event_busy_outlined,
          label: l10n.foodExpiryStatsExpired(stats?.expiredCount ?? 0),
          color: colors.danger,
        ),
        _ExpiryCountChip(
          icon: Icons.event_outlined,
          label: l10n.foodExpiryStatsSoon(stats?.expiringSoonCount ?? 0),
          color: colors.warning,
        ),
      ],
    );
  }
}

class _ExpiryCountChip extends StatelessWidget {
  const _ExpiryCountChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final foreground = Theme.of(context).brightness == Brightness.light
        ? Color.lerp(color, colors.ink, 0.58)!
        : color;

    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          border: Border.all(color: color.withValues(alpha: 0.28)),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
