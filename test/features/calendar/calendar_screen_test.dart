import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/calendar/ui/calendar_screen.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

// Fixed so the screen never watches subscriptionStatusNotifierProvider (a
// real network call — leaves a pending timer flutter_test flags at teardown).
const _testUsableModules = {'maintenance', 'subscriptionTracker', 'wardrobe'};

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _StubCalendarController extends CalendarController {
  _StubCalendarController({
    required CalendarState initialState,
    required CalendarRepository repository,
  }) : super(repository: repository, cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
  }) async {}
}

MaintenanceEntrySummary _makeEntry({
  required String id,
  required DateTime scheduledDate,
  DateTime? completedDate,
  String itemName = 'Test Item',
}) {
  return MaintenanceEntrySummary(
    id: id,
    itemId: 'item-$id',
    name: 'Maintenance $id',
    scheduledDate: scheduledDate,
    completedDate: completedDate,
    itemName: itemName,
  );
}

Future<void> _pumpCalendarScreen(
  WidgetTester tester, {
  required CalendarState calendarState,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final mockRepo = _MockCalendarRepository();
  when(
    () => mockRepo.fetchMonthEvents(
      any(),
      usableModules: any(named: 'usableModules'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => {});

  final controller = _StubCalendarController(
    initialState: calendarState,
    repository: mockRepo,
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        calendarControllerProvider.overrideWith((ref) => controller),
        usableModulesProvider.overrideWithValue(_testUsableModules),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CalendarScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('CalendarScreen', () {
    testWidgets('renders loading indicator on initial load', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final mockRepo = _MockCalendarRepository();
      when(
        () => mockRepo.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => {});
      final controller = _StubCalendarController(
        initialState: const CalendarState(
          status: CalendarLoadStatus.loading,
          eventsByDay: {},
          loadedMonths: {},
        ),
        repository: mockRepo,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            calendarControllerProvider.overrideWith((ref) => controller),
            usableModulesProvider.overrideWithValue(_testUsableModules),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: CalendarScreen(),
          ),
        ),
      );
      // Use pump instead of pumpAndSettle to avoid timeout from infinite spinner.
      await tester.pump();

      // LoadingView shows a CircularProgressIndicator during initial load
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders error view when failure with no cached data', (
      tester,
    ) async {
      await _pumpCalendarScreen(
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
    });

    testWidgets('renders empty state when month has no events', (tester) async {
      final month = DateTime.utc(2026, 5);
      await _pumpCalendarScreen(
        tester,
        calendarState: CalendarState(
          status: CalendarLoadStatus.loaded,
          eventsByDay: const {},
          loadedMonths: {month},
        ),
      );

      expect(find.text('Nothing scheduled'), findsOneWidget);
      expect(
        find.text('No events are scheduled for this month'),
        findsOneWidget,
      );
    });

    testWidgets('renders calendar and event card when events present', (
      tester,
    ) async {
      final now = DateTime.now();
      final todayUtc = DateTime.utc(now.year, now.month, now.day);
      final monthKey = DateTime.utc(now.year, now.month);
      final entry = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: todayUtc),
      );

      await _pumpCalendarScreen(
        tester,
        calendarState: CalendarState(
          status: CalendarLoadStatus.loaded,
          eventsByDay: {
            todayUtc: [entry],
          },
          loadedMonths: {monthKey},
        ),
      );

      // Calendar title label for events section is present
      expect(find.textContaining('Events for'), findsOneWidget);
      // The maintenance entry name appears in the event card
      expect(find.text('Maintenance e1'), findsOneWidget);
    });

    testWidgets('AppBar shows Calendar title', (tester) async {
      await _pumpCalendarScreen(
        tester,
        calendarState: const CalendarState(
          status: CalendarLoadStatus.loaded,
          eventsByDay: {},
          loadedMonths: {},
        ),
      );

      expect(find.text('Calendar'), findsAtLeast(1));
    });
  });
}
