import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../subscription_tracker/ui/widgets/billing_cycle_badge.dart';
import '../../models/calendar_event.dart';

/// Colour shared by an event's card dot, its month-grid marker and the
/// matching filter chip, so the chips double as the legend.
Color calendarEventColor(CalendarEvent event, HoomiColors colors) {
  return switch (event) {
    CalendarEventMaintenance(:final entry) when entry.completedDate != null =>
      colors.success,
    final CalendarEventMaintenance e when _isOverdue(e) => colors.danger,
    CalendarEventMaintenance() => colors.accent,
    CalendarEventSubscription() => colors.info,
    CalendarEventWardrobePlan() => colors.accentDeep,
  };
}

/// An open maintenance occurrence whose day is before today.
bool _isOverdue(CalendarEventMaintenance event) {
  final day = event.date ?? event.entry.scheduledDate;
  if (event.entry.completedDate != null || day == null) return false;
  return calendarDate(day).isBefore(localToday(DateTime.now()));
}

class CalendarEventCard extends StatelessWidget {
  const CalendarEventCard({super.key, required this.event, this.onTap});

  final CalendarEvent event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final accent = calendarEventColor(event, colors);

    final (
      String title,
      IconData icon,
      String subtitle,
      String status,
    ) = switch (event) {
      CalendarEventMaintenance(:final entry) => (
        entry.name,
        Icons.build_outlined,
        [
          entry.itemName ?? '',
          if (entry.completedDate == null && entry.recurringIntervalDays > 0)
            l10n.calendarRepeatsEveryDays(entry.recurringIntervalDays),
        ].where((s) => s.isNotEmpty).join(' · '),
        entry.completedDate != null
            ? l10n.calendarEventCompleted
            : _isOverdue(event as CalendarEventMaintenance)
            ? l10n.calendarEventOverdue
            : l10n.calendarEventScheduled,
      ),
      CalendarEventSubscription(:final subscription) => (
        subscription.name,
        Icons.autorenew,
        NumberFormat.simpleCurrency(
          name: subscription.currency,
          locale: locale,
        ).format(subscription.amount),
        subscriptionCycleLabel(l10n, subscription.billingCycle),
      ),
      CalendarEventWardrobePlan(:final plan) => (
        _firstNonBlank([plan.lookName, plan.note]) ??
            l10n.calendarWardrobePlanUntitled,
        Icons.checkroom_outlined,
        // The look name is the title; a note adds context under it.
        _firstNonBlank([plan.lookName]) != null
            ? (_firstNonBlank([plan.note]) ?? '')
            : '',
        l10n.calendarEventPlanned,
      ),
    };

    return Semantics(
      label: l10n.semanticsOpenCalendarEvent,
      button: true,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: accent),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                      if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.xs),
                      _StatusPill(label: status, color: accent),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String? _firstNonBlank(List<String?> values) {
    for (final value in values) {
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    return null;
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: colors.inkSoft),
          ),
        ),
      ],
    );
  }
}
