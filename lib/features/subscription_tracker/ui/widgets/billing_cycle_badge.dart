import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Localized label for a backend billing cycle
/// (weekly, monthly, quarterly, yearly, custom).
String subscriptionCycleLabel(AppLocalizations l10n, String cycle) {
  return switch (cycle.toLowerCase()) {
    'weekly' => l10n.subTrackerCycleWeekly,
    'monthly' => l10n.subTrackerCycleMonthly,
    'quarterly' => l10n.subTrackerCycleQuarterly,
    'yearly' => l10n.subTrackerCycleYearly,
    _ => l10n.subTrackerCycleCustom,
  };
}

/// Localized billing cycle pill with surfaceAlt background.
class BillingCycleBadge extends StatelessWidget {
  const BillingCycleBadge({super.key, required this.billingCycle});

  final String billingCycle;

  @override
  Widget build(BuildContext context) {
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final label = subscriptionCycleLabel(l10n, billingCycle);

    return Semantics(
      label: l10n.subTrackerBillingCycleSemantics(label),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: typo.labelStrong.copyWith(color: colors.inkSoft),
        ),
      ),
    );
  }
}
