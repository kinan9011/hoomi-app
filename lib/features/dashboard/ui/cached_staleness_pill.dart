import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';

/// Persistent staleness marker shown above cached data when the device is
/// offline.
///
/// Phase 162 / OFFREAD-06: hidden when online (no staleness to disclose)
/// or when no cache exists. Otherwise renders "Showing cached data — as
/// of {timestamp}" using the `warning` palette.
///
/// Designed to sit at the top of a `SliverToBoxAdapter` so it does not
/// shift the layout when toggled. Reusable for both dashboard and
/// reports screens.
class CachedStalenessPill extends ConsumerWidget {
  const CachedStalenessPill({
    super.key,
    required this.lastFetchedAtProvider,
  });

  /// Provider that resolves to the cache row's `lastFetchedAt` (UTC),
  /// or null when no cache exists.
  final ProviderListenable<AsyncValue<DateTime?>> lastFetchedAtProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(onlineStatusProvider).valueOrNull ?? true;
    if (online) return const SizedBox.shrink();
    final ts = ref.watch(lastFetchedAtProvider).valueOrNull;
    if (ts == null) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: colors.warning.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                size: 14,
                color: colors.warning,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                l10n.cachedDataAsOf(_formatTimestamp(ts)),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colors.warning,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime t) {
    final now = DateTime.now().toUtc();
    final diff = now.difference(t.toUtc());
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 1) return 'yesterday';
    return '${t.year.toString().padLeft(4, '0')}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';
  }
}
