import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/time/hoomi_clock.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/calendar_controller.dart';
import '../models/calendar_event.dart';
import 'widgets/calendar_event_card.dart';
import 'widgets/calendar_filter_chip.dart';
import 'widgets/calendar_month_grid.dart';

/// Calendar (`hoomi-screens3.jsx:43-84`): legend/filter chips, month card,
/// day list (desktop: 1.5fr / 1fr columns) or a month agenda.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  // Navigation bounds, well clear of "now" so the calendar doesn't stop
  // working in a few years.
  static final DateTime _firstDay = DateTime.utc(DateTime.now().year - 10);
  static final DateTime _lastDay = DateTime.utc(DateTime.now().year + 11, 1, 0);

  late DateTime _focusedDay;
  late DateTime _selectedDay;
  bool _isListMode = false;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateUtils.dateOnly(HoomiClock.now());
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
            ? DateUtils.dateOnly(HoomiClock.now())
            : DateTime(clamped.year, clamped.month);
      }
    });
    _loadFocusedMonth();
  }

  void _goToToday() {
    final today = DateUtils.dateOnly(HoomiClock.now());
    _showMonth(today);
    setState(() => _selectedDay = today);
  }

  static bool _isCurrentMonth(DateTime month) {
    final now = HoomiClock.now();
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

  void _selectDay(DateTime selected) {
    final day = DateUtils.dateOnly(selected);
    setState(() => _selectedDay = day);
    // A greyed day from the neighbouring month opens that month.
    if (day.month != _focusedDay.month || day.year != _focusedDay.year) {
      _showMonth(day);
    }
  }

  /// "Today" / "Tomorrow" / "Monday, 19 October".
  String _dayLabel(DateTime day) {
    final l10n = AppLocalizations.of(context)!;
    final today = DateUtils.dateOnly(HoomiClock.now());
    if (DateUtils.isSameDay(day, today)) return l10n.calendarDayToday;
    if (DateUtils.isSameDay(
      day,
      DateTime(today.year, today.month, today.day + 1),
    )) {
      return l10n.calendarDayTomorrow;
    }
    return DateFormat.MMMMEEEEd(
      Localizations.localeOf(context).toString(),
    ).format(day);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final calState = ref.watch(calendarControllerProvider);
    final usableModules = ref.watch(usableModulesProvider);
    final g = context.glass;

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
    final onToday =
        _isCurrentMonth(_focusedDay) &&
        DateUtils.isSameDay(_selectedDay, HoomiClock.now());
    final desk = context.isExpanded;
    final narrowLarge =
        MediaQuery.sizeOf(context).width < 400 &&
        MediaQuery.textScalerOf(context).scale(1) > 1.3;

    // Each cell asks for its count and its dots: filter the day once.
    final dayEvents = <DateTime, List<CalendarEvent>>{};
    List<CalendarEvent> eventsOn(DateTime day) => dayEvents.putIfAbsent(
      DateUtils.dateOnly(day),
      () => effectiveState.eventsForDay(day),
    );
    final monthCard = GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _MonthHeader(
            month: _focusedDay,
            onPrevious: () =>
                _showMonth(DateTime(_focusedDay.year, _focusedDay.month - 1)),
            onNext: () =>
                _showMonth(DateTime(_focusedDay.year, _focusedDay.month + 1)),
          ),
          if (!_isListMode) ...[
            const SizedBox(height: 10),
            CalendarMonthGrid(
              month: _focusedDay,
              selectedDay: _selectedDay,
              rowHeight: desk ? 64 : 46,
              eventCount: (day) => eventsOn(day).length,
              dotColors: (day) => [
                for (final e in eventsOn(day))
                  calendarModuleDotColor(calendarEventModule(e)),
              ],
              onDaySelected: _selectDay,
              onPreviousMonth: () =>
                  _showMonth(DateTime(_focusedDay.year, _focusedDay.month - 1)),
              onNextMonth: () =>
                  _showMonth(DateTime(_focusedDay.year, _focusedDay.month + 1)),
            ),
          ],
        ],
      ),
    );

    final List<Widget> content;
    if (showSpinner) {
      content = [
        monthCard,
        SizedBox(
          height: 200,
          child: LoadingView(semanticsLabel: l10n.calendarLoading),
        ),
      ];
    } else if (showFullError) {
      content = [
        monthCard,
        SizedBox(
          height: 280,
          child: ErrorView(
            message: l10n.calendarLoadError,
            retryLabel: l10n.calendarRetry,
            onRetry: _refresh,
          ),
        ),
      ];
    } else if (_isListMode) {
      content = [monthCard, ..._monthAgenda(effectiveState, monthLoaded)];
    } else if (desk) {
      content = [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: monthCard),
            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _dayList(effectiveState, monthLoaded),
              ),
            ),
          ],
        ),
      ];
    } else {
      content = [monthCard, ..._dayList(effectiveState, monthLoaded)];
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            // Always here (no shifting bar); disabled while on today.
            HIconButton(
              icon: Icons.today_rounded,
              label: l10n.calendarGoToToday,
              onPressed: onToday ? null : _goToToday,
            ),
            HIconButton(
              icon: _isListMode
                  ? Icons.calendar_month_rounded
                  : Icons.view_agenda_rounded,
              label: _isListMode
                  ? l10n.calendarSwitchToMonthView
                  : l10n.calendarSwitchToListView,
              onPressed: () => setState(() => _isListMode = !_isListMode),
            ),
          ],
        ),
        onRefresh: _refresh,
        children: [
          // The 30 px title breaks long words at 320 px / 2x text: cap its
          // scale and drop the icon on narrow phones (Subscriptions precedent).
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.4,
            child: BigTitle(
              title: l10n.calendarModule,
              subtitle: l10n.calendarGlassSubtitle,
              module: narrowLarge ? null : HoomiModule.calendar,
            ),
          ),
          if (filters.length > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final filter in filters)
                    CalendarFilterChip(
                      label: switch (filter) {
                        CalendarFilter.all => l10n.calendarFilterAll,
                        CalendarFilter.maintenance =>
                          l10n.calendarFilterMaintenance,
                        CalendarFilter.subscriptions =>
                          l10n.calendarFilterSubscriptions,
                        CalendarFilter.wardrobe => l10n.calendarFilterWardrobe,
                      },
                      dotColor: switch (filter) {
                        CalendarFilter.all => null,
                        CalendarFilter.maintenance => calendarModuleDotColor(
                          HoomiModule.maintenance,
                        ),
                        CalendarFilter.subscriptions => calendarModuleDotColor(
                          HoomiModule.subscriptionTracker,
                        ),
                        CalendarFilter.wardrobe => calendarModuleDotColor(
                          HoomiModule.wardrobe,
                        ),
                      },
                      selected: filter == effectiveState.filter,
                      onTap: () => _controller.setFilter(filter),
                    ),
                ],
              ),
            ),
          if (showMonthError)
            HBanner(
              tone: HTone.danger,
              icon: Icons.error_outline_rounded,
              title: l10n.calendarMonthLoadError(
                MaterialLocalizations.of(context).formatMonthYear(_focusedDay),
              ),
              actionLabel: l10n.calendarRetry,
              onAction: _refresh,
              margin: const EdgeInsets.only(bottom: 16),
            ),
          SizedBox(
            height: 2,
            child: waiting && !showSpinner
                ? LinearProgressIndicator(minHeight: 2, color: g.accent)
                : null,
          ),
          const SizedBox(height: 6),
          ...content,
        ],
      ),
    );
  }

  /// Selected day's heading and rows (month mode).
  List<Widget> _dayList(CalendarState calState, bool monthLoaded) {
    final l10n = AppLocalizations.of(context)!;
    final events = calState.eventsForDay(_selectedDay);
    final monthEmpty = calState.eventDaysInMonth(_focusedDay).isEmpty;
    final heading = SecTitle(title: _dayLabel(_selectedDay));

    if (events.isNotEmpty) return [heading, _rows(events)];
    if (monthEmpty && monthLoaded) {
      return [
        EmptyStateView(
          icon: Icons.event_available_outlined,
          title: l10n.calendarEmptyTitle,
          subtitle: l10n.calendarEmptyBody,
        ),
      ];
    }
    // Still loading this month, or it failed (banner above).
    if (monthEmpty) return const [];
    return [
      heading,
      GlassCard(
        child: Text(
          l10n.calendarNoDayEvents(
            DateFormat.yMMMMEEEEd(
              Localizations.localeOf(context).toString(),
            ).format(_selectedDay),
          ),
          textAlign: TextAlign.center,
          style: hText(context, 15, color: context.glass.inkSoft),
        ),
      ),
    ];
  }

  /// The whole month grouped by day (list mode).
  List<Widget> _monthAgenda(CalendarState calState, bool monthLoaded) {
    final l10n = AppLocalizations.of(context)!;
    final days = calState.eventDaysInMonth(_focusedDay);
    if (days.isEmpty) {
      return [
        if (monthLoaded)
          EmptyStateView(
            icon: Icons.event_available_outlined,
            title: l10n.calendarEmptyTitle,
            subtitle: l10n.calendarEmptyBody,
          ),
      ];
    }
    return [
      for (final day in days) ...[
        SecTitle(title: _dayLabel(day)),
        _rows(calState.eventsForDay(day)),
      ],
    ];
  }

  Widget _rows(List<CalendarEvent> events) => GlassList(
    children: [
      for (final (i, event) in events.indexed)
        CalendarEventCard(
          event: event,
          divider: i > 0,
          onTap: () => _openEvent(event),
        ),
    ],
  );
}

/// Prev / "October 2026" / next (`hoomi-screens3.jsx:51-55`).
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
    // chevron_left/right are matchTextDirection icons: Icon mirrors them in
    // RTL, so always pass the LTR glyph (no manual swap).
    return Row(
      children: [
        HIconButton(
          icon: Icons.chevron_left_rounded,
          label: l10n.calendarPreviousMonth,
          onPressed: onPrevious,
        ),
        Expanded(
          child: Semantics(
            header: true,
            liveRegion: true,
            // Capped so "Oktober 2026" still fits between the 44 px
            // buttons at 320 px / 2x text.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.4,
              child: Text(
                MaterialLocalizations.of(context).formatMonthYear(month),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 17, weight: FontWeight.w800),
              ),
            ),
          ),
        ),
        HIconButton(
          icon: Icons.chevron_right_rounded,
          label: l10n.calendarNextMonth,
          onPressed: onNext,
        ),
      ],
    );
  }
}
