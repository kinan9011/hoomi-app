import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/meal_plan_calendar_controller.dart';
import '../models/recipe_models.dart';
import 'widgets/meal_plan_date_range_picker.dart';
import 'widgets/meal_plan_day_sheet.dart';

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

  late DateTime _focusedDay;
  DateTime? _selectedDay;
  late String _rangeKey;

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _focusedDay = today;
    _rangeKey = _buildRangeKey(today);
  }

  String _buildRangeKey(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    String pad2(int value) => value.toString().padLeft(2, '0');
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
    MealSlot.snack => colors.inkMuted,
  };

  String _mealSlotLabel(MealSlot slot, AppLocalizations l10n) => switch (slot) {
    MealSlot.breakfast => l10n.mealSlotBreakfast,
    MealSlot.lunch => l10n.mealSlotLunch,
    MealSlot.dinner => l10n.mealSlotDinner,
    MealSlot.snack => l10n.mealSlotSnack,
  };

  void _setFocusedMonth(DateTime month) {
    final clamped = month.isBefore(_firstAvailableDay)
        ? _firstAvailableDay
        : month.isAfter(_lastAvailableDay)
        ? _lastAvailableDay
        : month;
    setState(() {
      _focusedDay = clamped;
      _rangeKey = _buildRangeKey(clamped);
    });
  }

  void _showToday() {
    final today = DateUtils.dateOnly(DateTime.now());
    setState(() {
      _focusedDay = today;
      _selectedDay = today;
      _rangeKey = _buildRangeKey(today);
    });
  }

  Future<void> _openDay(DateTime selected) {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      constraints: const BoxConstraints(maxWidth: 720),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) =>
          MealPlanDaySheet(selectedDate: selected, rangeKey: _rangeKey),
      routeSettings: RouteSettings(name: l10n.mealPlanDaySheetRouteName),
    );
  }

  void _retryCurrentMonth() {
    ref.invalidate(mealPlanCalendarControllerProvider(_rangeKey));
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

  Widget _buildCalendar(
    MealPlanCalendarState state,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    final materialLocalizations = MaterialLocalizations.of(context);
    final textDirection = Directionality.of(context);
    final previousIcon = textDirection == TextDirection.rtl
        ? Icons.chevron_right_rounded
        : Icons.chevron_left_rounded;
    final nextIcon = textDirection == TextDirection.rtl
        ? Icons.chevron_left_rounded
        : Icons.chevron_right_rounded;
    final monthLabel = materialLocalizations.formatMonthYear(_focusedDay);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(previousIcon),
                  tooltip: l10n.mealPlanPreviousMonth,
                  onPressed:
                      _focusedDay.year == _firstAvailableDay.year &&
                          _focusedDay.month == _firstAvailableDay.month
                      ? null
                      : () => _setFocusedMonth(
                          DateTime(_focusedDay.year, _focusedDay.month - 1),
                        ),
                ),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      monthLabel,
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(nextIcon),
                  tooltip: l10n.mealPlanNextMonth,
                  onPressed:
                      _focusedDay.year == _lastAvailableDay.year &&
                          _focusedDay.month == _lastAvailableDay.month
                      ? null
                      : () => _setFocusedMonth(
                          DateTime(_focusedDay.year, _focusedDay.month + 1),
                        ),
                ),
              ],
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: state.status == MealPlanCalendarStatus.loading
                  ? Semantics(
                      key: const ValueKey('meal-plan-loading'),
                      label: l10n.mealPlanLoading,
                      child: const LinearProgressIndicator(minHeight: 2),
                    )
                  : const SizedBox(
                      key: ValueKey('meal-plan-loaded'),
                      height: 2,
                    ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            TableCalendar<MealPlanOut>(
              firstDay: _firstAvailableDay,
              lastDay: _lastAvailableDay,
              focusedDay: _focusedDay,
              headerVisible: false,
              calendarFormat: CalendarFormat.month,
              startingDayOfWeek: StartingDayOfWeek.monday,
              rowHeight: 52,
              daysOfWeekHeight: 32,
              selectedDayPredicate: (day) =>
                  _selectedDay != null && isSameDay(_selectedDay, day),
              onDaySelected: (selected, focused) {
                setState(() {
                  _selectedDay = DateUtils.dateOnly(selected);
                  _focusedDay = focused;
                });
                _openDay(selected);
              },
              onPageChanged: _setFocusedMonth,
              eventLoader: (day) => state.byDate[_dateKey(day)] ?? const [],
              calendarBuilders: CalendarBuilders<MealPlanOut>(
                dowBuilder: (context, day) {
                  final materialLocalizations = MaterialLocalizations.of(
                    context,
                  );
                  final label =
                      materialLocalizations.narrowWeekdays[day.weekday % 7];
                  return Center(
                    child: Text(
                      label,
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
                markerBuilder: (context, day, events) {
                  if (events.isEmpty) return null;
                  final visibleEvents = events.take(3).toList(growable: false);
                  final hiddenCount = events.length - visibleEvents.length;
                  return PositionedDirectional(
                    bottom: 3,
                    start: 0,
                    end: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final event in visibleEvents)
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            decoration: BoxDecoration(
                              color: _mealSlotColor(event.mealSlot, colors),
                              shape: BoxShape.circle,
                            ),
                          ),
                        if (hiddenCount > 0)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(start: 2),
                            child: Text(
                              l10n.mealPlanMoreMealsShort(hiddenCount),
                              style: textTheme.labelSmall?.copyWith(
                                color: colors.inkSoft,
                                fontWeight: FontWeight.w700,
                              ),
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
                defaultTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.ink) ??
                    const TextStyle(),
                weekendTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.ink) ??
                    const TextStyle(),
                disabledTextStyle:
                    textTheme.bodyMedium?.copyWith(color: colors.inkMuted) ??
                    const TextStyle(),
                todayTextStyle:
                    textTheme.bodyMedium?.copyWith(
                      color: colors.accentInk,
                      fontWeight: FontWeight.w700,
                    ) ??
                    const TextStyle(),
                selectedTextStyle:
                    textTheme.bodyMedium?.copyWith(
                      color: colors.accentInk,
                      fontWeight: FontWeight.w700,
                    ) ??
                    const TextStyle(),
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
          ],
        ),
      ),
    );
  }

  Widget _buildPageHeader(
    TextTheme textTheme,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.mealPlanTitle,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.ink,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            l10n.mealPlanSubtitle,
            style: textTheme.bodyLarge?.copyWith(color: colors.inkSoft),
          ),
        ),
      ],
    );
    final todayButton = FilledButton.tonalIcon(
      onPressed: _showToday,
      icon: const Icon(Icons.today_outlined),
      label: Text(l10n.mealPlanToday),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textScaler = MediaQuery.textScalerOf(context);
        final stackHeader =
            constraints.maxWidth < 520 || textScaler.scale(1) > 1.3;
        if (stackHeader) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              titleBlock,
              const SizedBox(height: HoomiSpacing.md),
              todayButton,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: titleBlock),
            const SizedBox(width: HoomiSpacing.md),
            todayButton,
          ],
        );
      },
    );
  }

  Widget _buildLegend(
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return Semantics(
      container: true,
      label: l10n.mealPlanLegendTitle,
      child: Wrap(
        spacing: HoomiSpacing.md,
        runSpacing: HoomiSpacing.sm,
        children: [
          for (final slot in MealSlot.values)
            _LegendItem(
              color: _mealSlotColor(slot, colors),
              label: _mealSlotLabel(slot, l10n),
              textTheme: textTheme,
              textColor: colors.inkSoft,
            ),
        ],
      ),
    );
  }

  Widget _buildStatusPanel(
    MealPlanCalendarState state,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    if (state.status == MealPlanCalendarStatus.failure) {
      return _InlineStatusPanel(
        icon: Icons.cloud_off_outlined,
        iconColor: colors.danger,
        title: l10n.mealPlanLoadErrorTitle,
        body: l10n.mealPlanLoadErrorBody,
        actionLabel: l10n.mealPlanRetry,
        onAction: _retryCurrentMonth,
      );
    }

    if (state.status != MealPlanCalendarStatus.loading &&
        state.entries.isEmpty) {
      return _InlineStatusPanel(
        icon: Icons.event_available_outlined,
        iconColor: colors.accent,
        title: l10n.mealPlanNoMealsThisMonth,
        body: l10n.mealPlanNoMealsThisMonthBody,
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildCompactContent(
    MealPlanCalendarState state,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildCalendar(state, colors, textTheme, l10n),
        const SizedBox(height: HoomiSpacing.md),
        _buildLegend(colors, textTheme, l10n),
        if (state.status == MealPlanCalendarStatus.failure ||
            (state.status != MealPlanCalendarStatus.loading &&
                state.entries.isEmpty)) ...[
          const SizedBox(height: HoomiSpacing.lg),
          _buildStatusPanel(state, colors, textTheme, l10n),
        ],
        if (state.entries.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.xl),
          MealPlanDateRangePicker(
            key: ValueKey(_rangeKey),
            entries: state.entries,
          ),
        ],
      ],
    );
  }

  Widget _buildWideContent(
    MealPlanCalendarState state,
    HoomiColors colors,
    TextTheme textTheme,
    AppLocalizations l10n,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCalendar(state, colors, textTheme, l10n),
              const SizedBox(height: HoomiSpacing.md),
              _buildLegend(colors, textTheme, l10n),
            ],
          ),
        ),
        const SizedBox(width: HoomiSpacing.xl),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStatusPanel(state, colors, textTheme, l10n),
              if (state.status == MealPlanCalendarStatus.failure ||
                  (state.status != MealPlanCalendarStatus.loading &&
                      state.entries.isEmpty))
                const SizedBox(height: HoomiSpacing.md),
              if (state.entries.isNotEmpty)
                MealPlanDateRangePicker(
                  key: ValueKey(_rangeKey),
                  entries: state.entries,
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mealPlanCalendarControllerProvider(_rangeKey));
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final useWideLayout =
                width >= 840 && !_hasVerticalObstruction(mediaQuery);
            final horizontalPadding = width < 600
                ? HoomiSpacing.md
                : HoomiSpacing.xl;

            return CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverPadding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    horizontalPadding,
                    HoomiSpacing.lg,
                    horizontalPadding,
                    HoomiSpacing.lg,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: _buildPageHeader(textTheme, colors, l10n),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    horizontalPadding,
                    0,
                    horizontalPadding,
                    HoomiSpacing.xl,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: useWideLayout
                            ? _buildWideContent(state, colors, textTheme, l10n)
                            : _buildCompactContent(
                                state,
                                colors,
                                textTheme,
                                l10n,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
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
        Text(label, style: textTheme.labelMedium?.copyWith(color: textColor)),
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
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;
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
              icon: const Icon(Icons.refresh_rounded),
              label: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
