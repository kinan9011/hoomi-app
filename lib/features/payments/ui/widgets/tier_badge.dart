import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ref
        .watch(subscriptionStatusNotifierProvider)
        .when(
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
          data: (status) {
            return switch (status.tier) {
              SubscriptionTier.free => Chip(
                label: Text(l10n.payTierFree),
                backgroundColor: Colors.transparent,
                side: BorderSide(color: theme.colorScheme.outline),
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                labelStyle: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SubscriptionTier.premium => Chip(
                label: Text(l10n.payTierPremium),
                backgroundColor: theme.colorScheme.primaryContainer,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                labelStyle: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              SubscriptionTier.selfHost => Chip(
                label: Text(l10n.payTierSelfHost),
                backgroundColor: theme.colorScheme.secondaryContainer,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                labelStyle: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSecondaryContainer,
                ),
              ),
            };
          },
        );
  }
}
