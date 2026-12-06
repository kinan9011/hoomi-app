import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';

String tierLabel(AppLocalizations l10n, SubscriptionTier tier) =>
    switch (tier) {
      SubscriptionTier.free => l10n.payTierFree,
      SubscriptionTier.premium => l10n.payTierPremium,
      SubscriptionTier.selfHost => l10n.payTierSelfHost,
    };

class TierBadge extends ConsumerWidget {
  const TierBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return ref
        .watch(subscriptionStatusNotifierProvider)
        .when(
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
          data: (status) {
            // Free is outlined; Premium takes the accent wash; Self-Host the
            // "ok" tone.
            final (Color? bg, Color fg) = switch (status.tier) {
              SubscriptionTier.free => (null, g.inkSoft),
              SubscriptionTier.premium => (g.accentSoft, g.accentText),
              SubscriptionTier.selfHost => (g.ok.bg, g.ok.fg),
            };
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(999),
                border: bg == null ? Border.all(color: g.hair) : null,
              ),
              child: Text(
                tierLabel(l10n, status.tier),
                style: hText(context, 13, weight: FontWeight.w700, color: fg),
              ),
            );
          },
        );
  }
}
