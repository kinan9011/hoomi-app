import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_dashboard_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

void main() {
  late _MockWardrobeItemsRepository repository;
  late CancelToken cancelToken;
  late WardrobeDashboardController controller;

  final now = DateTime(2026, 10, 13, 15);

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    cancelToken = CancelToken();
    controller = WardrobeDashboardController(
      repository: repository,
      cancelToken: cancelToken,
      clock: () => now,
    );
  });

  tearDown(() => controller.dispose());

  test('initial state is initial', () {
    expect(controller.state.status, WardrobeDashboardStatus.initial);
  });

  test(
    'one /wear/today call yields both counts: every listed item counts '
    'toward the total, worn_today_count > 0 counts as worn today (WR3)',
    () async {
      when(
        () => repository.fetchToday(
          now: any(named: 'now'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeTodayResponse(
          items: [
            WardrobeTodayItem(
              profileId: 'p1',
              itemId: 'i1',
              name: 'Blazer',
              timesWorn: 3,
              wornTodayCount: 2,
              lastWorn: DateTime(2026, 10, 13, 8),
            ),
            WardrobeTodayItem(
              profileId: 'p2',
              itemId: 'i2',
              name: 'Shoes',
              timesWorn: 9,
              lastWorn: DateTime(2026, 10, 12, 23),
            ),
            const WardrobeTodayItem(profileId: 'p3', itemId: 'i3', name: 'Bag'),
          ],
        ),
      );

      await controller.load();

      expect(controller.state.status, WardrobeDashboardStatus.loaded);
      expect(controller.state.itemCount, 3);
      expect(controller.state.todayWornCount, 1);
      verify(
        () => repository.fetchToday(
          now: now,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verifyNever(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      );
    },
  );

  test('load sets failure state on error', () async {
    when(
      () => repository.fetchToday(
        now: any(named: 'now'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('network error'));

    await controller.load();

    expect(controller.state.status, WardrobeDashboardStatus.failure);
    expect(controller.state.error, isNotNull);
  });

  test('refresh clears a previous error on success', () async {
    when(
      () => repository.fetchToday(
        now: any(named: 'now'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('boom'));
    await controller.load();
    expect(controller.state.status, WardrobeDashboardStatus.failure);

    when(
      () => repository.fetchToday(
        now: any(named: 'now'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeTodayResponse());

    await controller.refresh();

    expect(controller.state.status, WardrobeDashboardStatus.loaded);
    expect(controller.state.error, isNull);
    expect(controller.state.isRefreshing, isFalse);
  });
}
