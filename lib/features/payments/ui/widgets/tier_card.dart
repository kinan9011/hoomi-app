import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_models.dart';
import 'feature_row.dart';
import 'purchase_loading_button.dart';
import 'tier_badge.dart';

typedef TierFeature = ({String label, bool included});

/// One plan as a glass card. The recommended plan wears the accent wash and
/// the filled CTA; the others take the quieter glass pill.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final label = tierLabel(l10n, tier);

    return Semantics(
      container: true,
      label: '$label, $price',
      child: GlassCard(
        padding: const EdgeInsets.all(20),
        tintHue: recommendedLabel == null ? null : g.hue,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Wrap, not Row: a long tier name and the pill share a narrow
            // card without squeezing either to a letter per line.
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(label, style: hText(context, 20, weight: FontWeight.w800)),
                if (recommendedLabel != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: g.accent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      recommendedLabel!,
                      style: hText(
                        context,
                        12.5,
                        weight: FontWeight.w700,
                        color: g.accentInk,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            // Sized by the card, not the screen: three cards side by side on
            // a wide screen are each still narrow.
            Text(
              price,
              style: hText(
                context,
                26,
                weight: FontWeight.w800,
                letterSpacing: -0.4,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 16),
            for (final feature in features)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FeatureRow(
                  label: feature.label,
                  included: feature.included,
                ),
              ),
            // A plan you can't switch to from here (Free while paying) has
            // no action, so no dead button.
            if (isCurrent || onTap != null) ...[
              const SizedBox(height: 6),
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
    );
  }
}
