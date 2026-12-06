import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/models/utilities_models.dart';
import '../ui/widgets/dashboard_module_card.dart';
import 'utilities_dashboard_states.dart';

class WidgetIngestionHealth extends StatelessWidget {
  const WidgetIngestionHealth({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DashboardModuleCard(
      icon: Icons.health_and_safety_outlined,
      title: l10n.utilitiesWidgetHealthTitle,
      child: UtilitiesDashboardAsync(
        builder: (rows) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: HoomiSpacing.xs),
              _HealthRow(meter: rows[i].meter),
            ],
          ],
        ),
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final lastReadingAt = meter.lastReadingAt;
    final stale =
        lastReadingAt == null ||
        DateTime.now().difference(lastReadingAt) > const Duration(hours: 24);
    final formatted = lastReadingAt == null
        ? l10n.utilitiesNever
        : DateFormat.yMMMd(
            Localizations.localeOf(context).toLanguageTag(),
          ).add_jm().format(lastReadingAt.toLocal());

    return Material(
      color: colors.surfaceAlt,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // A stale meter is fixed from its detail screen (add a reading).
        onTap: () => context.push(Routes.meterDetail_(id: meter.id)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meter.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    UtilitiesStatusChip(
                      label: stale
                          ? l10n.utilitiesWidgetStale
                          : l10n.utilitiesWidgetFresh,
                      color: stale ? colors.warning : colors.success,
                    ),
                    Text(
                      l10n.dashboardUtilitiesLastReading(formatted),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
