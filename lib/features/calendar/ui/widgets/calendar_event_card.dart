import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/calendar_event.dart';

class CalendarEventCard extends StatelessWidget {
  const CalendarEventCard({super.key, required this.event, this.onTap});

  final CalendarEvent event;
  final VoidCallback? onTap;

  Color _dotColor(HoomiColors colors) {
    if (event is CalendarEventMaintenance) {
      final entry = (event as CalendarEventMaintenance).entry;
      if (entry.completedDate != null) {
        return colors.inkMuted;
      } else if (entry.scheduledDate != null &&
          entry.scheduledDate!.isBefore(DateTime.now())) {
        return colors.danger;
      }
      return colors.accent;
    } else if (event is CalendarEventSubscription) {
      return colors.primary;
    } else if (event is CalendarEventWardrobePlan) {
      return colors.accentDeep;
    }
    return colors.inkMuted;
  }

  String _statusLabel() {
    if (event is CalendarEventMaintenance) {
      final entry = (event as CalendarEventMaintenance).entry;
      if (entry.completedDate != null) {
        return 'Completed';
      } else if (entry.scheduledDate != null &&
          entry.scheduledDate!.isBefore(DateTime.now())) {
        return 'Overdue';
      }
      return 'Scheduled';
    } else if (event is CalendarEventSubscription) {
      final sub = (event as CalendarEventSubscription).subscription;
      return sub.billingCycle.toUpperCase();
    } else if (event is CalendarEventWardrobePlan) {
      return 'Planned';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    String title = '';
    String subtitleIcon = '';
    String subtitleText = '';
    String dateText = '';

    if (event is CalendarEventMaintenance) {
      final entry = (event as CalendarEventMaintenance).entry;
      title = entry.name;
      subtitleIcon = 'inventory';
      subtitleText = entry.itemName ?? entry.itemId;

      final displayDate = entry.completedDate ?? entry.scheduledDate;
      dateText = displayDate != null
          ? DateFormat('MMM d, y').format(displayDate)
          : '';
    } else if (event is CalendarEventSubscription) {
      final sub = (event as CalendarEventSubscription).subscription;
      title = sub.name;
      subtitleIcon = 'payment';
      final f = NumberFormat.simpleCurrency(name: sub.currency, locale: locale);
      subtitleText = f.format(sub.amount);

      dateText = DateFormat('MMM d, y').format(sub.nextBilling);
    } else if (event is CalendarEventWardrobePlan) {
      final wardrobeEvent = event as CalendarEventWardrobePlan;
      title = wardrobeEvent.plan.lookName ?? wardrobeEvent.plan.note ?? '';
      subtitleIcon = 'wardrobe';
      subtitleText = 'Wardrobe';
      dateText = DateFormat('MMM d, y').format(wardrobeEvent.date);
    }

    return Semantics(
      label: l10n.semanticsOpenCalendarEvent,
      button: true,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InkWell(
          onTap: () => onTap?.call(),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row 1: title + dot + status label
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _dotColor(colors),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      _statusLabel(),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                // Row 2: subtitle + date
                Row(
                  children: [
                    Icon(
                      switch (subtitleIcon) {
                        'inventory' => Icons.inventory_2_outlined,
                        'wardrobe' => Icons.checkroom_outlined,
                        _ => Icons.payment_outlined,
                      },
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Flexible(
                      child: Text(
                        subtitleText,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      dateText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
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
