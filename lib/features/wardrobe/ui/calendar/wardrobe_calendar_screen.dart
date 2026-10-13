// `/wardrobe/calendar` — month calendar + plan create/update/delete (Phase
// 4, task 7). Composition reference: `lib/features/recipes/ui/
// meal_plan_calendar_screen.dart` (adapted, not copied — Wardrobe's
// `GET /calendar?month=YYYY-MM` returns one richer month payload per
// request instead of Recipes' flat date-range list, so this screen keys
// its provider family by `YYYY-MM` rather than a from/to range).
//
// Locale-first day of week: unlike the Recipes calendar (hardcoded
// Monday), this screen derives `StartingDayOfWeek` from
// `MaterialLocalizations.firstDayOfWeekIndex`, which is locale-correct
// (0=Sunday..6=Saturday) and RTL-safe out of the box via table_calendar's
// own directionality handling.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_calendar_controller.dart';
import '../../models/wardrobe_planning_models.dart';
import 'widgets/wardrobe_calendar_day_sheet.dart';

StartingDayOfWeek wardrobeStartingDayOfWeek(BuildContext context) {
  final index = MaterialLocalizations.of(context).firstDayOfWeekIndex;
  return StartingDayOfWeek.values[(index + 6) % 7];
}

String wardrobeMonthKey(DateTime month) =>
    '${month.year.toString().padLeft(4, '0')}-${month.month.toString().padLeft(2, '0')}';

class WardrobeCalendarScreen extends ConsumerStatefulWidget {
  const WardrobeCalendarScreen({super.key});

  @override
  ConsumerState<WardrobeCalendarScreen> createState() =>
      _WardrobeCalendarScreenState();
}

class _WardrobeCalendarScreenState
    extends ConsumerState<WardrobeCalendarScreen> {
  static final DateTime _firstAvailableDay = DateTime(2020, 1, 1);
  static final DateTime _lastAvailableDay = DateTime(2035, 12, 31);

  late DateTime _focusedDay;
  DateTime? _selectedDay;
  late String _monthKey;

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _focusedDay = today;
    _monthKey = wardrobeMonthKey(today);
  }

  void _setFocusedMonth(DateTime month) {
    final clamped = month.isBefore(_firstAvailableDay)
        ? _firstAvailableDay
        : month.isAfter(_lastAvailableDay)
        ? _lastAvailableDay
        : month;
    setState(() {
      _focusedDay = clamped;
      _monthKey = wardrobeMonthKey(clamped);
    });
  }

  Future<void> _openDay(DateTime date) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => WardrobeCalendarDaySheet(date: date, monthKey: _monthKey),
    );
  }

  void _goToToday() {
    final today = DateUtils.dateOnly(DateTime.now());
    _setFocusedMonth(today);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeCalendarControllerProvider(_monthKey));
    final controller = ref.read(
      wardrobeCalendarControllerProvider(_monthKey).notifier,
    );
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final materialLocalizations = MaterialLocalizations.of(context);
    final textDirection = Directionality.of(context);
    final previousIcon = textDirection == TextDirection.rtl
        ? Icons.chevron_right_rounded
        : Icons.chevron_left_rounded;
    final nextIcon = textDirection == TextDirection.rtl
        ? Icons.chevron_left_rounded
        : Icons.chevron_right_rounded;
    final monthLabel = materialLocalizations.formatMonthYear(_focusedDay);
    final startingDayOfWeek = wardrobeStartingDayOfWeek(context);
    final now = DateTime.now();
    final showingCurrentMonth =
        _focusedDay.year == now.year && _focusedDay.month == now.month;
    final failed =
        state.status == WardrobeCalendarLoadStatus.failure &&
        state.response == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeCalendarAction),
        actions: [
          if (!showingCurrentMonth)
            IconButton(
              tooltip: l10n.wardrobeCalendarTodayAction,
              icon: const Icon(Icons.today_outlined),
              onPressed: _goToToday,
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                // The month switcher stays visible when a month fails to load,
                // so the user can still move to another month.
                Row(
                  children: [
                    IconButton(
                      icon: Icon(previousIcon),
                      tooltip: l10n.wardrobeCalendarPreviousMonth,
                      onPressed: () => _setFocusedMonth(
                        DateTime(_focusedDay.year, _focusedDay.month - 1),
                      ),
                    ),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          monthLabel,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(nextIcon),
                      tooltip: l10n.wardrobeCalendarNextMonth,
                      onPressed: () => _setFocusedMonth(
                        DateTime(_focusedDay.year, _focusedDay.month + 1),
                      ),
                    ),
                  ],
                ),
                if (state.status == WardrobeCalendarLoadStatus.loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                if (failed)
                  ErrorView(
                    message: l10n.wardrobeCalendarLoadError,
                    retryLabel: l10n.retry,
                    onRetry: controller.retry,
                  )
                else
                  TableCalendar<WardrobeCalendarDay>(
                    firstDay: _firstAvailableDay,
                    lastDay: _lastAvailableDay,
                    focusedDay: _focusedDay,
                    headerVisible: false,
                    calendarFormat: CalendarFormat.month,
                    startingDayOfWeek: startingDayOfWeek,
                    locale: Localizations.localeOf(context).toString(),
                    rowHeight: 52,
                    daysOfWeekHeight: 32,
                    selectedDayPredicate: (day) =>
                        _selectedDay != null && isSameDay(_selectedDay, day),
                    onDaySelected: (selected, focused) {
                      setState(() {
                        _selectedDay = DateUtils.dateOnly(selected);
                        _focusedDay = focused;
                      });
                      _openDay(_selectedDay!);
                    },
                    onPageChanged: _setFocusedMonth,
                    eventLoader: (day) {
                      final match = WardrobeCalendarDaySheet.dayFor(
                        state,
                        DateUtils.dateOnly(day),
                      );
                      return match == null ? const [] : [match];
                    },
                    calendarBuilders: CalendarBuilders<WardrobeCalendarDay>(
                      markerBuilder: (context, date, events) {
                        if (events.isEmpty) return null;
                        final day = events.first;
                        final hasPlan = day.plans.isNotEmpty;
                        final hasActual = day.actuals.isNotEmpty;
                        if (!hasPlan && !hasActual) return null;
                        return PositionedDirectional(
                          bottom: 3,
                          start: 0,
                          end: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (hasPlan)
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.accent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              if (hasActual)
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.success,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                    calendarStyle: CalendarStyle(
                      outsideDaysVisible: false,
                      cellMargin: const EdgeInsets.all(4),
                      todayDecoration: BoxDecoration(
                        color: colors.accent,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: colors.accentDeep,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.md),
                _Legend(colors: colors),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.wardrobeCalendarHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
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

class _Legend extends StatelessWidget {
  const _Legend({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return Wrap(
      spacing: HoomiSpacing.md,
      runSpacing: HoomiSpacing.sm,
      children: [
        _LegendItem(
          color: colors.accent,
          label: l10n.wardrobeCalendarLegendPlanned,
          textTheme: textTheme,
          textColor: colors.inkSoft,
        ),
        _LegendItem(
          color: colors.success,
          label: l10n.wardrobeCalendarLegendWorn,
          textTheme: textTheme,
          textColor: colors.inkSoft,
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    required this.textTheme,
    required this.textColor,
  });

  final Color color;
  final String label;
  final TextTheme textTheme;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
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
            style: textTheme.labelMedium?.copyWith(color: textColor),
          ),
        ),
      ],
    );
  }
}
