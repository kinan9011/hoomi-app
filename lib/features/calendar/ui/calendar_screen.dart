import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:table_calendar/table_calendar.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../data/calendar_controller.dart';
import '../models/calendar_event.dart';
import 'widgets/calendar_event_card.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  // table_calendar needs fixed bounds; keep them well clear of "now" so the
  // calendar doesn't stop working in a few years.
  static final DateTime _firstDay = DateTime.utc(DateTime.now().year - 10);
  static final DateTime _lastDay = DateTime.utc(DateTime.now().year + 11, 1, 0);

  late DateTime _focusedDay;
  late DateTime _selectedDay;
  bool _isListMode = false;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateUtils.dateOnly(DateTime.now());
    _selectedDay = _focusedDay;
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadFocusedMonth());
  }

  CalendarController get _controller =>
      ref.read(calendarControllerProvider.notifier);

  void _loadFocusedMonth() {
    if (!mounted) return;
    _controller.loadMonth(
      _focusedDay,
      usableModules: ref.read(usableModulesProvider),
    );
  }

  Future<void> _refresh() => _controller.loadMonth(
    _focusedDay,
    usableModules: ref.read(usableModulesProvider),
    force: true,
  );

  void _showMonth(DateTime month) {
    final clamped = month.isBefore(_firstDay)
        ? _firstDay
        : month.isAfter(_lastDay)
        ? _lastDay
        : month;
    setState(() {
      _focusedDay = DateUtils.dateOnly(clamped);
      // Keep the day list in step with the visible month.
      if (_selectedDay.year != clamped.year ||
          _selectedDay.month != clamped.month) {
        _selectedDay = _isCurrentMonth(clamped)
            ? DateUtils.dateOnly(DateTime.now())
            : DateTime(clamped.year, clamped.month);
      }
    });
    _loadFocusedMonth();
  }

  void _goToToday() {
    final today = DateUtils.dateOnly(DateTime.now());
    _showMonth(today);
    setState(() => _selectedDay = today);
  }

  static bool _isCurrentMonth(DateTime month) {
    final now = DateTime.now();
    return month.year == now.year && month.month == now.month;
  }

  /// Filters for the sources the user can actually see; "All" only when
  /// there is more than one.
  List<CalendarFilter> _availableFilters(Set<String> usableModules) {
    final sources = [
      if (usableModules.contains(HoomiModule.maintenance.id))
        CalendarFilter.maintenance,
      if (usableModules.contains(HoomiModule.subscriptionTracker.id))
        CalendarFilter.subscriptions,
      if (usableModules.contains(HoomiModule.wardrobe.id))
        CalendarFilter.wardrobe,
    ];
    return sources.length > 1 ? [CalendarFilter.all, ...sources] : sources;
  }

  void _openEvent(CalendarEvent event) {
    // push, not go: Back should return to this day in the calendar.
    switch (event) {
      case CalendarEventMaintenance(:final entry):
        context.push(Routes.itemsDetail_(id: entry.itemId));
      case CalendarEventSubscription(:final subscription):
        context.push(Routes.subscriptionTrackerDetail_(id: subscription.id));
      case CalendarEventWardrobePlan():
        context.push(Routes.wardrobeCalendar_);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final calState = ref.watch(calendarControllerProvider);
    final usableModules = ref.watch(usableModulesProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // A collection switch rebuilds the controller back to `initial`; enabling
    // or disabling a module changes which sources the month needs.
    ref.listen(calendarControllerProvider, (_, next) {
      if (next.status == CalendarLoadStatus.initial) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _loadFocusedMonth(),
        );
      }
    });
    ref.listen(usableModulesProvider, (prev, next) {
      if (prev != null && !setEquals(prev, next)) {
        _controller.reload(usableModules: next);
      }
    });

    final filters = _availableFilters(usableModules);
    // A filter whose module was switched off falls back to everything.
    final effectiveState = filters.contains(calState.filter)
        ? calState
        : calState.copyWith(filter: CalendarFilter.all);

    final monthLoaded = calState.isMonthLoaded(_focusedDay);
    final waiting =
        calState.status == CalendarLoadStatus.initial ||
        calState.status == CalendarLoadStatus.loading;
    final showSpinner = waiting && calState.eventsByDay.isEmpty;
    final showFullError =
        calState.status == CalendarLoadStatus.failure &&
        calState.eventsByDay.isEmpty;
    final showMonthError =
        calState.status == CalendarLoadStatus.failure && !showFullError;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.calendarModule),
        actions: [
          if (!_isCurrentMonth(_focusedDay) ||
              !DateUtils.isSameDay(_selectedDay, DateTime.now()))
            IconButton(
              tooltip: l10n.calendarGoToToday,
              icon: const Icon(Icons.today_outlined),
              onPressed: _goToToday,
            ),
          IconButton(
            tooltip: _isListMode
                ? l10n.calendarSwitchToMonthView
                : l10n.calendarSwitchToListView,
            icon: Icon(
              _isListMode
                  ? Icons.calendar_month_outlined
                  : Icons.view_agenda_outlined,
            ),
            onPressed: () => setState(() => _isListMode = !_isListMode),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (filters.length > 1)
                  SliverToBoxAdapter(
                    child: _FilterBar(
                      filters: filters,
                      selected: effectiveState.filter,
                      onSelected: _controller.setFilter,
                    ),
                  ),
                SliverToBoxAdapter(
                  child: _MonthHeader(
                    month: _focusedDay,
                    onPrevious: () => _showMonth(
                      DateTime(_focusedDay.year, _focusedDay.month - 1),
                    ),
                    onNext: () => _showMonth(
                      DateTime(_focusedDay.year, _focusedDay.month + 1),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 2,
                    child: waiting && !showSpinner
                        ? LinearProgressIndicator(
                            minHeight: 2,
                            color: colors.accent,
                          )
                        : null,
                  ),
                ),
                if (showMonthError)
                  SliverToBoxAdapter(
                    child: _MonthErrorBanner(
                      message: l10n.calendarMonthLoadError(
                        MaterialLocalizations.of(
                          context,
                        ).formatMonthYear(_focusedDay),
                      ),
                      retryLabel: l10n.calendarRetry,
                      onRetry: _refresh,
                    ),
                  ),
                if (showSpinner)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoadingView(semanticsLabel: l10n.calendarLoading),
                  )
                else if (showFullError)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorView(
                      message: l10n.calendarLoadError,
                      retryLabel: l10n.calendarRetry,
                      onRetry: _refresh,
                    ),
                  )
                else if (_isListMode)
                  ..._buildMonthList(context, effectiveState, monthLoaded)
                else ...[
                  SliverToBoxAdapter(
                    child: _buildCalendar(context, effectiveState, colors),
                  ),
                  ..._buildDayList(context, effectiveState, monthLoaded),
                ],
                const SliverToBoxAdapter(
                  child: SizedBox(height: HoomiSpacing.lg),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar(
    BuildContext context,
    CalendarState calState,
    HoomiColors colors,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final firstDayIndex = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    return TableCalendar<CalendarEvent>(
      firstDay: _firstDay,
      lastDay: _lastDay,
      focusedDay: _focusedDay,
      locale: Localizations.localeOf(context).toString(),
      startingDayOfWeek: StartingDayOfWeek.values[(firstDayIndex + 6) % 7],
      calendarFormat: CalendarFormat.month,
      // The month header above replaces table_calendar's own (its title was
      // an unlabeled sub-48dp tap target), and works for the list view too.
      headerVisible: false,
      // Vertical swipes scroll the page instead of fighting the calendar.
      availableGestures: AvailableGestures.horizontalSwipe,
      rowHeight: 48,
      daysOfWeekHeight: 28,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: (selected, _) {
        final day = DateUtils.dateOnly(selected);
        setState(() => _selectedDay = day);
        // A greyed day from the neighbouring month opens that month.
        if (day.month != _focusedDay.month || day.year != _focusedDay.year) {
          _showMonth(day);
        }
      },
      onPageChanged: _showMonth,
      eventLoader: calState.eventsForDay,
      calendarBuilders: CalendarBuilders<CalendarEvent>(
        markerBuilder: (context, day, events) =>
            _markers(context, events, colors),
      ),
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: textTheme.labelSmall!.copyWith(color: colors.inkSoft),
        weekendStyle: textTheme.labelSmall!.copyWith(color: colors.inkMuted),
      ),
      calendarStyle: CalendarStyle(
        // Visible (muted) rather than blank: blank cells were still
        // tappable, unlabeled targets for screen readers.
        outsideTextStyle: textTheme.bodyMedium!.copyWith(
          color: colors.inkMuted.withValues(alpha: 0.6),
        ),
        markersMaxCount: 3,
        defaultTextStyle: textTheme.bodyMedium!.copyWith(color: colors.ink),
        weekendTextStyle: textTheme.bodyMedium!.copyWith(color: colors.inkSoft),
        // Today is a ring and the selection is filled, so both stay visible
        // when they're different days.
        todayDecoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: colors.accent, width: 1.5),
        ),
        todayTextStyle: textTheme.bodyMedium!.copyWith(
          color: colors.accent,
          fontWeight: FontWeight.w700,
        ),
        selectedDecoration: BoxDecoration(
          color: colors.accent,
          shape: BoxShape.circle,
        ),
        selectedTextStyle: textTheme.bodyMedium!.copyWith(
          color: colors.accentInk,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget? _markers(
    BuildContext context,
    List<CalendarEvent> events,
    HoomiColors colors,
  ) {
    if (events.isEmpty) return null;
    final dotColors = <Color>{
      for (final event in events) calendarEventColor(event, colors),
    }.take(3);
    return PositionedDirectional(
      bottom: 4,
      start: 0,
      end: 0,
      // The day cell's own label is the date; this adds the count.
      child: Semantics(
        label: AppLocalizations.of(context)!.calendarEventCount(events.length),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final color in dotColors)
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDayList(
    BuildContext context,
    CalendarState calState,
    bool monthLoaded,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final dateLabel = DateFormat.yMMMMEEEEd(
      Localizations.localeOf(context).toString(),
    ).format(_selectedDay);
    final events = calState.eventsForDay(_selectedDay);
    final monthEmpty = calState.eventDaysInMonth(_focusedDay).isEmpty;

    final Widget body;
    if (events.isNotEmpty) {
      return [
        _sectionHeader(context, l10n.calendarEventsForDay(dateLabel)),
        _eventList(events),
      ];
    } else if (monthEmpty && monthLoaded) {
      body = EmptyStateView(
        icon: Icons.event_available_outlined,
        title: l10n.calendarEmptyTitle,
        subtitle: l10n.calendarEmptyBody,
      );
    } else if (monthEmpty && !monthLoaded) {
      // Still loading this month, or it failed (banner above).
      body = const SizedBox.shrink();
    } else {
      body = Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Text(
          l10n.calendarNoDayEvents(dateLabel),
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
        ),
      );
    }
    return [
      if (!(monthEmpty && monthLoaded))
        _sectionHeader(context, l10n.calendarEventsForDay(dateLabel)),
      SliverToBoxAdapter(child: body),
    ];
  }

  List<Widget> _buildMonthList(
    BuildContext context,
    CalendarState calState,
    bool monthLoaded,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final days = calState.eventDaysInMonth(_focusedDay);
    if (days.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: monthLoaded
              ? EmptyStateView(
                  icon: Icons.event_available_outlined,
                  title: l10n.calendarEmptyTitle,
                  subtitle: l10n.calendarEmptyBody,
                )
              : const SizedBox.shrink(),
        ),
      ];
    }
    final dayFormat = DateFormat.MMMMEEEEd(
      Localizations.localeOf(context).toString(),
    );
    return [
      for (final day in days) ...[
        _sectionHeader(context, dayFormat.format(day)),
        _eventList(calState.eventsForDay(day)),
      ],
    ];
  }

  Widget _sectionHeader(BuildContext context, String text) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      sliver: SliverToBoxAdapter(
        child: Semantics(
          header: true,
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: colors.inkSoft,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _eventList(List<CalendarEvent> events) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      sliver: SliverList.separated(
        itemCount: events.length,
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, index) {
          final event = events[index];
          return CalendarEventCard(
            event: event,
            onTap: () => _openEvent(event),
          );
        },
      ),
    );
  }
}

/// Filter chips that wrap onto a second line when needed. Each chip sizes to
/// its label, so long German/Arabic labels never get squeezed into one letter
/// per line (the old four-way SegmentedButton did exactly that on phones).
/// The coloured dots match the month-grid markers, so the chips are also the
/// legend.
class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  final List<CalendarFilter> filters;
  final CalendarFilter selected;
  final ValueChanged<CalendarFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        0,
      ),
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.xs,
        children: [
          for (final filter in filters)
            ChoiceChip(
              label: Text(switch (filter) {
                CalendarFilter.all => l10n.calendarFilterAll,
                CalendarFilter.maintenance => l10n.calendarFilterMaintenance,
                CalendarFilter.subscriptions =>
                  l10n.calendarFilterSubscriptions,
                CalendarFilter.wardrobe => l10n.calendarFilterWardrobe,
              }, maxLines: 1),
              avatar: switch (filter) {
                CalendarFilter.all => null,
                CalendarFilter.maintenance => _dot(colors.accent),
                CalendarFilter.subscriptions => _dot(colors.info),
                CalendarFilter.wardrobe => _dot(colors.accentDeep),
              },
              showCheckmark: false,
              selected: filter == selected,
              onSelected: (_) => onSelected(filter),
            ),
        ],
      ),
    );
  }

  static Widget _dot(Color color) => Center(
    child: Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
  );
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({
    required this.month,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Icons.chevron_left/right are not auto-mirrored, so flip them in RTL.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xs),
      child: Row(
        children: [
          IconButton(
            icon: Icon(rtl ? Icons.chevron_right : Icons.chevron_left),
            tooltip: l10n.calendarPreviousMonth,
            onPressed: onPrevious,
          ),
          Expanded(
            child: Semantics(
              header: true,
              liveRegion: true,
              child: Text(
                MaterialLocalizations.of(context).formatMonthYear(month),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          IconButton(
            icon: Icon(rtl ? Icons.chevron_left : Icons.chevron_right),
            tooltip: l10n.calendarNextMonth,
            onPressed: onNext,
          ),
        ],
      ),
    );
  }
}

class _MonthErrorBanner extends StatelessWidget {
  const _MonthErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        0,
      ),
      child: Material(
        color: colors.danger.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              Icon(Icons.error_outline, color: colors.danger, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.ink),
                ),
              ),
              TextButton(onPressed: onRetry, child: Text(retryLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
