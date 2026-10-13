import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_models.dart';
import 'feature_row.dart';
import 'purchase_loading_button.dart';
import 'tier_badge.dart';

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

    final label = tierLabel(l10n, tier);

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

    return Semantics(
      container: true,
      label: '$label, $price',
      child: DecoratedBox(
        decoration: decoration,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Wrap, not Row: a long tier name and the badge share a
              // narrow card without squeezing either to a letter per line.
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(label, style: theme.textTheme.headlineSmall),
                  if (recommendedLabel != null)
                    Chip(
                      label: Text(recommendedLabel!),
                      backgroundColor: colors.accent,
                      side: BorderSide.none,
                      labelStyle: theme.textTheme.labelMedium?.copyWith(
                        color: colors.accentInk,
                      ),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              // Sized by the card, not the screen: three cards side by side on a
              // wide screen are each still narrow.
              Text(price, style: theme.textTheme.headlineMedium),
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
              // A plan you can't switch to from here (Free while paying) has
              // no action, so no dead button.
              if (isCurrent || onTap != null) ...[
                const SizedBox(height: HoomiSpacing.md),
                PurchaseLoadingButton(
                  label: ctaLabel,
                  isLoading: isLoading,
                  onPressed: isCurrent ? null : onTap,
                  outlined: recommendedLabel == null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
