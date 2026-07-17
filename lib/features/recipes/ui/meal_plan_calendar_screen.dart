import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../data/meal_plan_calendar_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/meal_plan_date_range_picker.dart';
import 'widgets/meal_plan_day_sheet.dart';

class MealPlanCalendarScreen extends ConsumerStatefulWidget {
  const MealPlanCalendarScreen({super.key});

  @override
  ConsumerState<MealPlanCalendarScreen> createState() =>
      _MealPlanCalendarScreenState();
}

class _MealPlanCalendarScreenState
    extends ConsumerState<MealPlanCalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late String _rangeKey;

  @override
  void initState() {
    super.initState();
    _rangeKey = _buildRangeKey(DateTime.now());
  }

  String _buildRangeKey(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    String pad2(int n) => n.toString().padLeft(2, '0');
    return '${firstDay.year}-${pad2(firstDay.month)}-01,'
        '${lastDay.year}-${pad2(lastDay.month)}-${pad2(lastDay.day)}';
  }

  String _dateKey(DateTime day) =>
      '${day.year}-${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  Color _mealSlotColor(MealSlot slot, HoomiColors colors) => switch (slot) {
    MealSlot.breakfast => colors.info,
    MealSlot.lunch => colors.warning,
    MealSlot.dinner => colors.accent,
    _ => colors.inkMuted,
  };

  void _onDayTap(DateTime selected) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: MealPlanDaySheet(selectedDate: selected, rangeKey: _rangeKey),
      ),
    );
  }

  Widget _calendar(
    MealPlanCalendarState state,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    return TableCalendar<MealPlanOut>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      calendarFormat: CalendarFormat.month,
      selectedDayPredicate: (day) =>
          _selectedDay != null && isSameDay(_selectedDay!, day),
      onDaySelected: (selected, focused) {
        setState(() {
          _selectedDay = selected;
          _focusedDay = focused;
        });
        _onDayTap(selected);
      },
      onPageChanged: (focusedDay) {
        setState(() {
          _focusedDay = focusedDay;
          _rangeKey = _buildRangeKey(focusedDay);
        });
      },
      eventLoader: (day) {
        final key = _dateKey(day);
        return state.byDate[key] ?? const [];
      },
      calendarBuilders: CalendarBuilders<MealPlanOut>(
        markerBuilder: (context, day, events) {
          if (events.isEmpty) return null;
          return Positioned(
            bottom: 4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: events.map((e) {
                final dotColor = _mealSlotColor(e.mealSlot, colors);
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: textTheme.titleMedium!,
        leftChevronIcon: Icon(Icons.chevron_left, color: colors.ink),
        rightChevronIcon: Icon(Icons.chevron_right, color: colors.ink),
      ),
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        todayDecoration: BoxDecoration(
          color: colors.accent,
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: colors.accent.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mealPlanCalendarControllerProvider(_rangeKey));
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today_outlined),
            tooltip: 'Today',
            onPressed: () => setState(() {
              _focusedDay = DateTime.now();
              _selectedDay = DateTime.now();
              _rangeKey = _buildRangeKey(DateTime.now());
            }),
          ),
        ],
      ),
      body: Column(
        children: [
          if (state.status == MealPlanCalendarStatus.loading)
            Stack(
              alignment: Alignment.topCenter,
              children: [
                _calendar(state, colors, textTheme),
                const Positioned(top: 8, child: CircularProgressIndicator()),
              ],
            )
          else
            _calendar(state, colors, textTheme),
          if (state.status == MealPlanCalendarStatus.failure)
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                'Could not load meal plan.',
                style: textTheme.bodyMedium?.copyWith(color: colors.danger),
              ),
            ),
          if (state.entries.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: MealPlanDateRangePicker(entries: state.entries),
            ),
        ],
      ),
    );
  }
}
