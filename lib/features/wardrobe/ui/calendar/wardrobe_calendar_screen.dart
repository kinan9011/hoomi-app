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
import 'package:intl/intl.dart' show DateFormat;
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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
    final locale = Localizations.localeOf(context).toString();
    return showGlassSheet<void>(
      context,
      title: DateFormat.yMMMMEEEEd(locale).format(date),
      builder: (_) => WardrobeCalendarDaySheet(
        date: date,
        monthKey: _monthKey,
        framed: true,
      ),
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
    final g = context.glass;
    final materialLocalizations = MaterialLocalizations.of(context);
    // matchTextDirection icons: Icon mirrors them in RTL, so no swap here.
    const previousIcon = Icons.chevron_left_rounded;
    const nextIcon = Icons.chevron_right_rounded;
    final monthLabel = materialLocalizations.formatMonthYear(_focusedDay);
    final startingDayOfWeek = wardrobeStartingDayOfWeek(context);
    final now = DateTime.now();
    final showingCurrentMonth =
        _focusedDay.year == now.year && _focusedDay.month == now.month;
    final failed =
        state.status == WardrobeCalendarLoadStatus.failure &&
        state.response == null;
    // Planned = the module's hue (calendar dot rule), worn = the ok tone.
    final plannedColor = HoomiColors.oklch(
      0.65,
      0.16,
      HoomiModule.wardrobe.hue,
    );
    final wornColor = g.ok.fg;

    Widget dot(Color color) => Container(
      width: 6,
      height: 6,
      margin: const EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            if (!showingCurrentMonth)
              HIconButton(
                icon: Icons.today_rounded,
                label: l10n.wardrobeCalendarTodayAction,
                onPressed: _goToToday,
              ),
            const ShellSearchButton(),
          ],
        ),
        onRefresh: controller.refresh,
        children: [
          BigTitle(
            title: l10n.wardrobeCalendarAction,
            module: HoomiModule.wardrobe,
          ),
          GlassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The month switcher stays visible when a month fails to
                // load, so the user can still move to another month.
                Row(
                  children: [
                    HIconButton(
                      icon: previousIcon,
                      label: l10n.wardrobeCalendarPreviousMonth,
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
                          style: hText(context, 18, weight: FontWeight.w800),
                        ),
                      ),
                    ),
                    HIconButton(
                      icon: nextIcon,
                      label: l10n.wardrobeCalendarNextMonth,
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
                  // A fixed-size grid: cap the text scale so day numbers
                  // stay inside their cells at 2x.
                  MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.3,
                    child: TableCalendar<WardrobeCalendarDay>(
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
                      daysOfWeekStyle: DaysOfWeekStyle(
                        weekdayStyle: hText(
                          context,
                          12,
                          weight: FontWeight.w700,
                          color: g.inkMuted,
                        ),
                        weekendStyle: hText(
                          context,
                          12,
                          weight: FontWeight.w700,
                          color: g.accentText,
                        ),
                      ),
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
                                if (hasPlan) dot(plannedColor),
                                if (hasActual) dot(wornColor),
                              ],
                            ),
                          );
                        },
                      ),
                      calendarStyle: CalendarStyle(
                        outsideDaysVisible: false,
                        cellMargin: const EdgeInsets.all(4),
                        defaultTextStyle: hText(
                          context,
                          15,
                          weight: FontWeight.w600,
                        ),
                        weekendTextStyle: hText(
                          context,
                          15,
                          weight: FontWeight.w600,
                        ),
                        todayTextStyle: hText(
                          context,
                          15,
                          weight: FontWeight.w800,
                        ),
                        todayDecoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: g.accent, width: 2),
                        ),
                        selectedTextStyle: hText(
                          context,
                          15,
                          weight: FontWeight.w800,
                          color: g.accentInk,
                        ),
                        selectedDecoration: BoxDecoration(
                          color: g.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Wrap(
            spacing: HoomiSpacing.md,
            runSpacing: HoomiSpacing.sm,
            children: [
              _LegendItem(
                color: plannedColor,
                label: l10n.wardrobeCalendarLegendPlanned,
              ),
              _LegendItem(
                color: wornColor,
                label: l10n.wardrobeCalendarLegendWorn,
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeCalendarHint,
            style: hText(context, 13.5, color: g.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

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
            style: hText(
              context,
              12.5,
              weight: FontWeight.w700,
              color: context.glass.inkSoft,
            ),
          ),
        ),
      ],
    );
  }
}
