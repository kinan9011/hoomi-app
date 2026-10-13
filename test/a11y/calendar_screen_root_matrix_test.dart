import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/calendar/ui/calendar_screen.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/screen_matrix.dart';

// Fixed so the screen never watches subscriptionStatusNotifierProvider (a
// real network call — leaves a pending timer flutter_test flags at teardown).
const _testUsableModules = {'maintenance', 'subscriptionTracker', 'wardrobe'};

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _StubCalendarController extends CalendarController {
  _StubCalendarController({
    required CalendarState initialState,
    required super.repository,
  }) : super(cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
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

List<Override> _loadedOverrides() {
  final mockRepo = _MockCalendarRepository();
  when(
    () => mockRepo.fetchMonthEvents(
      any(),
      usableModules: any(named: 'usableModules'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => {});

  final now = DateTime.now();
  final todayUtc = DateTime.utc(now.year, now.month, now.day);
  final monthKey = DateTime.utc(now.year, now.month);

  // Built fresh inside the override factory below (not captured here) so
  // pumpScreenMatrix — which spins up a new ProviderScope per width/locale
  // combo — gets its own undisposed controller each time.
  return [
    calendarControllerProvider.overrideWith(
      (ref) => _StubCalendarController(
        initialState: CalendarState(
          status: CalendarLoadStatus.loaded,
          eventsByDay: {
            todayUtc: [
              CalendarEventMaintenance(
                _makeEntry(id: 'e1', scheduledDate: todayUtc),
              ),
            ],
          },
          loadedMonths: {monthKey},
        ),
        repository: mockRepo,
      ),
    ),
    usableModulesProvider.overrideWithValue(_testUsableModules),
  ];
}

void main() {
  testWidgets(
    'CalendarScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const CalendarScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets('CalendarScreen meets tap-target size guidelines at 390/en', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const CalendarScreen(),
      overrides: _loadedOverrides(),
      width: 390,
      locale: kMatrixLocaleEn,
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  });

  testWidgets(
    'CalendarScreen day cells are labeled for screen readers',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const CalendarScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
