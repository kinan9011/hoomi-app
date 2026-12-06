import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';
import 'tier_badge.dart';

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
          ? SubscriptionLockOverlay(isLoading: true, child: child)
          : const LoadingView(),

      // SECURITY FIX: Fail-closed. Do not return `child` on error.
      error: (error, stackTrace) => useOverlay
          ? SubscriptionLockOverlay(isError: true, child: child)
          : _InlineError(
              featureName: featureName,
              onRetry: () => ref
                  .read(subscriptionStatusNotifierProvider.notifier)
                  .refresh(),
            ),

      data: (status) {
        if (status.tier.hasAccess(requiredTier)) {
          return child;
        }

        return useOverlay
            ? SubscriptionLockOverlay(
                locked: true,
                onTap: () => context.push(Routes.billingRoot_),
                child: child,
              )
            : SubscriptionUpgradePrompt(
                requiredTier: requiredTier,
                featureName: featureName,
              );
      },
    );
  }
}

/// The standard block replacement (Best for full-page or large section blocks)
@visibleForTesting
class SubscriptionUpgradePrompt extends StatelessWidget {
  const SubscriptionUpgradePrompt({
    super.key,
    required this.requiredTier,
    this.featureName,
  });

  final SubscriptionTier requiredTier;
  final String? featureName;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return Center(
      // Constrain width for Desktop/Tablet displays
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: GlassCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Semantics(
                  label: l10n.payGuardLockIconSemantic,
                  excludeSemantics: true,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: g.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_outline,
                      size: 28,
                      color: g.accentText,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (featureName != null)
                Text(
                  featureName!,
                  style: hText(context, 17, weight: FontWeight.w800),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 4),
              Text(
                l10n.payGuardUpgradeBody,
                style: hText(context, 14.5, color: g.inkSoft, height: 1.35),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Semantics(
                label: featureName != null
                    ? l10n.payGuardUpgradeSemantics(
                        tierLabel(l10n, requiredTier),
                        featureName!,
                      )
                    : l10n.payGuardUpgrade,
                button: true,
                excludeSemantics: true,
                child: HButton(
                  icon: Icons.workspace_premium,
                  label: l10n.payGuardUpgrade,
                  full: true,
                  onPressed: () => context.push(Routes.billingRoot_),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The Overlay mode (Best for Grids, Lists, and small cards)
@visibleForTesting
class SubscriptionLockOverlay extends StatelessWidget {
  const SubscriptionLockOverlay({
    super.key,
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(g.radius),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          // The underlying child keeps its size, but must not be usable or
          // read out while gated: a null-onTap InkWell lets taps through.
          IgnorePointer(child: ExcludeSemantics(child: child)),

          // The blur effect
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
              child: ColoredBox(color: g.glassBase.withValues(alpha: 0.4)),
            ),
          ),

          // The overlay icon
          Positioned.fill(
            child: Semantics(
              button: onTap != null,
              label: isLoading
                  ? l10n.commonLoading
                  : isError
                  ? l10n.payGuardVerifyErrorGeneric
                  : l10n.payGuardLockIconSemantic,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: g.accentSoft,
                        shape: BoxShape.circle,
                        border: Border.all(color: g.hair),
                      ),
                      child: _buildIcon(g),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(HoomiGlass g) {
    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2, color: g.accent),
      );
    }
    if (isError) return Icon(Icons.error_outline, color: g.danger.fg);
    return Icon(Icons.lock, color: g.accentText);
  }
}

/// Graceful error handling for inline replacements
class _InlineError extends StatelessWidget {
  const _InlineError({this.featureName, required this.onRetry});
  final String? featureName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // HBanner drops Retry under the message when the row gets tight, so a
    // long translation at large text can't overflow.
    return HBanner(
      tone: HTone.danger,
      icon: Icons.error_outline,
      title: featureName == null
          ? l10n.payGuardVerifyErrorGeneric
          : l10n.payGuardVerifyError(featureName!),
      actionLabel: l10n.payPaywallRetry,
      onAction: onRetry,
      margin: EdgeInsets.zero,
    );
  }
}
