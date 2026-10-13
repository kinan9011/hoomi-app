import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/utilities/data/utilities_reading_history_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

class MockRepo extends Mock implements UtilitiesRepository {}

class _FakeReadingUpdate extends Fake implements MeterReadingUpdate {}

MeterReadingOut _reading(String id, double value) {
  return MeterReadingOut(
    id: id,
    groupId: 'g1',
    meterId: 'm1',
    value: value,
    readingType: ReadingType.cumulative,
    readingAt: DateTime.utc(2026, 1, 1),
    source: ReadingSource.manual,
  );
}

ReadingHistoryController _build(MockRepo repo) {
  return ReadingHistoryController(
    meterId: 'm1',
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  late MockRepo repo;

  setUpAll(() {
    registerFallbackValue(_FakeReadingUpdate());
  });

  setUp(() {
    repo = MockRepo();
  });

  group('ReadingHistoryController extensions', () {
    test('RH-01: deleteReading() removes the reading from state', () async {
      when(
        () => repo.deleteReading(
          'm1',
          'r1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final ctrl = _build(repo);
      ctrl.state = ctrl.state.copyWith(
        status: ReadingHistoryStatus.loaded,
        readings: [_reading('r1', 100), _reading('r2', 200)],
        totalCount: 2,
      );

      await ctrl.deleteReading('m1', 'r1');

      expect(ctrl.state.readings.any((r) => r.id == 'r1'), isFalse);
      expect(ctrl.state.readings.length, 1);
      expect(ctrl.state.totalCount, 1);
    });

    test('RH-02: patchReading() replaces the matching item in state', () async {
      when(
        () => repo.patchReading(
          'm1',
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _reading('r1', 999));

      final ctrl = _build(repo);
      ctrl.state = ctrl.state.copyWith(
        status: ReadingHistoryStatus.loaded,
        readings: [_reading('r1', 100), _reading('r2', 200)],
      );

      await ctrl.patchReading('m1', 'r1', value: 999);

      expect(ctrl.state.readings.firstWhere((r) => r.id == 'r1').value, 999);
    });

    test('RH-03: patchReading() without args throws ArgumentError', () async {
      final ctrl = _build(repo);
      ctrl.state = ctrl.state.copyWith(
        status: ReadingHistoryStatus.loaded,
        readings: [_reading('r1', 100)],
      );

      expect(
        () => ctrl.patchReading('m1', 'r1'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('RH-04: deleteReading() rollback on failure', () async {
      when(
        () => repo.deleteReading(
          'm1',
          'r1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network'));

      final ctrl = _build(repo);
      ctrl.state = ctrl.state.copyWith(
        status: ReadingHistoryStatus.loaded,
        readings: [_reading('r1', 100), _reading('r2', 200)],
        totalCount: 2,
      );

      await ctrl.deleteReading('m1', 'r1');

      expect(ctrl.state.readings.length, 2);
      expect(ctrl.state.totalCount, 2);
      expect(ctrl.state.readings.any((r) => r.id == 'r1'), isTrue);
    });
  });

  group('ReadingHistoryController ordering', () {
    // Day offsets → readings; ids are 'r<day>'.
    List<MeterReadingOut> days(Iterable<int> ds) => [
      for (final d in ds)
        _reading(
          'r$d',
          d.toDouble(),
        ).copyWith(readingAt: DateTime.utc(2026, 1, 1).add(Duration(days: d))),
    ];

    void stubPage(int page, List<MeterReadingOut> items, int total) {
      when(
        () => repo.fetchReadings(
          'm1',
          page: page,
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            ReadingsPage(page: page, pageSize: 3, total: total, items: items),
      );
    }

    test('oldest-first server: loads the last pages, newest first', () async {
      // 7 readings, server pages of 3 ascending: [0,1,2] [3,4,5] [6].
      stubPage(1, days([0, 1, 2]), 7);
      stubPage(2, days([3, 4, 5]), 7);
      stubPage(3, days([6]), 7);

      final ctrl = _build(repo);
      await ctrl.load();

      expect(ctrl.state.readings.map((r) => r.id), ['r6', 'r5', 'r4', 'r3']);
      expect(ctrl.state.hasMore, isTrue);

      await ctrl.loadMore();
      expect(ctrl.state.readings.map((r) => r.id), [
        'r6',
        'r5',
        'r4',
        'r3',
        'r2',
        'r1',
        'r0',
      ]);
      expect(ctrl.state.hasMore, isFalse);
    });

    test('newest-first server: pages forward unchanged', () async {
      stubPage(1, days([6, 5, 4]), 6);
      stubPage(2, days([3, 2, 1]), 6);

      final ctrl = _build(repo);
      await ctrl.load();
      expect(ctrl.state.readings.map((r) => r.id), ['r6', 'r5', 'r4']);

      await ctrl.loadMore();
      expect(ctrl.state.readings.map((r) => r.id), [
        'r6',
        'r5',
        'r4',
        'r3',
        'r2',
        'r1',
      ]);
      verifyNever(
        () => repo.fetchReadings(
          'm1',
          page: 3,
          limit: any(named: 'limit'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });
}
