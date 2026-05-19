import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_models.dart';
import 'feature_row.dart';

typedef TierFeature = ({String label, bool included});

class TierCard extends StatelessWidget {
  const TierCard({
    super.key,
    required this.tier,
    required this.isCurrent,
    required this.isLoading,
    required this.onTap,
    required this.features,
    required this.price,
    required this.ctaLabel,
    this.recommendedLabel,
  });

  final SubscriptionTier tier;
  final bool isCurrent;
  final bool isLoading;
  final VoidCallback? onTap;
  final List<TierFeature> features;
  final String price;
  final String ctaLabel;
  final String? recommendedLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final label = switch (tier) {
      SubscriptionTier.free => l10n.payTierFree,
      SubscriptionTier.premium => l10n.payTierPremium,
      SubscriptionTier.selfHost => l10n.payTierSelfHost,
    };

    final decoration = switch (tier) {
      SubscriptionTier.free => BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      SubscriptionTier.premium => BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      SubscriptionTier.selfHost => BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
    };

    final priceStyle = switch (MediaQuery.sizeOf(context).width) {
      < 600 => theme.textTheme.headlineMedium,
      < 900 => theme.textTheme.headlineLarge,
      _ => theme.textTheme.displaySmall,
    };

    return Semantics(
      label: '$label, $price',
      child: DecoratedBox(
        decoration: decoration,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(label, style: theme.textTheme.headlineSmall),
                  ),
                  if (recommendedLabel != null)
                    Chip(
                      label: Text(recommendedLabel!),
                      backgroundColor: colors.accent,
                      labelStyle: theme.textTheme.labelMedium?.copyWith(
                        color: colors.accentInk,
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(price, style: priceStyle),
              const SizedBox(height: HoomiSpacing.md),
              ...features.map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: FeatureRow(
                    label: feature.label,
                    included: feature.included,
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              SizedBox(
                height: 44,
                width: double.infinity,
                child: isLoading
                    ? FilledButton(
                        onPressed: null,
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        ),
                      )
                    : (recommendedLabel != null
                          ? FilledButton(
                              onPressed: isCurrent ? null : onTap,
                              child: Text(ctaLabel),
                            )
                          : OutlinedButton(
                              onPressed: isCurrent ? null : onTap,
                              child: Text(ctaLabel),
                            )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
