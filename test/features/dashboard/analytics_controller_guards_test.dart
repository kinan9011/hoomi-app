import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    show ItemSummary;
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:mocktail/mocktail.dart';

class _MockAnalyticsRepository extends Mock implements AnalyticsRepository {}

ValueOverTime _series(double end) => ValueOverTime(
  priceAtStart: 0,
  priceAtEnd: end,
  start: null,
  end: null,
  entries: [
    ValueOverTimeEntry(date: DateTime(2026, 1, 1), value: end, name: ''),
  ],
);

void _stubAll(_MockAnalyticsRepository mock) {
  when(
    () => mock.fetchTagStats(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <TagStat>[]);
  when(
    () => mock.fetchLocationStats(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <LocationStat>[]);
  when(
    () => mock.fetchMostExpensive(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <ItemSummary>[]);
  when(
    () => mock.fetchWarrantyExpiring(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <ItemSummary>[]);
  when(
    () => mock.fetchActiveLending(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const ActiveLendingResponse(count: 0));
  when(
    () => mock.fetchMaintenanceCosts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
  when(
    () => mock.fetchPurchasePrice(
      start: any(named: 'start'),
      end: any(named: 'end'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => _series(1));
}

void main() {
  group('analyticsDateRange', () {
    test('end is today (the server treats it as inclusive)', () {
      final (start, end) = analyticsDateRange(
        AnalyticsPeriod.oneYear,
        DateTime(2026, 10, 12, 18, 30),
      );
      expect(start, '2025-10-12');
      expect(end, '2026-10-12');
    });

    test('rolls over month and year boundaries', () {
      final (start, end) = analyticsDateRange(
        AnalyticsPeriod.oneMonth,
        DateTime(2027, 1, 1, 9),
      );
      expect(start, '2026-12-02');
      expect(end, '2027-01-01');
    });
  });

  group('AnalyticsController', () {
    late _MockAnalyticsRepository repo;
    late AnalyticsController controller;

    setUp(() {
      repo = _MockAnalyticsRepository();
      _stubAll(repo);
      controller = AnalyticsController(
        repository: repo,
        cancelToken: CancelToken(),
      );
    });

    test('a slower earlier period does not overwrite the latest', () async {
      await controller.load();

      final slow = Completer<ValueOverTime>();
      when(
        () => repo.fetchPurchasePrice(
          start: any(named: 'start'),
          end: any(named: 'end'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => slow.future);
      final first = controller.setPeriod(AnalyticsPeriod.oneMonth);

      when(
        () => repo.fetchPurchasePrice(
          start: any(named: 'start'),
          end: any(named: 'end'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _series(365));
      await controller.setPeriod(AnalyticsPeriod.oneYear);

      slow.complete(_series(30));
      await first;

      expect(controller.state.period, AnalyticsPeriod.oneYear);
      expect(controller.state.valueOverTime.data?.priceAtEnd, 365);
    });

    test('a refresh keeps previous data counted as data', () async {
      await controller.load();
      final pending = Completer<ValueOverTime>();
      when(
        () => repo.fetchPurchasePrice(
          start: any(named: 'start'),
          end: any(named: 'end'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => pending.future);

      final refresh = controller.refresh();
      await Future<void>.delayed(Duration.zero);
      expect(controller.state.isInitialLoading, isFalse);

      pending.complete(_series(2));
      await refresh;
    });

    test('responses after dispose are dropped silently', () async {
      final pending = Completer<List<TagStat>>();
      when(
        () => repo.fetchTagStats(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => pending.future);
      final load = controller.load();
      await Future<void>.delayed(Duration.zero);

      controller.dispose();
      pending.complete(const []);
      await expectLater(load, completes);
    });
  });

  test(
    'analyticsControllerProvider starts over after a collection switch',
    () async {
      final repo = _MockAnalyticsRepository();
      _stubAll(repo);
      final container = ProviderContainer(
        overrides: [analyticsRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      container.read(activeGroupIdProvider.notifier).state = 'a';
      final sub = container.listen(analyticsControllerProvider, (_, _) {});
      final before = container.read(analyticsControllerProvider.notifier);

      container.read(activeGroupIdProvider.notifier).state = 'b';
      await Future<void>.delayed(Duration.zero);
      expect(
        container.read(analyticsControllerProvider.notifier),
        isNot(before),
      );
      sub.close();
    },
  );
}
