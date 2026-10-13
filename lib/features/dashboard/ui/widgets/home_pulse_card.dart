import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/dashboard_models.dart';
import 'dashboard_stats_grid.dart' show kDashboardMissingValue;

/// Hero card at the top of the inventory section: the household's total
/// value at a glance — the sum of every item's purchase price, in the
/// household currency (not an insured value).
class HomePulseCard extends StatelessWidget {
  const HomePulseCard({
    super.key,
    required this.stats,
    required this.isLoading,
    required this.currency,
    this.onTap,
  });

  /// Null while loading or after a failed load.
  final GroupStatistics? stats;

  /// True while the first stats load is in flight (shows a skeleton rather
  /// than "—").
  final bool isLoading;
  final String currency;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final radius = BorderRadius.circular(HoomiOneUi.mediumGridRadius);

    final value = stats == null
        ? (isLoading ? null : kDashboardMissingValue)
        : NumberFormat.compactSimpleCurrency(
            locale: locale,
            name: currency,
            decimalDigits: 0,
          ).format(stats!.totalItemPrice);
    final label = l10n.dashboardHeroTotalValue;
    final caption = l10n.dashboardHeroValueCaption(currency);

    return Semantics(
      container: true,
      button: onTap != null,
      label: label,
      value: value == null
          ? l10n.dashboardStatLoading
          : [value, caption].join(', '),
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: colors.primary,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (value == null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Container(
                      width: 120,
                      height: 36,
                      decoration: BoxDecoration(
                        color: colors.onPrimary.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                      ),
                    ),
                  )
                else
                  // Large totals shrink to fit instead of wrapping digits.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      value,
                      maxLines: 1,
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
