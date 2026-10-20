import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/calendar/ui/calendar_screen.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/calendar/ui/widgets/calendar_filter_chip.dart';
import 'package:hoomi_app/features/calendar/ui/widgets/calendar_month_grid.dart';

// Fixed so the screen never watches subscriptionStatusNotifierProvider (a
// real network call — leaves a pending timer flutter_test flags at teardown).
const _testUsableModules = {'maintenance', 'subscriptionTracker', 'wardrobe'};

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _StubCalendarController extends CalendarController {
  _StubCalendarController({required CalendarState initialState})
    : super(repository: _MockCalendarRepository(), cancelToken: CancelToken()) {
    state = initialState;
  }

  final loads = <DateTime>[];

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
  }) async {
    loads.add(month);
  }
}

DateTime get _today {
  final now = DateTime.now();
  return DateTime.utc(now.year, now.month, now.day);
}

DateTime get _thisMonth => DateTime.utc(_today.year, _today.month);

MaintenanceEntrySummary _makeEntry({
  required String id,
  required DateTime scheduledDate,
  DateTime? completedDate,
  String itemName = 'Test Item',
  int recurringIntervalDays = 0,
}) {
  return MaintenanceEntrySummary(
    id: id,
    itemId: 'item-$id',
    name: 'Maintenance $id',
    scheduledDate: scheduledDate,
    completedDate: completedDate,
    itemName: itemName,
    recurringIntervalDays: recurringIntervalDays,
  );
}

TrackedSubscriptionOut _subscription() => TrackedSubscriptionOut(
  id: 'sub-1',
  name: 'Streaming',
  category: 'media',
  amount: 9.99,
  currency: 'EUR',
  billingCycle: 'monthly',
  nextBilling: DateTime(_today.year, _today.month, _today.day),
  startedAt: DateTime(2025),
);

CalendarState _loaded(Map<DateTime, List<CalendarEvent>> events) =>
    CalendarState(
      status: CalendarLoadStatus.loaded,
      eventsByDay: events,
      loadedMonths: {_thisMonth},
    );

Future<_StubCalendarController> _pump(
  WidgetTester tester, {
  required CalendarState calendarState,
  Locale locale = const Locale('en'),
  double width = 390,
  double height = 844,
  Set<String> usableModules = _testUsableModules,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final controller = _StubCalendarController(initialState: calendarState);
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const CalendarScreen()),
      GoRoute(
        path: '/items/:id',
        builder: (_, s) => Text('item page ${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/subscription-tracker/:id',
        builder: (_, s) => Text('subscription page ${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/wardrobe/calendar',
        builder: (_, _) => const Text('wardrobe calendar page'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        calendarControllerProvider.overrideWith((ref) => controller),
        usableModulesProvider.overrideWithValue(usableModules),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: locale,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        darkTheme: ThemeData.dark().copyWith(
          extensions: [HoomiColors.forHue(340, Brightness.dark)],
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

void main() {
  group('CalendarScreen', () {
    testWidgets('shows a spinner, not an empty state, before the first load', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            calendarControllerProvider.overrideWith(
              (ref) => _StubCalendarController(
                initialState: const CalendarState.initial(),
              ),
            ),
            usableModulesProvider.overrideWithValue(_testUsableModules),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const CalendarScreen(),
          ),
        ),
      );
      // pump, not pumpAndSettle: the spinner never settles.
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Nothing scheduled'), findsNothing);
    });

    testWidgets('loads the focused month on open', (tester) async {
      final controller = await _pump(tester, calendarState: _loaded({}));
      expect(controller.loads, hasLength(1));
      expect(controller.loads.single.month, _today.month);
    });

    testWidgets('renders error view when failure with no cached data', (
      tester,
    ) async {
      await _pump(
        tester,
        calendarState: const CalendarState(
          status: CalendarLoadStatus.failure,
          eventsByDay: {},
          loadedMonths: {},
          error: 'network error',
        ),
      );

      expect(find.text("Couldn't load calendar events"), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      // The month switcher stays usable so the user can move on.
      expect(find.byTooltip('Next month'), findsOneWidget);
    });

    testWidgets('a failed month keeps cached months and offers retry', (
      tester,
    ) async {
      final controller = await _pump(
        tester,
        calendarState: CalendarState(
          status: CalendarLoadStatus.failure,
          eventsByDay: {
            DateTime.utc(2020, 1, 1): [
              CalendarEventMaintenance(
                _makeEntry(id: 'old', scheduledDate: DateTime.utc(2020)),
              ),
            ],
          },
          loadedMonths: {DateTime.utc(2020)},
          error: 'boom',
        ),
      );

      expect(find.textContaining("Couldn't load events for"), findsOneWidget);
      await tester.tap(find.text('Try again'));
      await tester.pump();
      expect(controller.loads, hasLength(2));
    });

    testWidgets('renders empty state when month has no events', (tester) async {
      await _pump(tester, calendarState: _loaded({}));

      expect(find.text('Nothing scheduled'), findsOneWidget);
      expect(
        find.text('No events are scheduled for this month'),
        findsOneWidget,
      );
    });

    testWidgets('renders calendar and event card when events present', (
      tester,
    ) async {
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [
            CalendarEventMaintenance(
              _makeEntry(id: 'e1', scheduledDate: _today),
            ),
          ],
        }),
      );

      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Maintenance e1'), findsOneWidget);
      expect(find.text('Scheduled'), findsOneWidget);
    });

    testWidgets('AppBar shows Calendar title', (tester) async {
      await _pump(tester, calendarState: _loaded({}));
      expect(find.text('Calendar'), findsAtLeast(1));
    });

    testWidgets('statuses: overdue, completed, renewal cycle, planned outfit', (
      tester,
    ) async {
      final yesterday = _today.subtract(const Duration(days: 1));
      await _pump(
        tester,
        height: 1400,
        calendarState: _loaded({
          _today: [
            // A missed occurrence of a recurring entry is overdue on its day…
            CalendarEventMaintenance(
              _makeEntry(
                id: 'late',
                scheduledDate: yesterday,
                recurringIntervalDays: 7,
              ),
              yesterday,
            ),
            CalendarEventMaintenance(
              _makeEntry(
                id: 'done',
                scheduledDate: _today,
                completedDate: _today,
              ),
            ),
            CalendarEventSubscription(_subscription()),
            CalendarEventWardrobePlan(
              WardrobePlanEntry(id: 'p1', createdAt: DateTime(2026)),
              _today,
            ),
          ],
        }),
      );

      expect(find.text('Overdue'), findsOneWidget);
      expect(find.textContaining('Repeats every 7 days'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Streaming'), findsOneWidget);
      // A plan without a look name or note still gets a readable title.
      expect(find.text('Planned outfit'), findsOneWidget);
      expect(find.text('Planned'), findsOneWidget);
    });

    testWidgets('filter chips narrow the day list', (tester) async {
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [
            CalendarEventMaintenance(
              _makeEntry(id: 'e1', scheduledDate: _today),
            ),
            CalendarEventSubscription(_subscription()),
          ],
        }),
      );
      expect(find.byType(SegmentedButton<CalendarFilter>), findsNothing);
      expect(find.text('Maintenance e1'), findsOneWidget);
      expect(find.text('Streaming'), findsOneWidget);

      await tester.tap(
        find.widgetWithText(CalendarFilterChip, 'Subscriptions'),
      );
      await tester.pumpAndSettle();

      expect(find.text('Maintenance e1'), findsNothing);
      expect(find.text('Streaming'), findsOneWidget);
    });

    testWidgets('only offers filters for usable modules', (tester) async {
      await _pump(
        tester,
        calendarState: _loaded({}),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );
      expect(find.widgetWithText(CalendarFilterChip, 'All'), findsOneWidget);
      expect(find.widgetWithText(CalendarFilterChip, 'Wardrobe'), findsNothing);
    });

    testWidgets('a single source hides the filter bar', (tester) async {
      await _pump(
        tester,
        calendarState: _loaded({}),
        usableModules: const {'maintenance'},
      );
      expect(find.byType(CalendarFilterChip), findsNothing);
    });

    testWidgets('filter labels stay on one line in German at 320dp', (
      tester,
    ) async {
      await _pump(
        tester,
        calendarState: _loaded({}),
        locale: const Locale('de'),
        width: 320,
      );
      expect(tester.takeException(), isNull);
      for (final label in [
        'Alle',
        'Wartung',
        'Abonnements',
        'Kleiderschrank',
      ]) {
        final size = tester.getSize(find.text(label));
        // One line is ~20dp tall; the old SegmentedButton stacked letters.
        expect(size.height, lessThan(30), reason: label);
        expect(size.width, greaterThan(size.height), reason: label);
      }
      expect(find.text('Nichts geplant'), findsOneWidget);
    });

    testWidgets('renders in Arabic RTL without overflow', (tester) async {
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [
            CalendarEventMaintenance(
              _makeEntry(
                id: 'e1',
                scheduledDate: _today,
                itemName: 'A very long item name that should be ellipsized',
              ),
            ),
          ],
        }),
        locale: const Locale('ar'),
        width: 320,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('التقويم'), findsAtLeast(1));
      expect(find.text('الصيانة'), findsOneWidget);
    });

    testWidgets('month navigation loads the next month', (tester) async {
      final controller = await _pump(tester, calendarState: _loaded({}));
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();

      final next = DateTime(_today.year, _today.month + 1);
      expect(controller.loads.last.year, next.year);
      expect(controller.loads.last.month, next.month);
      expect(find.byTooltip('Go to today'), findsOneWidget);

      await tester.tap(find.byTooltip('Go to today'));
      await tester.pumpAndSettle();
      expect(controller.loads.last.month, _today.month);
    });

    testWidgets('list view groups the month by day', (tester) async {
      final otherDay = _today.day == 1
          ? _today.add(const Duration(days: 1))
          : _today.subtract(const Duration(days: 1));
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [
            CalendarEventMaintenance(
              _makeEntry(id: 'e1', scheduledDate: _today),
            ),
          ],
          otherDay: [
            CalendarEventMaintenance(
              _makeEntry(id: 'e2', scheduledDate: otherDay),
            ),
          ],
        }),
      );
      // Month view shows only the selected day.
      expect(find.text('Maintenance e2'), findsNothing);

      await tester.tap(find.byTooltip('Switch to list view'));
      await tester.pumpAndSettle();

      expect(find.byType(CalendarMonthGrid), findsNothing);
      expect(find.text('Maintenance e1'), findsOneWidget);
      expect(find.text('Maintenance e2'), findsOneWidget);
      expect(find.byTooltip('Switch to month view'), findsOneWidget);
    });

    testWidgets('tapping events pushes their detail pages', (tester) async {
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [
            CalendarEventMaintenance(
              _makeEntry(id: 'e1', scheduledDate: _today),
            ),
            CalendarEventSubscription(_subscription()),
          ],
        }),
      );

      await tester.tap(find.text('Maintenance e1'));
      await tester.pumpAndSettle();
      expect(find.text('item page item-e1'), findsOneWidget);

      // push, not go: Back returns to the calendar.
      GoRouter.of(tester.element(find.text('item page item-e1'))).pop();
      await tester.pumpAndSettle();
      // The glass layout puts the second row below the 844 px fold.
      await tester.ensureVisible(find.text('Streaming'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Streaming'));
      await tester.pumpAndSettle();
      expect(find.text('subscription page sub-1'), findsOneWidget);
    });

    testWidgets('renders in dark mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      await _pump(
        tester,
        calendarState: _loaded({
          _today: [CalendarEventSubscription(_subscription())],
        }),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Streaming'), findsOneWidget);
    });
  });
}
