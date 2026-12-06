// `/wardrobe/calendar` — month calendar + plan create/update/delete (Phase
// 4, task 7). Composition reference: `lib/features/recipes/ui/
// meal_plan_calendar_screen.dart` (adapted, not copied — Wardrobe's
// `GET /calendar?month=YYYY-MM` returns one richer month payload per
// request instead of Recipes' flat date-range list, so this screen keys
// its provider family by `YYYY-MM` rather than a from/to range).
//
// The grid is `CalendarMonthGrid` (not table_calendar, which hides each
// cell's state from screen readers): each day reads as one node with its
// date, today/selected and planned/worn status. The first weekday comes from
// `MaterialLocalizations.firstDayOfWeekIndex`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../calendar/ui/widgets/calendar_month_grid.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_calendar_controller.dart';
import '../../models/wardrobe_planning_models.dart';
import 'widgets/wardrobe_calendar_day_sheet.dart';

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

  static WardrobeCalendarDay? _dayFor(
    WardrobeCalendarState state,
    DateTime day,
  ) => WardrobeCalendarDaySheet.dayFor(state, DateUtils.dateOnly(day));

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
                  CalendarMonthGrid(
                    month: _focusedDay,
                    selectedDay: _selectedDay ?? DateTime(1900),
                    eventCount: (day) => _dayFor(state, day) == null ? 0 : 1,
                    dotColors: (day) {
                      final match = _dayFor(state, day);
                      return [
                        if (match != null && match.plans.isNotEmpty)
                          plannedColor,
                        if (match != null && match.actuals.isNotEmpty)
                          wornColor,
                      ];
                    },
                    dayStatus: (day) {
                      final match = _dayFor(state, day);
                      if (match == null) return null;
                      final parts = [
                        if (match.plans.isNotEmpty)
                          l10n.wardrobeCalendarLegendPlanned,
                        if (match.actuals.isNotEmpty)
                          l10n.wardrobeCalendarLegendWorn,
                      ];
                      return parts.isEmpty ? null : parts.join(', ');
                    },
                    rowHeight: 52,
                    onDaySelected: (day) {
                      final date = DateUtils.dateOnly(day);
                      // A neighbouring month's day: show its month first so
                      // the day sheet reads the right payload.
                      if (date.month != _focusedDay.month ||
                          date.year != _focusedDay.year) {
                        _setFocusedMonth(date);
                      }
                      setState(() => _selectedDay = date);
                      _openDay(date);
                    },
                    onPreviousMonth: () => _setFocusedMonth(
                      DateTime(_focusedDay.year, _focusedDay.month - 1),
                    ),
                    onNextMonth: () => _setFocusedMonth(
                      DateTime(_focusedDay.year, _focusedDay.month + 1),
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
