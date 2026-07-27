import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Localized billing cycle label pill with surfaceAlt background.
///
/// Accepts a [billingCycle] string matching values from the backend
/// (weekly, monthly, quarterly, yearly, custom).
class BillingCycleBadge extends StatelessWidget {
  const BillingCycleBadge({super.key, required this.billingCycle});

  final String billingCycle;

  @override
  Widget build(BuildContext context) {
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final label = _cycleLabel(billingCycle, l10n);

    return Semantics(
      label: l10n.subTrackerBillingCycleSemantics(label),
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Text(
            label,
            style: typo.labelStrong.copyWith(color: colors.inkSoft),
          ),
        ),
      ),
    );
  }
}

String _cycleLabel(String cycle, AppLocalizations l10n) {
  return switch (cycle.toLowerCase()) {
    'weekly' => l10n.subTrackerCycleWeekly,
    'monthly' => l10n.subTrackerCycleMonthly,
    'quarterly' => l10n.subTrackerCycleQuarterly,
    'yearly' => l10n.subTrackerCycleYearly,
    _ => l10n.subTrackerCycleCustom,
  };
}
