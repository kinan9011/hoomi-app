import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../items/models/item_models.dart';
import '../data/calendar_controller.dart';
import 'widgets/calendar_event_card.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(calendarControllerProvider.notifier).loadMonth(_focusedDay);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final calState = ref.watch(calendarControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final isInitialLoad = calState.status == CalendarLoadStatus.loading &&
        calState.eventsByDay.isEmpty;
    final isMonthLoading = calState.status == CalendarLoadStatus.loading &&
        calState.eventsByDay.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'Calendar',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: colors.ink,
              ),
            ),
            actions: [_buildFormatToggle(context, colors)],
          ),
          if (isInitialLoad)
            const SliverFillRemaining(
              child: LoadingView(semanticsLabel: 'Loading events'),
            )
          else if (calState.status == CalendarLoadStatus.failure &&
              calState.eventsByDay.isEmpty)
            SliverFillRemaining(
              child: ErrorView(
                message: "Couldn't load calendar events",
                retryLabel: 'Try again',
                onRetry: () => ref
                    .read(calendarControllerProvider.notifier)
                    .loadMonth(_focusedDay),
              ),
            )
          else ...[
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
    );
  }

  Widget _buildFormatToggle(BuildContext context, HoomiColors colors) {
    return IconButton(
      icon: Icon(
        _calendarFormat == CalendarFormat.month
            ? Icons.view_week_outlined
            : Icons.calendar_month_outlined,
        color: colors.primary,
      ),
      tooltip: _calendarFormat == CalendarFormat.month
          ? 'Switch to week view'
          : 'Switch to month view',
      onPressed: () {
        setState(() {
          _calendarFormat = _calendarFormat == CalendarFormat.month
              ? CalendarFormat.week
              : CalendarFormat.month;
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
    return TableCalendar<MaintenanceEntrySummary>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      calendarFormat: _calendarFormat,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: _onDaySelected,
      onFormatChanged: null,
      onPageChanged: _onPageChanged,
      eventLoader: _eventLoader,
      calendarBuilders: CalendarBuilders<MaintenanceEntrySummary>(
        markerBuilder: _markerBuilder,
      ),
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: textTheme.titleMedium!,
        leftChevronIcon: Icon(Icons.chevron_left, color: colors.onSurface),
        rightChevronIcon: Icon(Icons.chevron_right, color: colors.onSurface),
        decoration: BoxDecoration(color: colors.surfaceVariant),
      ),
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        markersMaxCount: 2,
        todayDecoration:
            BoxDecoration(color: colors.primary, shape: BoxShape.circle),
        selectedDecoration: BoxDecoration(
          color: colors.primary.withValues(alpha: 0.85),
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
    _focusedDay = focusedDay; // no setState — avoids unnecessary rebuild
    ref.read(calendarControllerProvider.notifier).loadMonth(focusedDay);
  }

  List<MaintenanceEntrySummary> _eventLoader(DateTime day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    return ref.read(calendarControllerProvider).eventsByDay[key] ?? const [];
  }

  Widget? _markerBuilder(
    BuildContext context,
    DateTime day,
    List<MaintenanceEntrySummary> events,
  ) {
    if (events.isEmpty) return null;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final hasScheduled = events.any((e) => e.completedDate == null);
    final hasCompleted = events.any((e) => e.completedDate != null);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasScheduled) ...[
          _dot(colors.primary),
          if (hasCompleted) const SizedBox(width: HoomiSpacing.xs),
        ],
        if (hasCompleted) _dot(colors.success),
      ],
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
    final dayKey =
        DateTime.utc(_selectedDay.year, _selectedDay.month, _selectedDay.day);
    final events = calState.eventsByDay[dayKey] ?? const [];

    // Whole month empty (loaded, no events anywhere).
    if (events.isEmpty && calState.eventsByDay.isEmpty) {
      return const SliverFillRemaining(
        child: EmptyStateView(
          icon: Icons.calendar_today_outlined,
          title: 'Nothing scheduled',
          subtitle: 'No maintenance events are scheduled for this month',
        ),
      );
    }

    // Day empty, but month has events on other days — inline text.
    if (events.isEmpty) {
      return SliverFillRemaining(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.lg,
          ),
          child: Center(
            child: Text(
              'No maintenance on ${DateFormat('MMMM d, y').format(_selectedDay)}',
              style:
                  textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ),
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
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final entry = events[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              child: CalendarEventCard(
                entry: entry,
                onTap: () => context.go('/items/${entry.itemId}'),
              ),
            );
          },
          childCount: events.length,
        ),
      ),
    );
  }
}
