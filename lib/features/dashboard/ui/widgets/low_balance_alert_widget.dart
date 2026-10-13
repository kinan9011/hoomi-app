import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show lowBalanceAlertsProvider;
export '../../data/dashboard_expenses_provider.dart'
    show lowBalanceAlertsProvider;
import 'dashboard_expenses_format.dart';

class LowBalanceAlert {
  const LowBalanceAlert({
    required this.accountLabel,
    required this.balanceLabel,
    required this.onTap,
    this.balance,
    this.currency,
  });

  final String accountLabel;

  /// Pre-formatted fallback, used when [balance] is null.
  final String balanceLabel;
  final VoidCallback onTap;

  /// Balance in major units, in [currency] (the account currency).
  final double? balance;
  final String? currency;
}

/// Conditional low-balance alert. Renders nothing when no alerts.
///
/// [lowBalanceAlertsProvider] itself lives in `dashboard_expenses_provider.dart`
/// — this file only owns the alert model and the presentation widget.
class LowBalanceAlertWidget extends ConsumerWidget {
  const LowBalanceAlertWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final alerts = ref.watch(lowBalanceAlertsProvider).valueOrNull ?? const [];

    if (alerts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: colors.danger),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.expensesLowBalanceTitle,
                      style: theme.textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            for (final a in alerts) _AlertRow(alert: a, color: colors.danger),
          ],
        ),
      ),
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.alert, required this.color});

  final LowBalanceAlert alert;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final amount = dashboardMoneyLabel(
      context,
      amount: alert.balance,
      currency: alert.currency,
      fallback: alert.balanceLabel,
    );

    return Semantics(
      label: l10n.dashboardLowBalanceSemantics(alert.accountLabel, amount),
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: alert.onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: ConstrainedBox(
          // 48dp minimum tap target.
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    alert.accountLabel,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  flex: 2,
                  child: DashboardAmountText(
                    amount,
                    style: theme.textTheme.titleSmall?.copyWith(color: color),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
