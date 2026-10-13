import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/network/connectivity_service.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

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
  const CachedStalenessPill({super.key, required this.lastFetchedAtProvider});

  /// Provider that resolves to the cache row's `lastFetchedAt` (UTC),
  /// or null when no cache exists.
  final ProviderListenable<AsyncValue<DateTime?>> lastFetchedAtProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(onlineStatusProvider).valueOrNull ?? true;
    if (online) return const SizedBox.shrink();
    final ts = ref.watch(lastFetchedAtProvider).valueOrNull;
    if (ts == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final text = l10n.cachedDataAsOf(
      formatStaleness(ts, l10n: l10n, locale: locale),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Semantics(
          container: true,
          liveRegion: true,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.warning.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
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
                  // Wraps onto more lines at narrow widths / large text
                  // instead of overflowing the pill.
                  Flexible(
                    child: Text(
                      text,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "just now" / "5 minutes ago" / "3 hours ago", then a localized date.
@visibleForTesting
String formatStaleness(
  DateTime fetchedAt, {
  required AppLocalizations l10n,
  required String locale,
  DateTime? now,
}) {
  final diff = (now ?? DateTime.now()).toUtc().difference(fetchedAt.toUtc());
  if (diff.inMinutes < 1) return l10n.syncDiagnosticsJustNow;
  if (diff.inMinutes < 60) {
    return l10n.syncDiagnosticsMinutesAgo(diff.inMinutes);
  }
  if (diff.inHours < 24) return l10n.syncDiagnosticsHoursAgo(diff.inHours);
  return DateFormat.yMMMd(locale).format(fetchedAt.toLocal());
}
