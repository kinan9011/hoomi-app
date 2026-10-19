import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/meal_plan_calendar_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/meal_plan_date_range_picker.dart';
import 'widgets/meal_plan_day_sheet.dart';
import 'widgets/meal_plan_shared.dart';

/// `/recipes/meal-plan` — month/week calendar, agenda of the visible range,
/// a day sheet to add/edit/remove meals, and bulk "add to shopping list".
///
/// Deeper page (manifest: show_drawer/show_back_button false), so it draws
/// its own AppBar and GoRouter supplies Back.
class MealPlanCalendarScreen extends ConsumerStatefulWidget {
  const MealPlanCalendarScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<MealPlanCalendarScreen> createState() =>
      _MealPlanCalendarScreenState();
}

class _MealPlanCalendarScreenState
    extends ConsumerState<MealPlanCalendarScreen> {
  static final DateTime _firstAvailableDay = DateTime(2020, 1, 1);
  static final DateTime _lastAvailableDay = DateTime(2030, 12, 31);
  static const double _wideBreakpoint = 840;

  late DateTime _focusedDay;
  DateTime? _selectedDay;
  CalendarFormat _format = CalendarFormat.month;

  /// Key of the range currently on screen; refreshed on every build.
  String _rangeKey = '';
  DateTimeRange? _visibleRange;

  @override
  void initState() {
    super.initState();
    _focusedDay = _today();
  }

  static DateTime _today() => mealPlanDay(DateTime.now());

  DateTime _clamp(DateTime day) {
    final d = mealPlanDay(day);
    if (d.isBefore(_firstAvailableDay)) return _firstAvailableDay;
    if (d.isAfter(_lastAvailableDay)) return _lastAvailableDay;
    return d;
  }

  DateTimeRange _rangeFor(DateTime focused, StartingDayOfWeek start) {
    return _format == CalendarFormat.week
        ? mealPlanWeekRange(focused, start)
        : mealPlanMonthRange(focused);
  }

  /// Range key whose provider holds [day]: the visible range when it
  /// contains the day, otherwise the day's month.
  String _rangeKeyFor(DateTime day) {
    final visible = _visibleRange;
    if (visible != null &&
        !day.isBefore(visible.start) &&
        !day.isAfter(visible.end)) {
      return _rangeKey;
    }
    final month = mealPlanMonthRange(day);
    return mealPlanRangeKey(month.start, month.end);
  }

  void _goToPage(int direction) {
    setState(() {
      _focusedDay = _clamp(
        _format == CalendarFormat.week
            ? mealPlanShiftDays(_focusedDay, 7 * direction)
            : DateTime(_focusedDay.year, _focusedDay.month + direction, 1),
      );
    });
  }

  void _showToday() {
    final today = _today();
    setState(() {
      _focusedDay = today;
      _selectedDay = today;
    });
  }

  void _toggleFormat() {
    setState(() {
      _format = _format == CalendarFormat.month
          ? CalendarFormat.week
          : CalendarFormat.month;
      // Collapse to the week of the selected day (or today) when it is in
      // the month on screen.
      final anchor = _selectedDay ?? _today();
      if (_format == CalendarFormat.week &&
          anchor.year == _focusedDay.year &&
          anchor.month == _focusedDay.month) {
        _focusedDay = anchor;
      }
    });
  }

  Future<void> _openDay(DateTime day) {
    final l10n = AppLocalizations.of(context)!;
    final date = mealPlanDay(day);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      constraints: const BoxConstraints(maxWidth: 720),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      routeSettings: RouteSettings(name: l10n.mealPlanDaySheetRouteName),
      builder: (sheetContext) => MealPlanDaySheet(
        selectedDate: date,
        rangeKey: _rangeKeyFor(date),
        onOpenRecipe: (recipeId) {
          Navigator.of(sheetContext).pop();
          _openRecipe(recipeId);
        },
      ),
    );
  }

  void _openSelectedOrToday() {
    final day = _selectedDay ?? _today();
    _openDay(day);
  }

  Future<void> _openRecipe(String recipeId) async {
    final key = _rangeKey;
    await context.push(Routes.recipesDetail_(id: recipeId));
    // The detail screen can add the recipe to the plan; pick that up.
    if (!mounted) return;
    ref.read(mealPlanCalendarControllerProvider(key).notifier).refresh();
  }

  bool _hasVerticalObstruction(MediaQueryData mediaQuery) {
    final windowWidth = mediaQuery.size.width;
    return mediaQuery.displayFeatures.any((feature) {
      final bounds = feature.bounds;
      return bounds.height > bounds.width &&
          bounds.left > 0 &&
          bounds.right < windowWidth;
    });
  }

  String _rangeTitle(DateTimeRange range, String locale) {
    if (_format == CalendarFormat.month) {
      return DateFormat.yMMMM(locale).format(range.start);
    }
    final sameYear = range.start.year == range.end.year;
    final start =
        (sameYear ? DateFormat.MMMd(locale) : DateFormat.yMMMd(locale)).format(
          range.start,
        );
    return '$start – ${DateFormat.yMMMd(locale).format(range.end)}';
  }

  @override
  Widget build(BuildContext context) {
    final startingDay = mealPlanStartingDayOfWeek(context);
    final range = _rangeFor(_focusedDay, startingDay);
    _visibleRange = range;
    _rangeKey = mealPlanRangeKey(range.start, range.end);

    final state = ref.watch(mealPlanCalendarControllerProvider(_rangeKey));
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.mealPlanTitle),
              actions: [
                IconButton(
                  tooltip: _format == CalendarFormat.month
                      ? l10n.mealPlanShowWeek
                      : l10n.mealPlanShowMonth,
                  icon: Icon(
                    _format == CalendarFormat.month
                        ? Icons.view_week_outlined
                        : Icons.calendar_view_month_outlined,
                  ),
                  onPressed: _toggleFormat,
                ),
                IconButton(
                  tooltip: l10n.mealPlanToday,
                  icon: const Icon(Icons.today_outlined),
                  onPressed: _showToday,
                ),
                const SizedBox(width: HoomiSpacing.xs),
              ],
            )
          : null,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'meal-plan-add',
        onPressed: _openSelectedOrToday,
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.mealPlanAddMeal),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final useWideLayout =
                width >= _wideBreakpoint &&
                !_hasVerticalObstruction(mediaQuery);
            final horizontalPadding = width < 600
                ? HoomiSpacing.md
                : HoomiSpacing.xl;

            final calendar = _buildCalendarCard(
              state,
              range,
              startingDay,
              colors,
              l10n,
            );
            final legend = _Legend(colors: colors);
            final status = _buildStatusPanel(state, colors, l10n);
            final agenda = state.entries.isEmpty
                ? null
                : _Agenda(
                    entries: state.entries,
                    onOpenDay: _openDay,
                    onOpenRecipe: _openRecipe,
                  );
            final bulk = state.entries.isEmpty
                ? null
                : MealPlanDateRangePicker(
                    key: ValueKey('meal-plan-bulk-$_rangeKey'),
                    initialRange: _bulkInitialRange(range),
                    visibleEntries: state.entries,
                  );

            final Widget content;
            if (useWideLayout) {
              content = Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        calendar,
                        const SizedBox(height: HoomiSpacing.md),
                        legend,
                        if (bulk != null) ...[
                          const SizedBox(height: HoomiSpacing.xl),
                          bulk,
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xl),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [?status, ?agenda],
                    ),
                  ),
                ],
              );
            } else {
              // A load failure leads the column: below a month grid it sits
              // under the fold, so the empty calendar reads as "no meals"
              // and Retry is out of reach.
              final failed = state.status == MealPlanCalendarStatus.failure;
              content = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (failed && status != null) ...[
                    status,
                    const SizedBox(height: HoomiSpacing.lg),
                  ],
                  calendar,
                  const SizedBox(height: HoomiSpacing.md),
                  legend,
                  if (!failed && status != null) ...[
                    const SizedBox(height: HoomiSpacing.lg),
                    status,
                  ],
                  if (agenda != null) ...[
                    const SizedBox(height: HoomiSpacing.lg),
                    agenda,
                  ],
                  if (bulk != null) ...[
                    const SizedBox(height: HoomiSpacing.xl),
                    bulk,
                  ],
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: () => ref
                  .read(mealPlanCalendarControllerProvider(_rangeKey).notifier)
                  .refresh(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverPadding(
                    // Bottom inset keeps the last card clear of the FAB.
                    padding: EdgeInsetsDirectional.fromSTEB(
                      horizontalPadding,
                      HoomiSpacing.md,
                      horizontalPadding,
                      HoomiSpacing.xl3 + HoomiSpacing.lg,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1180),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                l10n.mealPlanSubtitle,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.inkSoft,
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              content,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Shopping usually covers what is still ahead: start at today when the
  /// visible range includes it.
  DateTimeRange _bulkInitialRange(DateTimeRange range) {
    final today = _today();
    if (!today.isBefore(range.start) && !today.isAfter(range.end)) {
      return DateTimeRange(start: today, end: range.end);
    }
    return range;
  }

  Widget? _buildStatusPanel(
    MealPlanCalendarState state,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    if (state.status == MealPlanCalendarStatus.failure) {
      return _InlineStatusPanel(
        icon: Icons.cloud_off_outlined,
        iconColor: colors.danger,
        title: _format == CalendarFormat.month
            ? l10n.mealPlanLoadErrorTitle
            : l10n.mealPlanLoadErrorPeriod,
        body: l10n.mealPlanLoadErrorBody,
        actionIcon: Icons.refresh_rounded,
        actionLabel: l10n.mealPlanRetry,
        onAction: () => ref
            .read(mealPlanCalendarControllerProvider(_rangeKey).notifier)
            .retry(),
      );
    }
    if (state.status == MealPlanCalendarStatus.loading ||
        state.status == MealPlanCalendarStatus.initial ||
        state.entries.isNotEmpty) {
      return null;
    }
    return _InlineStatusPanel(
      icon: Icons.event_available_outlined,
      iconColor: colors.accent,
      title: _format == CalendarFormat.month
          ? l10n.mealPlanNoMealsThisMonth
          : l10n.mealPlanNoMealsThisWeek,
      body: l10n.mealPlanNoMealsThisMonthBody,
      actionIcon: Icons.add_rounded,
      actionLabel: l10n.mealPlanAddMeal,
      onAction: _openSelectedOrToday,
    );
  }

  Widget _buildCalendarCard(
    MealPlanCalendarState state,
    DateTimeRange range,
    StartingDayOfWeek startingDay,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final textScaler = MediaQuery.textScalerOf(context);
    final isWeek = _format == CalendarFormat.week;
    final canGoBack = range.start.isAfter(_firstAvailableDay);
    final canGoForward = range.end.isBefore(_lastAvailableDay);
    final today = _today();
    final isLoading =
        state.status == MealPlanCalendarStatus.loading || state.isRefreshing;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Column(
          children: [
            Row(
              children: [
                // Directional icon: flips automatically in RTL.
                IconButton(
                  icon: const Icon(Icons.chevron_left_rounded),
                  tooltip: isWeek
                      ? l10n.mealPlanPreviousWeek
                      : l10n.mealPlanPreviousMonth,
                  onPressed: canGoBack ? () => _goToPage(-1) : null,
                ),
                Expanded(
                  child: Semantics(
                    header: true,
                    liveRegion: true,
                    child: Text(
                      _rangeTitle(range, locale),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.ink,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right_rounded),
                  tooltip: isWeek
                      ? l10n.mealPlanNextWeek
                      : l10n.mealPlanNextMonth,
                  onPressed: canGoForward ? () => _goToPage(1) : null,
                ),
              ],
            ),
            SizedBox(
              height: 2,
              child: isLoading
                  ? Semantics(
                      label: l10n.mealPlanLoading,
                      child: const LinearProgressIndicator(minHeight: 2),
                    )
                  : null,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            TableCalendar<MealPlanOut>(
              locale: locale,
              firstDay: _firstAvailableDay,
              lastDay: _lastAvailableDay,
              focusedDay: _clamp(_focusedDay),
              currentDay: today,
              headerVisible: false,
              calendarFormat: _format,
              availableCalendarFormats: const {
                CalendarFormat.month: '',
                CalendarFormat.week: '',
              },
              // Vertical swipes must scroll the page, not toggle the format
              // (the AppBar button does that).
              availableGestures: AvailableGestures.horizontalSwipe,
              startingDayOfWeek: startingDay,
              rowHeight: math.max(52, textScaler.scale(16) + 36),
              daysOfWeekHeight: math.max(28, textScaler.scale(14) + 14),
              selectedDayPredicate: (day) =>
                  _selectedDay != null && isSameDay(_selectedDay, day),
              onDaySelected: (selected, focused) {
                final day = mealPlanDay(selected);
                setState(() {
                  _selectedDay = day;
                  _focusedDay = mealPlanDay(focused);
                });
                _openDay(day);
              },
              onPageChanged: (focused) =>
                  setState(() => _focusedDay = mealPlanDay(focused)),
              eventLoader: (day) =>
                  state.byDate[mealPlanDateKey(day)] ?? const [],
              calendarBuilders: CalendarBuilders<MealPlanOut>(
                dowBuilder: (context, day) {
                  final label = MaterialLocalizations.of(
                    context,
                  ).narrowWeekdays[day.weekday % 7];
                  return Semantics(
                    label: DateFormat.EEEE(locale).format(day),
                    excludeSemantics: true,
                    child: Center(
                      child: Text(
                        label,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.inkSoft,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
                markerBuilder: (context, day, events) =>
                    _buildMarkers(day, events, today, colors, l10n, textTheme),
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                cellMargin: const EdgeInsets.all(4),
                defaultTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.ink) ??
                    const TextStyle(),
                weekendTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.ink) ??
                    const TextStyle(),
                disabledTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.inkMuted) ??
                    const TextStyle(),
                // Today = ring, selected = filled; both stay distinguishable
                // when another day is selected.
                todayTextStyle:
                    textTheme.bodyMedium?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w800,
                    ) ??
                    const TextStyle(),
                todayDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.accent, width: 2),
                ),
                selectedTextStyle:
                    textTheme.bodyMedium?.copyWith(
                      color: colors.accentInk,
                      fontWeight: FontWeight.w800,
                    ) ??
                    const TextStyle(),
                selectedDecoration: BoxDecoration(
                  color: colors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Meal dots under the day number plus the screen-reader text that the
  /// day cell itself cannot carry (table_calendar excludes cell semantics).
  Widget? _buildMarkers(
    DateTime day,
    List<MealPlanOut> events,
    DateTime today,
    HoomiColors colors,
    AppLocalizations l10n,
    TextTheme textTheme,
  ) {
    final isToday = isSameDay(day, today);
    if (events.isEmpty && !isToday) return null;
    final parts = [
      if (isToday) l10n.mealPlanToday,
      if (events.isNotEmpty) l10n.mealPlanDayMealCount(events.length),
    ];
    final visibleEvents = events.take(3).toList(growable: false);
    final hiddenCount = events.length - visibleEvents.length;
    return PositionedDirectional(
      bottom: 3,
      start: 0,
      end: 0,
      child: Semantics(
        label: parts.join(', '),
        excludeSemantics: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final event in visibleEvents)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                child: MealSlotDot(slot: event.mealSlot, size: 6),
              ),
            if (hiddenCount > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 2),
                child: Text(
                  l10n.mealPlanMoreMealsShort(hiddenCount),
                  textScaler: TextScaler.noScaling,
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.inkSoft,
                    fontWeight: FontWeight.w700,
                    fontSize: 9,
                  ),
                ),
              ),
            if (events.isEmpty) const SizedBox(height: 6),
          ],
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
    return Semantics(
      container: true,
      label: l10n.mealPlanLegendTitle,
      child: Wrap(
        spacing: HoomiSpacing.md,
        runSpacing: HoomiSpacing.sm,
        children: [
          for (final slot in MealSlot.values)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MealSlotDot(slot: slot),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  mealSlotLabel(slot, l10n),
                  style: textTheme.labelMedium?.copyWith(color: colors.inkSoft),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Planned meals of the visible range, grouped by day (agenda view).
class _Agenda extends StatelessWidget {
  const _Agenda({
    required this.entries,
    required this.onOpenDay,
    required this.onOpenRecipe,
  });

  final List<MealPlanOut> entries;
  final ValueChanged<DateTime> onOpenDay;
  final ValueChanged<String> onOpenRecipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final dayFormat = DateFormat.MMMMEEEEd(locale);
    final todayKey = mealPlanDateKey(DateTime.now());

    final groups = <String, List<MealPlanOut>>{};
    for (final entry in sortMealPlanEntries(entries)) {
      groups.putIfAbsent(entry.plannedDate, () => []).add(entry);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.mealPlanPlannedMeals,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
        ),
        for (final MapEntry(key: dateKey, value: dayEntries) in groups.entries)
          Builder(
            builder: (context) {
              final date = parseMealPlanDate(dateKey);
              final isToday = dateKey == todayKey;
              return Padding(
                padding: const EdgeInsets.only(top: HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: Text(
                              date == null ? dateKey : dayFormat.format(date),
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: isToday ? colors.accent : colors.inkSoft,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        if (isToday)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.accentSoft,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              l10n.mealPlanToday,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        if (date != null)
                          IconButton(
                            tooltip: l10n.mealPlanAddMeal,
                            icon: const Icon(Icons.add_circle_outline_rounded),
                            color: colors.inkSoft,
                            onPressed: () => onOpenDay(date),
                          ),
                      ],
                    ),
                    for (final entry in dayEntries)
                      Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                        child: MealPlanEntryTile(
                          entry: entry,
                          onTap: () => onOpenRecipe(entry.recipeId),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}

class _InlineStatusPanel extends StatelessWidget {
  const _InlineStatusPanel({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
    this.actionIcon,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;
  final IconData? actionIcon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton.icon(
              onPressed: onAction,
              icon: Icon(actionIcon ?? Icons.refresh_rounded),
              label: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
