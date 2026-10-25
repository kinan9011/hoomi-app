import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/time/hoomi_clock.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Month grid (`hoomi-screens3.jsx:51-67`) whose day cells are one
/// screen-reader node each: "Monday, 13 October 2026, today, 2 events", a
/// button, with selected state. (table_calendar wraps every cell in its own
/// date-only label with `excludeSemantics`, so today/selected/event count
/// could not be read.)
///
/// Selected day = accent fill, today = accent ring, up to 3 event dots plus
/// "+N". Days of the neighbouring months are shown muted and are
/// selectable; a horizontal swipe calls [onPreviousMonth] / [onNextMonth].
class CalendarMonthGrid extends StatelessWidget {
  const CalendarMonthGrid({
    super.key,
    required this.month,
    required this.selectedDay,
    required this.eventCount,
    required this.onDaySelected,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.dotColors,
    this.dayStatus,
    this.rowHeight = 46,
  });

  /// Any day of the month to show.
  final DateTime month;
  final DateTime selectedDay;
  final int Function(DateTime day) eventCount;
  final ValueChanged<DateTime> onDaySelected;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  /// One colour per event of the day, in order; the first 3 are drawn.
  final List<Color> Function(DateTime day)? dotColors;

  /// Spoken status of a day ("Planned, Worn"); replaces the "N events" part
  /// of the day's label when it returns non-null.
  final String? Function(DateTime day)? dayStatus;
  final double rowHeight;

  static const maxDots = 3;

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

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v.abs() < 200) return;
        // Swiping towards the reading direction's start shows the next month.
        final next = rtl ? v > 0 : v < 0;
        next ? onNextMonth() : onPreviousMonth();
      },
      // Fixed-height cells: day numbers stop growing at 1.3x text.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Weekday initials: each cell already says its weekday.
            ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: Text(
                          DateFormat.E(locale).format(dayAt(i)),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: hText(
                            context,
                            12.5,
                            weight: FontWeight.w700,
                            color: context.glass.inkMuted,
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
                          key: ValueKey(_cellKey(dayAt(w * 7 + d))),
                          day: dayAt(w * 7 + d),
                          month: month,
                          selected: DateUtils.isSameDay(
                            selectedDay,
                            dayAt(w * 7 + d),
                          ),
                          count: eventCount(dayAt(w * 7 + d)),
                          dots: dotColors?.call(dayAt(w * 7 + d)) ?? const [],
                          status: dayStatus?.call(dayAt(w * 7 + d)),
                          onTap: onDaySelected,
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  static String _cellKey(DateTime d) =>
      'calendarDay-${d.year}-${d.month}-${d.day}';
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    super.key,
    required this.day,
    required this.month,
    required this.selected,
    required this.count,
    required this.dots,
    required this.onTap,
    this.status,
  });

  final DateTime day;
  final DateTime month;
  final bool selected;
  final int count;
  final List<Color> dots;
  final ValueChanged<DateTime> onTap;
  final String? status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final g = context.glass;
    final today = DateUtils.isSameDay(day, HoomiClock.now());
    final outside = day.month != month.month || day.year != month.year;
    final radius = BorderRadius.circular(math.min(g.radius * 0.6, 14));

    final label = [
      '${DateFormat.EEEE(locale).format(day)}, '
          '${DateFormat.yMMMMd(locale).format(day)}',
      if (today) material.currentDateLabel,
      if (status != null)
        status!
      else if (count > 0)
        l10n.calendarEventCount(count),
    ].join(', ');

    final fg = selected
        ? g.accentInk
        : outside
        ? g.inkMuted.withValues(alpha: 0.6)
        : g.ink;
    final shown = dots.take(CalendarMonthGrid.maxDots).toList();
    final extra = count - shown.length;

    // The whole cell is the hit area (≥ 44 on phones); the drawn day sits
    // 2 px inside it so neighbours don't touch.
    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: label,
      onTap: () => onTap(day),
      excludeSemantics: true,
      child: InkWell(
        onTap: () => onTap(day),
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: BoxDecoration(
              color: selected ? g.accent : null,
              borderRadius: radius,
              border: today && !selected
                  ? Border.all(color: g.accent, width: 2)
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${day.day}',
                  maxLines: 1,
                  style: hText(
                    context,
                    15,
                    weight: FontWeight.w700,
                    color: fg,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 3),
                SizedBox(
                  height: 9,
                  child: FittedBox(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final (i, color) in shown.indexed) ...[
                          if (i > 0) const SizedBox(width: 3),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: selected ? g.accentInk : color,
                              shape: BoxShape.circle,
                            ),
                            child: const SizedBox.square(dimension: 6),
                          ),
                        ],
                        if (extra > 0) ...[
                          const SizedBox(width: 2),
                          Text(
                            l10n.calendarMoreEvents(extra),
                            style: TextStyle(
                              fontSize: 9,
                              height: 1,
                              fontWeight: FontWeight.w800,
                              color: selected ? g.accentInk : g.inkSoft,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
