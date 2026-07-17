import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/supplies_stats_provider.dart';
import '../../../../l10n/app_localizations.dart';

class SuppliesStatsStrip extends ConsumerWidget {
  const SuppliesStatsStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ref
        .watch(suppliesStatsProvider)
        .when(
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
          data: (stats) => Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: Row(
              children: [
                _statChip(
                  context,
                  Icons.inventory_2_outlined,
                  l10n.pantrySuppliesStatsTotalLabel(stats.totalItems),
                  colors.surfaceAlt,
                  colors.inkSoft,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                _statChip(
                  context,
                  Icons.warning_amber_outlined,
                  l10n.pantrySuppliesStatsLowStockLabel(stats.lowStockCount),
                  colors.warning.withValues(alpha: 0.12),
                  colors.warning,
                ),
              ],
            ),
          ),
        );
  }
}

Widget _statChip(
  BuildContext context,
  IconData icon,
  String label,
  Color bg,
  Color fgColor,
) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: fgColor),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: fgColor,
          ),
        ),
      ],
    ),
  );
}
