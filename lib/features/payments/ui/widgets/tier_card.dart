import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_models.dart';
import 'feature_row.dart';
import 'purchase_loading_button.dart';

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
    final l10n = AppLocalizations.of(context)!;

    final label = switch (tier) {
      SubscriptionTier.free => l10n.payTierFree,
      SubscriptionTier.premium => l10n.payTierPremium,
      SubscriptionTier.selfHost => l10n.payTierSelfHost,
    };

    final decoration = switch (tier) {
      SubscriptionTier.free => BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      SubscriptionTier.premium => BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      SubscriptionTier.selfHost => BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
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
        child: HoomiCard(
          style: HoomiCardStyle.flat,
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
                      backgroundColor: theme.colorScheme.primary,
                      labelStyle: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onPrimary,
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
              PurchaseLoadingButton(
                label: ctaLabel,
                isLoading: isLoading,
                onPressed: isCurrent ? null : onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
