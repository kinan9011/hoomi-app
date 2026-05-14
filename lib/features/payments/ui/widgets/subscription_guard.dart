import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';

class SubscriptionGuard extends ConsumerWidget {
  const SubscriptionGuard({
    super.key,
    required this.requiredTier,
    required this.child,
    this.featureName,
  });

  final SubscriptionTier requiredTier;
  final Widget child;
  final String? featureName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(subscriptionStatusNotifierProvider);

    return statusAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (error, stackTrace) => child,
      data: (status) => status.tier.hasAccess(requiredTier)
          ? child
          : _UpgradePrompt(
              requiredTier: requiredTier,
              featureName: featureName,
            ),
    );
  }
}

class _UpgradePrompt extends StatelessWidget {
  const _UpgradePrompt({required this.requiredTier, this.featureName});

  final SubscriptionTier requiredTier;
  final String? featureName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      constraints: const BoxConstraints(minHeight: 96),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l10n.payGuardLockIconSemantic,
            child: Icon(
              Icons.lock_outline,
              size: 32,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (featureName != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              featureName!,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          Semantics(
            label: featureName != null
                ? l10n.payGuardUpgradeSemantics(
                    _tierLabel(l10n, requiredTier),
                    featureName!,
                  )
                : l10n.payGuardUpgrade,
            child: FilledButton(
              onPressed: () => context.push(AppRoutes.subscriptions),
              child: Text(l10n.payGuardUpgrade),
            ),
          ),
        ],
      ),
    );
  }

  String _tierLabel(AppLocalizations l10n, SubscriptionTier tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return l10n.payTierFree;
      case SubscriptionTier.premium:
        return l10n.payTierPremium;
      case SubscriptionTier.selfHost:
        return l10n.payTierSelfHost;
    }
  }
}
