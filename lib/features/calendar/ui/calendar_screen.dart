import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../l10n/app_localizations.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../data/calendar_controller.dart';
import '../models/calendar_event.dart';
import 'widgets/calendar_event_card.dart';
import '../../../core/routing/adaptive_shell.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  bool _isListMode = false;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref
            .read(calendarControllerProvider.notifier)
            .loadMonth(
              _focusedDay,
              usableModules: ref.read(usableModulesProvider),
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final calState = ref.watch(calendarControllerProvider);
    final usableModules = ref.watch(usableModulesProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final isInitialLoad =
        calState.status == CalendarLoadStatus.loading &&
        calState.eventsByDay.isEmpty;
    final isMonthLoading =
        calState.status == CalendarLoadStatus.loading &&
        calState.eventsByDay.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              leading: shellLeading(context),
              backgroundColor: colors.surface,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              title: Text(
                AppLocalizations.of(context)!.calendarModule,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: colors.ink,
                ),
              ),
              actions: [_buildFormatToggle(context, colors)],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: SegmentedButton<CalendarFilter>(
                  segments: [
                    const ButtonSegment(
                      value: CalendarFilter.all,
                      label: Text('All'),
                    ),
                    const ButtonSegment(
                      value: CalendarFilter.maintenance,
                      label: Text('Maintenance'),
                    ),
                    const ButtonSegment(
                      value: CalendarFilter.subscriptions,
                      label: Text('Subscriptions'),
                    ),
                    if (usableModules.contains(HoomiModule.wardrobe.id))
                      const ButtonSegment(
                        value: CalendarFilter.wardrobe,
                        label: Text('Wardrobe'),
                      ),
                  ],
                  selected: {calState.filter},
                  onSelectionChanged: (set) {
                    ref
                        .read(calendarControllerProvider.notifier)
                        .setFilter(set.first);
                  },
                  style: SegmentedButton.styleFrom(
                    backgroundColor: colors.surfaceAlt,
                    selectedBackgroundColor: colors.primary.withOpacity(0.15),
                    selectedForegroundColor: colors.primary,
                  ),
                ),
              ),
            ),
            if (isInitialLoad)
              SliverFillRemaining(
                child: LoadingView(
                  semanticsLabel: AppLocalizations.of(context)!.calendarLoading,
                ),
              )
            else if (calState.status == CalendarLoadStatus.failure &&
                calState.eventsByDay.isEmpty)
              SliverFillRemaining(
                child: ErrorView(
                  message: AppLocalizations.of(context)!.calendarLoadError,
                  retryLabel: AppLocalizations.of(context)!.calendarRetry,
                  onRetry: () => ref
                      .read(calendarControllerProvider.notifier)
                      .loadMonth(_focusedDay, usableModules: usableModules),
                ),
              )
            else if (_isListMode) ...[
              if (isMonthLoading)
                const SliverToBoxAdapter(
                  child: LinearProgressIndicator(minHeight: 2),
                ),
              SliverFillRemaining(
                child: _buildMonthEventList(
                  context,
                  calState,
                  colors,
                  textTheme,
                ),
              ),
            ] else ...[
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (isMonthLoading)
                      LinearProgressIndicator(
                        minHeight: 2,
                        color: colors.primary,
                      ),
                    _buildCalendar(context, calState, colors, textTheme),
                    Divider(
                      indent: HoomiSpacing.md,
                      endIndent: HoomiSpacing.md,
                      color: colors.outlineVariant,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: Text(
                        'Events for ${DateFormat('MMMM d, y').format(_selectedDay)}',
                        style: textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
              _buildDayEventList(context, calState, colors, textTheme),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFormatToggle(BuildContext context, HoomiColors colors) {
    return IconButton(
      icon: Icon(
        _isListMode ? Icons.calendar_month_outlined : Icons.view_list_outlined,
        color: colors.primary,
      ),
      tooltip: _isListMode ? 'Switch to month view' : 'Switch to list view',
      onPressed: () {
        setState(() {
          _isListMode = !_isListMode;
        });
      },
    );
  }

  Widget _buildCalendar(
    BuildContext context,
    CalendarState calState,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    return TableCalendar<CalendarEvent>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      calendarFormat: CalendarFormat.month,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: _onDaySelected,
      onFormatChanged: null,
      onPageChanged: _onPageChanged,
      eventLoader: _eventLoader,
      calendarBuilders: CalendarBuilders<CalendarEvent>(
        markerBuilder: _markerBuilder,
        // table_calendar's default header title is a GestureDetector sized
        // to the text (~24dp tall) but still exposed as a tap/long-press
        // semantics node — under the 48dp minimum touch target. Format
        // cycling is disabled here (formatButtonVisible: false,
        // onFormatChanged: null) so the header tap/long-press has no effect
        // anyway; replace it with a plain, min-height label.
        headerTitleBuilder: (context, day) => ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              DateFormat.yMMMM(
                Localizations.localeOf(context).toString(),
              ).format(day),
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: textTheme.titleMedium!,
        // table_calendar's CustomIconButton is a bare InkWell with no
        // semantic label of its own — wrap with the framework's own
        // previous/next-month tooltip strings (already localized) so the
        // chevrons pass labeledTapTargetGuideline.
        leftChevronIcon: Tooltip(
          message: MaterialLocalizations.of(context).previousMonthTooltip,
          child: Icon(Icons.chevron_left, color: colors.onSurface),
        ),
        rightChevronIcon: Tooltip(
          message: MaterialLocalizations.of(context).nextMonthTooltip,
          child: Icon(Icons.chevron_right, color: colors.onSurface),
        ),
        decoration: BoxDecoration(color: colors.surfaceVariant),
      ),
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        markersMaxCount: 3,
        todayDecoration: BoxDecoration(
          color: colors.primary,
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: colors.primary.withOpacity(0.85),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });
    }
  }

  void _onPageChanged(DateTime focusedDay) {
    setState(() {
      _focusedDay = focusedDay;
    });
    ref
        .read(calendarControllerProvider.notifier)
        .loadMonth(focusedDay, usableModules: ref.read(usableModulesProvider));
  }

  List<CalendarEvent> _eventLoader(DateTime day) {
    return ref.read(calendarControllerProvider.notifier).getEventsForDay(day);
  }

  Widget? _markerBuilder(
    BuildContext context,
    DateTime day,
    List<CalendarEvent> events,
  ) {
    if (events.isEmpty) return null;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    bool hasScheduled = false;
    bool hasCompleted = false;
    bool hasSubscription = false;
    bool hasWardrobe = false;

    for (final e in events) {
      if (e is CalendarEventMaintenance) {
        if (e.entry.completedDate != null) {
          hasCompleted = true;
        } else {
          hasScheduled = true;
        }
      } else if (e is CalendarEventSubscription) {
        hasSubscription = true;
      } else if (e is CalendarEventWardrobePlan) {
        hasWardrobe = true;
      }
    }

    final List<Widget> dots = [];
    if (hasScheduled) dots.add(_dot(colors.accent));
    if (hasCompleted) dots.add(_dot(colors.success));
    if (hasSubscription) dots.add(_dot(colors.primary));
    if (hasWardrobe) dots.add(_dot(colors.accentDeep));

    if (dots.isEmpty) return null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children:
          dots
              .expand((w) => [w, const SizedBox(width: HoomiSpacing.xs)])
              .toList()
            ..removeLast(),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildDayEventList(
    BuildContext context,
    CalendarState calState,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    final events = calState.eventsForDay(_selectedDay);

    // Whole month empty (loaded, no events anywhere).
    if (events.isEmpty && calState.eventsByDay.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return SliverFillRemaining(
        child: EmptyStateView(
          icon: Icons.calendar_today_outlined,
          title: l10n.calendarEmptyTitle,
          subtitle: l10n.calendarEmptyBody,
        ),
      );
    }

    // Day empty, but month has events on other days — inline text.
    if (events.isEmpty) {
      return SliverFillRemaining(
        child: EmptyStateView(
          icon: Icons.event_busy,
          title: 'No events on ${DateFormat('MMMM d, y').format(_selectedDay)}',
        ),
      );
    }

    // Events available — show list.
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final event = events[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: CalendarEventCard(
              event: event,
              onTap: () {
                if (event is CalendarEventMaintenance) {
                  context.go(Routes.itemsDetail_(id: event.entry.itemId));
                } else if (event is CalendarEventSubscription) {
                  context.go(
                    Routes.subscriptionTrackerDetail_(
                      id: event.subscription.id,
                    ),
                  );
                } else if (event is CalendarEventWardrobePlan) {
                  context.go(Routes.wardrobeToday_);
                }
              },
            ),
          );
        }, childCount: events.length),
      ),
    );
  }

  Widget _buildMonthEventList(
    BuildContext context,
    CalendarState calState,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    // Filter to only the focused month, sorted by day ascending.
    final allDays =
        calState.eventsByDay.keys
            .where(
              (d) => d.year == _focusedDay.year && d.month == _focusedDay.month,
            )
            .toList()
          ..sort((a, b) => a.compareTo(b));

    final items = <Widget>[];
    for (final day in allDays) {
      final events = calState.eventsForDay(day);
      if (events.isEmpty) continue;

      // Date group header.
      items.add(
        Padding(
          padding: const EdgeInsets.only(
            left: HoomiSpacing.md,
            right: HoomiSpacing.md,
            top: HoomiSpacing.md,
            bottom: HoomiSpacing.xs,
          ),
          child: Text(
            DateFormat('EEEE, d MMMM').format(day),
            style: textTheme.titleSmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      );

      // Event cards for this day.
      for (final event in events) {
        items.add(
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.xs,
            ),
            child: CalendarEventCard(
              event: event,
              onTap: () {
                if (event is CalendarEventMaintenance) {
                  context.go(Routes.itemsDetail_(id: event.entry.itemId));
                } else if (event is CalendarEventSubscription) {
                  context.go(
                    Routes.subscriptionTrackerDetail_(
                      id: event.subscription.id,
                    ),
                  );
                } else if (event is CalendarEventWardrobePlan) {
                  context.go(Routes.wardrobeToday_);
                }
              },
            ),
          ),
        );
      }
    }

    if (items.isEmpty) {
      return const EmptyStateView(
        icon: Icons.calendar_today_outlined,
        title: 'No events this month',
        subtitle: 'No events are scheduled for this month',
      );
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => items[index],
    );
  }
}
