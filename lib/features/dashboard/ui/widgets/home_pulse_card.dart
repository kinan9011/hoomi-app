import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/dashboard_models.dart';

class HomePulseCard extends StatelessWidget {
  const HomePulseCard({
    super.key,
    required this.stats,
    required this.maintenanceCount,
    required this.currency,
    this.onTap,
  });

  final GroupStatistics? stats;
  final int maintenanceCount;
  final String currency;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();

    final value = stats == null
        ? NumberFormat.decimalPattern(locale).format(maintenanceCount)
        : NumberFormat.compactCurrency(
            locale: locale,
            name: currency,
            decimalDigits: 0,
          ).format(stats!.totalItemPrice);

    final helper = stats == null
        ? l10n.dashboardMaintenanceDue
        : l10n.dashboardInsuredValue;

    return Material(
      color: colors.primary,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                helper,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onPrimary,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                value,
                style: theme.textTheme.displaySmall?.copyWith(
                  color: colors.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
