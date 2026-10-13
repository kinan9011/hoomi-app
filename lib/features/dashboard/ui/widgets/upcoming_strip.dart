import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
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
    final calendarEnabled = ref.watch(
      enabledModulesProvider.select((m) => m.contains(HoomiModule.calendar.id)),
    );

    // A quiet section: nothing while loading or on error, since it sits
    // above the module sections and shouldn't compete for attention — it
    // simply appears once data is in.
    final events = async.valueOrNull;
    if (events == null) return const SizedBox.shrink();
    if (events.isEmpty && !calendarEnabled) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Same header as every other section; its action ellipsizes, so a
        // long "Calendar" translation can't squeeze the title to a sliver.
        SectionHeader(
          label: l10n.dashboardUpcomingTitle,
          actionLabel: calendarEnabled
              ? l10n.dashboardUpcomingViewCalendar
              : null,
          onAction: calendarEnabled ? () => context.go(Routes.calendar_) : null,
        ),
        if (events.isEmpty)
          Text(
            l10n.dashboardUpcomingEmpty,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
          )
        else
          // Not a fixed-height ListView: chips grow with the text scale
          // instead of overflowing. The list is at most a week of events.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < events.length; i++) ...[
                    if (i > 0) const SizedBox(width: HoomiSpacing.sm),
                    _UpcomingChip(event: events[i], colors: colors),
                  ],
                ],
              ),
            ),
          ),
      ],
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
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final radius = BorderRadius.circular(HoomiSpacing.radiusMd);
    final dateLabel = upcomingDateLabel(
      AppLocalizations.of(context)!,
      Localizations.localeOf(context).toLanguageTag(),
      event.date,
      DateTime.now(),
    );

    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          color: colors.surfaceAlt,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: colors.hairlineSoft),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.push(event.route),
            child: Container(
              // Wider at large text so titles keep a few words per line.
              width: 148 * textScale.clamp(1.0, 1.6),
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(event.icon, size: 18, color: colors.accent),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    dateLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.inkMuted,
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

/// "Today" / "Tomorrow", else a short weekday + date ("Tue, Jun 10").
@visibleForTesting
String upcomingDateLabel(
  AppLocalizations l10n,
  String locale,
  DateTime date,
  DateTime now,
) {
  final day = DateTime(date.year, date.month, date.day);
  final today = DateTime(now.year, now.month, now.day);
  // round(): a DST day is 23 or 25 hours long.
  final days = (day.difference(today).inHours / 24).round();
  if (days == 0) return l10n.dashboardUpcomingToday;
  if (days == 1) return l10n.dashboardUpcomingTomorrow;
  return DateFormat.MMMEd(locale).format(date);
}
