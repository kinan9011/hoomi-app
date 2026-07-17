import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/ui/widgets/stat_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/printing_models.dart';

/// 5-card KPI stats grid for the 3D Printing dashboard.
///
/// Shows skeleton (value: null) on all cards while [statsAsync] is loading.
/// Uses [AnalyticsSummary] which carries spool counts, spend, weight, and
/// success-rate data needed for the 5 KPI cards.
class PrintingStatsGrid extends ConsumerWidget {
  const PrintingStatsGrid({super.key, required this.statsAsync});

  final AsyncValue<AnalyticsSummary> statsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsAsync.valueOrNull;
    final isLoading = statsAsync.isLoading;

    return Column(
      children: [
        // Row 1: Total Spools + Active
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.print_outlined,
                label: l10n.printingStatsTotalSpools,
                value: isLoading ? null : '${stats?.totalSpools ?? 0}',
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.check_circle_outline,
                label: l10n.printingStatsActive,
                value: isLoading ? null : '${stats?.activeSpools ?? 0}',
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        // Row 2: Total Spend + Weight Used
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.payments_outlined,
                label: l10n.printingStatsTotalSpend,
                value: isLoading
                    ? null
                    : NumberFormat.compactSimpleCurrency().format(
                        stats?.totalSpend ?? 0,
                      ),
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.scale_outlined,
                label: l10n.printingStatsWeightUsed,
                value: isLoading
                    ? null
                    : '${(stats?.totalWeightG ?? 0).toStringAsFixed(0)}g',
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        // Row 3: Success Rate (centred, half-width)
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.trending_up_outlined,
                label: l10n.printingStatsSuccessRate,
                value: isLoading
                    ? null
                    : '${(stats?.successRate ?? 0).toStringAsFixed(0)}%',
              ),
            ),
            SizedBox(width: density.gap),
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ],
    );
  }
}
