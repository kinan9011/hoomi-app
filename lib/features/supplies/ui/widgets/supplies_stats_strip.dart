import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_stats_provider.dart';

class SuppliesStatsStrip extends ConsumerWidget {
  const SuppliesStatsStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final stats = ref.watch(suppliesStatsProvider);

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: stats.when(
        loading: () => Semantics(
          label: l10n.pantrySuppliesLoading,
          child: const LinearProgressIndicator(minHeight: 2),
        ),
        error: (_, _) => Align(
          alignment: AlignmentDirectional.centerStart,
          child: ActionChip(
            avatar: const Icon(Icons.refresh, size: 18),
            label: Text(l10n.commonRetry),
            onPressed: () => ref.invalidate(suppliesStatsProvider),
          ),
        ),
        data: (value) => Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            _StatChip(
              icon: Icons.inventory_2_outlined,
              label: l10n.pantrySuppliesStatsTotalLabel(value.totalItems),
              background: colors.surfaceAlt,
              foreground: colors.inkSoft,
            ),
            _StatChip(
              icon: Icons.warning_amber_outlined,
              label: l10n.pantrySuppliesStatsLowStockLabel(
                value.lowStockCount,
              ),
              background: colors.warning.withValues(alpha: 0.12),
              foreground: colors.warning,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: foreground),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
