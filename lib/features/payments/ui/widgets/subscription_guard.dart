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
          ? _BlurOverlay(isLoading: true, child: child)
          : const LoadingView(),

      // SECURITY FIX: Fail-closed. Do not return `child` on error.
      error: (error, stackTrace) => useOverlay
          ? _BlurOverlay(isError: true, child: child)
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
            ? _BlurOverlay(
                locked: true,
                onTap: () => context.push(Routes.billingRoot_),
                child: child,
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
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              label: l10n.payGuardLockIconSemantic,
              excludeSemantics: true,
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
            Text(
              l10n.payGuardUpgradeBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              label: featureName != null
                  ? l10n.payGuardUpgradeSemantics(
                      tierLabel(l10n, requiredTier),
                      featureName!,
                    )
                  : l10n.payGuardUpgrade,
              button: true,
              excludeSemantics: true,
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
    final l10n = AppLocalizations.of(context)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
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
              child: Container(
                color: theme.colorScheme.surface.withValues(alpha: 0.4),
              ),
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
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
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
  const _InlineError({this.featureName, required this.onRetry});
  final String? featureName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final onColor = theme.colorScheme.onErrorContainer;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      // Retry sits under the message: beside it, a long translation at
      // large text overflowed the row.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, color: onColor),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  featureName == null
                      ? l10n.payGuardVerifyErrorGeneric
                      : l10n.payGuardVerifyError(featureName!),
                  style: TextStyle(color: onColor),
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(foregroundColor: onColor),
              child: Text(l10n.payPaywallRetry),
            ),
          ),
        ],
      ),
    );
  }
}
