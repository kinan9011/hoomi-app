import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/breakpoints.dart';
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final breakpoint = constraints.breakpoint;
        final isCompact = breakpoint == LayoutBreakpoint.compact;
        final isMedium = breakpoint == LayoutBreakpoint.medium;

        final crossAxisCount = isCompact ? 2 : (isMedium ? 3 : 5);
        final itemWidth =
            (constraints.maxWidth - (crossAxisCount - 1) * density.gap) /
            crossAxisCount;

        return Wrap(
          spacing: density.gap,
          runSpacing: density.gap,
          children: [
            SizedBox(
              width: itemWidth,
              child: StatCard(
                icon: Icons.print_outlined,
                label: l10n.printingStatsTotalSpools,
                value: isLoading ? null : '${stats?.totalSpools ?? 0}',
              ),
            ),
            SizedBox(
              width: itemWidth,
              child: StatCard(
                icon: Icons.check_circle_outline,
                label: l10n.printingStatsActive,
                value: isLoading ? null : '${stats?.activeSpools ?? 0}',
              ),
            ),
            SizedBox(
              width: itemWidth,
              child: StatCard(
                icon: Icons.payments_outlined,
                label: l10n.printingStatsTotalSpend,
                value: isLoading
                    ? null
                    // No currency symbol: the app has no printing currency
                    // setting, and compactSimpleCurrency() forced "$".
                    : NumberFormat.compact(
                        locale: Localizations.localeOf(context).toString(),
                      ).format(stats?.totalSpend ?? 0),
              ),
            ),
            SizedBox(
              width: itemWidth,
              child: StatCard(
                icon: Icons.scale_outlined,
                label: l10n.printingStatsWeightUsed,
                value: isLoading
                    ? null
                    : '${(stats?.totalWeightG ?? 0).toStringAsFixed(0)}g',
              ),
            ),
            SizedBox(
              width: itemWidth,
              child: StatCard(
                icon: Icons.trending_up_outlined,
                label: l10n.printingStatsSuccessRate,
                value: isLoading
                    ? null
                    : '${(stats?.successRate ?? 0).toStringAsFixed(0)}%',
              ),
            ),
          ],
        );
      },
    );
  }
}
