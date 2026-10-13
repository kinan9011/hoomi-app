import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';

/// Shared helpers for the meal-plan calendar, day sheet and range picker.
///
/// The backend stores `planned_date` as a plain `YYYY-MM-DD` string (no time,
/// no zone), so every conversion here works on calendar fields only. Never use
/// `toUtc()`, `toIso8601String()` or `add(Duration(days: n))` on these values:
/// the first two shift the day across midnight for users east/west of UTC and
/// the last one lands on 23:00 of the previous day across a DST change.

/// `YYYY-MM-DD` for the calendar day of [day] (local or UTC fields as given).
String mealPlanDateKey(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

/// Parses a backend `YYYY-MM-DD` into a local midnight [DateTime], or null.
DateTime? parseMealPlanDate(String raw) {
  final parts = raw.split('-');
  if (parts.length != 3) return null;
  final year = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final day = int.tryParse(parts[2]);
  if (year == null || month == null || day == null) return null;
  final parsed = DateTime(year, month, day);
  if (parsed.year != year || parsed.month != month || parsed.day != day) {
    return null;
  }
  return parsed;
}

/// Local midnight for the calendar day of [day]. Accepts the UTC dates that
/// table_calendar hands out and keeps their calendar fields.
DateTime mealPlanDay(DateTime day) => DateTime(day.year, day.month, day.day);

/// Shifts [day] by [days] calendar days without DST drift.
DateTime mealPlanShiftDays(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day + days);

/// Provider-family key `from,to` (inclusive) understood by
/// `mealPlanCalendarControllerProvider`.
String mealPlanRangeKey(DateTime from, DateTime to) =>
    '${mealPlanDateKey(from)},${mealPlanDateKey(to)}';

/// Locale-correct first day of the week (Sunday in en_US, Saturday in many
/// Arabic locales, Monday in de).
StartingDayOfWeek mealPlanStartingDayOfWeek(BuildContext context) {
  final index = MaterialLocalizations.of(context).firstDayOfWeekIndex;
  return StartingDayOfWeek.values[(index + 6) % 7];
}

/// Inclusive first/last day of the week containing [day].
DateTimeRange mealPlanWeekRange(DateTime day, StartingDayOfWeek start) {
  final startWeekday = start.index + 1; // monday = 1 … sunday = 7
  final diff = (day.weekday - startWeekday) % 7;
  final first = mealPlanShiftDays(day, -diff);
  return DateTimeRange(start: first, end: mealPlanShiftDays(first, 6));
}

/// Inclusive first/last day of the month containing [day].
DateTimeRange mealPlanMonthRange(DateTime day) => DateTimeRange(
  start: DateTime(day.year, day.month, 1),
  end: DateTime(day.year, day.month + 1, 0),
);

String mealSlotLabel(MealSlot slot, AppLocalizations l10n) => switch (slot) {
  MealSlot.breakfast => l10n.mealSlotBreakfast,
  MealSlot.lunch => l10n.mealSlotLunch,
  MealSlot.dinner => l10n.mealSlotDinner,
  MealSlot.snack => l10n.mealSlotSnack,
};

Color mealSlotColor(MealSlot slot, HoomiColors colors) => switch (slot) {
  MealSlot.breakfast => colors.info,
  MealSlot.lunch => colors.warning,
  MealSlot.dinner => colors.accent,
  MealSlot.snack => colors.inkMuted,
};

IconData mealSlotIcon(MealSlot slot) => switch (slot) {
  MealSlot.breakfast => Icons.free_breakfast_outlined,
  MealSlot.lunch => Icons.lunch_dining_outlined,
  MealSlot.dinner => Icons.dinner_dining_outlined,
  MealSlot.snack => Icons.cookie_outlined,
};

/// Entries ordered by date, then by meal slot (breakfast → snack).
List<MealPlanOut> sortMealPlanEntries(Iterable<MealPlanOut> entries) {
  final sorted = entries.toList();
  sorted.sort((a, b) {
    final byDate = a.plannedDate.compareTo(b.plannedDate);
    if (byDate != 0) return byDate;
    return a.mealSlot.index.compareTo(b.mealSlot.index);
  });
  return sorted;
}

/// Small coloured dot used for meal-slot markers and legends.
class MealSlotDot extends StatelessWidget {
  const MealSlotDot({super.key, required this.slot, this.size = 8});

  final MealSlot slot;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: mealSlotColor(slot, colors),
        shape: BoxShape.circle,
      ),
    );
  }
}
