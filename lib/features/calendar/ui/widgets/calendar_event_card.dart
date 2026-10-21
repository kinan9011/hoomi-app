import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/time/hoomi_clock.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../subscription_tracker/ui/widgets/billing_cycle_badge.dart';
import '../../models/calendar_event.dart';

/// The app an event comes from.
HoomiModule calendarEventModule(CalendarEvent event) => switch (event) {
  CalendarEventMaintenance() => HoomiModule.maintenance,
  CalendarEventSubscription() => HoomiModule.subscriptionTracker,
  CalendarEventWardrobePlan() => HoomiModule.wardrobe,
};

/// Dot colour of [module] on the month grid and its legend chip.
Color calendarModuleDotColor(HoomiModule module) =>
    HoomiColors.oklch(0.65, 0.16, module.hue);

/// An open maintenance occurrence whose day is before today.
bool _isOverdue(CalendarEventMaintenance event) {
  final day = event.date ?? event.entry.scheduledDate;
  if (event.entry.completedDate != null || day == null) return false;
  return calendarDate(day).isBefore(localToday(HoomiClock.now()));
}

/// Day-list row (`hoomi-screens3.jsx:73`): module tile, title, status
/// ("Overdue" in danger), details, chevron. Sits in a [GlassList].
class CalendarEventCard extends StatelessWidget {
  const CalendarEventCard({
    super.key,
    required this.event,
    this.onTap,
    this.divider = false,
  });

  final CalendarEvent event;
  final VoidCallback? onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final (
      String title,
      String details,
      String status,
      Color statusColor,
    ) = switch (event) {
      final CalendarEventMaintenance e => (
        e.entry.name,
        [
          e.entry.itemName ?? '',
          if (e.entry.completedDate == null &&
              e.entry.recurringIntervalDays > 0)
            l10n.calendarRepeatsEveryDays(e.entry.recurringIntervalDays),
        ].where((s) => s.isNotEmpty).join(' · '),
        e.entry.completedDate != null
            ? l10n.calendarEventCompleted
            : _isOverdue(e)
            ? l10n.calendarEventOverdue
            : l10n.calendarEventScheduled,
        e.entry.completedDate != null
            ? g.ok.fg
            : _isOverdue(e)
            ? g.danger.fg
            : g.inkSoft,
      ),
      CalendarEventSubscription(:final subscription) => (
        subscription.name,
        NumberFormat.simpleCurrency(
          name: subscription.currency,
          locale: locale,
        ).format(subscription.amount),
        subscriptionCycleLabel(l10n, subscription.billingCycle),
        g.inkSoft,
      ),
      CalendarEventWardrobePlan(:final plan) => (
        _firstNonBlank([plan.lookName, plan.note]) ??
            l10n.calendarWardrobePlanUntitled,
        // The look name is the title; a note adds context under it.
        _firstNonBlank([plan.lookName]) != null
            ? (_firstNonBlank([plan.note]) ?? '')
            : '',
        l10n.calendarEventPlanned,
        g.inkSoft,
      ),
    };

    final module = calendarEventModule(event);
    return Semantics(
      // The tile shows the app only as an icon; say it. A line break (not a
      // Latin comma) separates the parts in every language.
      label: [
        l10n.semanticsOpenCalendarEvent,
        module.shortLabel(l10n),
      ].join('\n'),
      button: true,
      child: HRow(
        divider: divider,
        onTap: onTap,
        leading: ModIcon.module(module, size: 42),
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              status,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(
                context,
                14,
                weight: statusColor == g.inkSoft
                    ? FontWeight.w500
                    : FontWeight.w700,
                color: statusColor,
              ),
            ),
            if (details.isNotEmpty)
              Text(details, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
        trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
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
