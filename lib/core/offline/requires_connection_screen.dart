import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../network/connectivity_service.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

/// Centered offline-state widget shown by `payments`, `subscription_tracker`,
/// and `admin` when the device is offline.
///
/// Single source of truth for the "requires connection" affordance across
/// the three online-only modules. Only the icon varies — copy is shared.
///
/// Phase 162 / ROLLOUT-03.
class RequiresConnectionScreen extends StatelessWidget {
  const RequiresConnectionScreen({
    super.key,
    this.icon = Icons.cloud_off,
    this.onRetry,
  });

  final IconData icon;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 64, color: colors.inkSoft),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.requiresConnectionTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.requiresConnectionBody,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.inkSoft,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.lg),
                FilledButton(
                  onPressed: onRetry,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: colors.accentInk,
                  ),
                  child: Text(
                    l10n.requiresConnectionRetry,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Wraps an online-only screen body and renders `RequiresConnectionScreen`
/// instead while the device is offline.
///
/// Loading state (`AsyncValue.loading`) is treated as "online" so the real
/// screen renders immediately and the network call resolves naturally — we
/// don't want a flash of the offline screen before connectivity is known.
class OfflineGuard extends ConsumerWidget {
  const OfflineGuard({
    super.key,
    required this.child,
    this.icon = Icons.cloud_off,
    this.onRetry,
  });

  final Widget child;
  final IconData icon;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(onlineStatusProvider).valueOrNull ?? true;
    if (online) return child;
    return RequiresConnectionScreen(icon: icon, onRetry: onRetry);
  }
}
