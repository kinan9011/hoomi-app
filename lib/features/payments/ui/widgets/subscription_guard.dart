import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';

class SubscriptionGuard extends ConsumerWidget {
  const SubscriptionGuard({
    super.key,
    required this.requiredTier,
    required this.child,
    this.featureName,
    this.useOverlay = false,
  });

  final SubscriptionTier requiredTier;
  final Widget child;
  final String? featureName;

  /// Set to true when used inside GridViews, ListViews, or cards.
  /// It blurs the underlying child and overlays a lock, preserving layout size.
  final bool useOverlay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(subscriptionStatusNotifierProvider);

    return statusAsync.when(
      // Keep the child's footprint during loading to prevent layout shifts
      loading: () => useOverlay
          ? _BlurOverlay(child: child, isLoading: true)
          : const LoadingView(),

      // SECURITY FIX: Fail-closed. Do not return `child` on error.
      error: (error, stackTrace) => useOverlay
          ? _BlurOverlay(child: child, isError: true)
          : _InlineError(featureName: featureName),

      data: (status) {
        if (status.tier.hasAccess(requiredTier)) {
          return child;
        }

        return useOverlay
            ? _BlurOverlay(
                child: child,
                locked: true,
                onTap: () => context.push(Routes.billingRoot_),
              )
            : _UpgradePrompt(
                requiredTier: requiredTier,
                featureName: featureName,
              );
      },
    );
  }
}

/// The standard block replacement (Best for full-page or large section blocks)
class _UpgradePrompt extends StatelessWidget {
  const _UpgradePrompt({required this.requiredTier, this.featureName});

  final SubscriptionTier requiredTier;
  final String? featureName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Center(
      // Constrain width for Desktop/Tablet displays
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          minHeight: 96,
          maxWidth: 400, // Prevents infinite stretching on large screens
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withOpacity(0.5),
          ),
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
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (featureName != null)
              Text(
                featureName!,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: HoomiSpacing.xs),
            // Added conversational text for better UX
            Text(
              "Upgrade your plan to unlock this feature.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              label: featureName != null
                  ? l10n.payGuardUpgradeSemantics(
                      _tierLabel(l10n, requiredTier),
                      featureName!,
                    )
                  : l10n.payGuardUpgrade,
              child: FilledButton.icon(
                icon: const Icon(Icons.workspace_premium, size: 18),
                onPressed: () => context.push(Routes.billingRoot_),
                label: Text(l10n.payGuardUpgrade),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(
                    double.infinity,
                    48,
                  ), // Easier mobile tap target
                ),
              ),
            ),
          ],
        ),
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

/// The Overlay mode (Best for Grids, Lists, and small cards)
class _BlurOverlay extends StatelessWidget {
  const _BlurOverlay({
    required this.child,
    this.locked = false,
    this.isLoading = false,
    this.isError = false,
    this.onTap,
  });

  final Widget child;
  final bool locked;
  final bool isLoading;
  final bool isError;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          // The underlying child (allows Grid/List to size itself naturally)
          child,

          // The blur effect
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
              child: Container(
                color: theme.colorScheme.surface.withOpacity(0.4),
              ),
            ),
          ),

          // The overlay icon
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(HoomiSpacing.sm),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: _buildIcon(theme),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(ThemeData theme) {
    if (isLoading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    if (isError) {
      return Icon(Icons.error_outline, color: theme.colorScheme.error);
    }
    return Icon(Icons.lock, color: theme.colorScheme.primary);
  }
}

/// Graceful error handling for inline replacements
class _InlineError extends StatelessWidget {
  const _InlineError({this.featureName});
  final String? featureName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: theme.colorScheme.onErrorContainer),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              "Unable to verify access for ${featureName ?? 'this feature'}.",
              style: TextStyle(color: theme.colorScheme.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }
}
