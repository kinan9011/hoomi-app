import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show lowBalanceAlertsProvider;
export '../../data/dashboard_expenses_provider.dart'
    show lowBalanceAlertsProvider;

class LowBalanceAlert {
  const LowBalanceAlert({
    required this.accountLabel,
    required this.balanceLabel,
    required this.onTap,
  });

  final String accountLabel;
  final String balanceLabel;
  final VoidCallback onTap;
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
    final alerts = ref.watch(lowBalanceAlertsProvider).valueOrNull ?? const [];

    if (alerts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber, color: theme.colorScheme.error),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.expensesLowBalanceTitle,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            for (final a in alerts)
              InkWell(
                onTap: a.onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Expanded(child: Text(a.accountLabel)),
                      Text(
                        a.balanceLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
