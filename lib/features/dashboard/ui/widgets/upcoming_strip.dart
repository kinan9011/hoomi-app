import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../_shared/providers.dart';
import '../../data/dashboard_upcoming_provider.dart';

/// Horizontal strip of the next 7 days' due dates across every enabled
/// module (maintenance, subscriptions, wardrobe plans, meal plans).
class UpcomingStrip extends ConsumerWidget {
  const UpcomingStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final async = ref.watch(dashboardUpcomingProvider);
    final calendarEnabled = ref
        .watch(enabledModulesProvider)
        .contains(HoomiModule.calendar.id);

    return async.when(
      // A quiet section: no header/skeleton while loading or on error, since
      // it sits above the module sections and shouldn't compete for
      // attention — it simply appears once data is in.
      loading: () => const SizedBox.shrink(),
      error: (e, st) => const SizedBox.shrink(),
      data: (events) {
        if (events.isEmpty && !calendarEnabled) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.dashboardUpcomingTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (calendarEnabled)
                    TextButton(
                      onPressed: () => context.push(Routes.calendar_),
                      child: Text(l10n.dashboardUpcomingViewCalendar),
                    ),
                ],
              ),
              if (events.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Text(
                    l10n.dashboardUpcomingEmpty,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
                  ),
                )
              else
                SizedBox(
                  height: 76,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: events.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: HoomiSpacing.sm),
                    itemBuilder: (context, index) =>
                        _UpcomingChip(event: events[index], colors: colors),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _UpcomingChip extends StatelessWidget {
  const _UpcomingChip({required this.event, required this.colors});

  final UpcomingEvent event;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateLabel = DateFormat.MMMd(
      Localizations.localeOf(context).toString(),
    ).format(event.date);

    return InkWell(
      onTap: () => context.push(event.route),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(event.icon, size: 18, color: colors.accent),
            Text(
              event.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              dateLabel,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
