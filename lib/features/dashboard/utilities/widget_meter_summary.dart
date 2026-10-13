import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../shopping/ui/widgets/shopping_ui_helpers.dart';
import '../../utilities/models/utilities_models.dart';
import '../../utilities/ui/widgets/utilities_meter_card.dart';
import '../ui/widgets/dashboard_module_card.dart';
import 'utilities_dashboard_data.dart';
import 'utilities_dashboard_states.dart';

class WidgetMeterSummary extends ConsumerWidget {
  const WidgetMeterSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return DashboardModuleCard(
      icon: Icons.bolt_outlined,
      title: l10n.utilitiesWidgetSummaryTitle,
      actionLabel: l10n.dashboardSeeAll,
      onAction: () => context.go(Routes.utilitiesRoot_),
      child: UtilitiesDashboardAsync(
        builder: (rows) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              _MeterSummaryRow(row: rows[i]),
            ],
          ],
        ),
      ),
    );
  }
}

class _MeterSummaryRow extends ConsumerWidget {
  const _MeterSummaryRow({required this.row});

  final DashboardMeterRow row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final currency = row.currencyOr(ref.watch(shoppingCurrencyProvider));
    final stats = row.stats;
    final cost = stats == null
        ? l10n.utilitiesCardBalanceUnknown
        : formatUtilityCost(context, currency, stats.costToDate.total);
    final balance = stats == null
        ? l10n.utilitiesCardBalanceUnknown
        : formatUtilityCost(context, currency, stats.balance, signed: true);
    final typeLabel = meterTypeLabel(l10n, row.meter.type);
    final mutedSmall = theme.textTheme.bodySmall?.copyWith(
      color: colors.inkMuted,
    );

    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => context.push(Routes.meterDetail_(id: row.meter.id)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            vertical: HoomiSpacing.sm,
          ),
          // Two lines instead of one five-item row: on a phone, or at large
          // text, the single row squeezed the meter name to a letter per line.
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Icon(
                  meterTypeIcon(row.meter.type),
                  color: colors.accent,
                  size: 22,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row.meter.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      typeLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: mutedSmall,
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Wrap(
                      spacing: HoomiSpacing.md,
                      runSpacing: HoomiSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (balanceStatusFor(stats) !=
                            MeterBalanceStatus.unknown)
                          _BalanceBadge(stats: stats),
                        Text(
                          l10n.utilitiesCardCostToDate(cost),
                          style: mutedSmall,
                        ),
                        Text(
                          l10n.utilitiesCardBalance(balance),
                          style: mutedSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Icon(Icons.chevron_right, color: colors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceBadge extends StatelessWidget {
  const _BalanceBadge({required this.stats});

  final MeterStatsOut? stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final status = balanceStatusFor(stats);
    return UtilitiesStatusChip(
      label: balanceStatusLabel(l10n, status),
      color: balanceStatusColor(colors, status),
    );
  }
}
