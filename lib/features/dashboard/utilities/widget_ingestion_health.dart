import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/data/utilities_repository.dart';
import '../../utilities/models/utilities_models.dart';

class WidgetIngestionHealth extends ConsumerWidget {
  const WidgetIngestionHealth({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_ingestionMetersProvider);
    return _HealthCard(
      title: l10n.utilitiesWidgetHealthTitle,
      child: async.when(
        loading: () => const SizedBox(height: 120, child: LoadingView()),
        error: (error, _) => ErrorView(
          message: l10n.utilitiesErrorState,
          onRetry: () => ref.invalidate(_ingestionMetersProvider),
          retryLabel: l10n.retry,
        ),
        data: (meters) => meters.isEmpty
            ? Text(l10n.utilitiesEmptyHeading)
            : Column(
                children: [
                  for (var i = 0; i < meters.length; i++) ...[
                    _HealthRow(meter: meters[i]),
                    if (i != meters.length - 1)
                      const SizedBox(height: HoomiSpacing.xs),
                  ],
                ],
              ),
      ),
    );
  }
}

final _ingestionMetersProvider = FutureProvider.autoDispose<List<MeterOut>>((
  ref,
) async {
  final repo = ref.watch(utilitiesRepositoryProvider);
  return repo.fetchMeters();
});

class _HealthCard extends StatelessWidget {
  const _HealthCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.health_and_safety_outlined,
                color: colors.accent,
                size: 20,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _HealthRow extends StatelessWidget {
  const _HealthRow({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final lastReadingAt = meter.lastReadingAt;
    final stale =
        lastReadingAt == null ||
        DateTime.now().difference(lastReadingAt) > const Duration(hours: 24);
    final color = stale ? colors.warning : colors.success;
    final label = stale ? l10n.utilitiesWidgetStale : l10n.utilitiesWidgetFresh;
    final formatted = lastReadingAt == null
        ? l10n.utilitiesNever
        : DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).add_jm().format(lastReadingAt.toLocal());

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meter.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      l10n.utilitiesWidgetLastReading,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    Text(
                      ': $formatted',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.xs,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
