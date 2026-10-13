import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Month grid whose day cells are one screen-reader node each: "Monday,
/// 13 October 2026, today, 2 events", a button, with selected state.
/// (table_calendar wraps every cell in its own date-only label with
/// `excludeSemantics`, so today/selected/event count could not be read.)
///
/// Days of the neighbouring months are shown muted and are selectable; a
/// horizontal swipe calls [onPreviousMonth] / [onNextMonth].
class CalendarMonthGrid extends StatelessWidget {
  const CalendarMonthGrid({
    super.key,
    required this.month,
    required this.selectedDay,
    required this.eventCount,
    required this.onDaySelected,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.markers,
    this.rowHeight = 48,
  });

  /// Any day of the month to show.
  final DateTime month;
  final DateTime selectedDay;
  final int Function(DateTime day) eventCount;
  final ValueChanged<DateTime> onDaySelected;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  /// Decoration under the day number (event dots); not read aloud.
  final Widget? Function(DateTime day)? markers;
  final double rowHeight;

  /// Days of the previous month before the 1st.
  static int leadingDays(DateTime month, int firstDayOfWeekIndex) {
    final first = DateTime(month.year, month.month);
    // DateTime.weekday: Mon=1..Sun=7; firstDayOfWeekIndex: Sun=0..Sat=6.
    return (first.weekday % 7 - firstDayOfWeekIndex + 7) % 7;
  }

  @override
  Widget build(BuildContext context) {
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final lead = leadingDays(month, material.firstDayOfWeekIndex);
    // Calendar arithmetic on Y/M/D, never Durations (DST days are 23/25h).
    DateTime dayAt(int index) =>
        DateTime(month.year, month.month, 1 - lead + index);
    final weeks =
        (lead + DateUtils.getDaysInMonth(month.year, month.month) + 6) ~/ 7;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v.abs() < 200) return;
        // Swiping towards the reading direction's start shows the next month.
        final next = rtl ? v > 0 : v < 0;
        next ? onNextMonth() : onPreviousMonth();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Weekday initials: each cell already says its weekday.
          ExcludeSemantics(
            child: SizedBox(
              height: 28,
              child: Row(
                children: [
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: Center(
                        child: Text(
                          DateFormat.E(locale).format(dayAt(i)),
                          style: textTheme.labelSmall!.copyWith(
                            color: _isWeekend(dayAt(i))
                                ? colors.inkMuted
                                : colors.inkSoft,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          for (var w = 0; w < weeks; w++)
            SizedBox(
              height: rowHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var d = 0; d < 7; d++)
                    Expanded(
                      child: _DayCell(
                        day: dayAt(w * 7 + d),
                        month: month,
                        selected: DateUtils.isSameDay(
                          selectedDay,
                          dayAt(w * 7 + d),
                        ),
                        eventCount: eventCount,
                        markers: markers,
                        onTap: onDaySelected,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

bool _isWeekend(DateTime day) =>
    day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.month,
    required this.selected,
    required this.eventCount,
    required this.markers,
    required this.onTap,
  });

  final DateTime day;
  final DateTime month;
  final bool selected;
  final int Function(DateTime day) eventCount;
  final Widget? Function(DateTime day)? markers;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final today = DateUtils.isSameDay(day, DateTime.now());
    final outside = day.month != month.month || day.year != month.year;
    final count = eventCount(day);

    final label = [
      '${DateFormat.EEEE(locale).format(day)}, '
          '${DateFormat.yMMMMd(locale).format(day)}',
      if (today) material.currentDateLabel,
      if (count > 0) l10n.calendarEventCount(count),
    ].join(', ');

    final base = textTheme.bodyMedium!;
    final TextStyle style;
    final BoxDecoration? decoration;
    if (selected) {
      style = base.copyWith(
        color: colors.accentInk,
        fontWeight: FontWeight.w700,
      );
      decoration = BoxDecoration(color: colors.accent, shape: BoxShape.circle);
    } else if (today) {
      style = base.copyWith(color: colors.accent, fontWeight: FontWeight.w700);
      // A ring, so today and the selection stay distinct.
      decoration = BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colors.accent, width: 1.5),
      );
    } else {
      style = base.copyWith(
        color: outside
            ? colors.inkMuted.withValues(alpha: 0.6)
            : _isWeekend(day)
            ? colors.inkSoft
            : colors.ink,
      );
      decoration = null;
    }

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: label,
      onTap: () => onTap(day),
      excludeSemantics: true,
      child: InkResponse(
        onTap: () => onTap(day),
        radius: 22,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: decoration,
              child: Text('${day.day}', style: style),
            ),
            ?markers?.call(day),
          ],
        ),
      ),
    );
  }
}
