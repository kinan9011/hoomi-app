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

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    cancelToken = CancelToken();
    controller = WardrobeDashboardController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  test('initial state is initial', () {
    expect(controller.state.status, WardrobeDashboardStatus.initial);
  });

  test('load populates item count and today-worn count', () async {
    when(
      () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeItem(
          id: 'i1',
          groupId: 'g',
          name: 'Blazer',
          attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
        ),
        WardrobeItem(
          id: 'i2',
          groupId: 'g',
          name: 'Shoes',
          attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
        ),
      ],
    );
    when(
      () => repository.fetchToday(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeTodayResponse(
        items: [
          WardrobeTodayItem(profileId: 'p1', itemId: 'i1', name: 'Blazer'),
        ],
      ),
    );

    await controller.load();

    expect(controller.state.status, WardrobeDashboardStatus.loaded);
    expect(controller.state.itemCount, 2);
    expect(controller.state.todayWornCount, 1);
  });

  test('load sets failure state on error', () async {
    when(
      () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('network error'));

    await controller.load();

    expect(controller.state.status, WardrobeDashboardStatus.failure);
    expect(controller.state.error, isNotNull);
  });

  test('refresh clears a previous error on success', () async {
    when(
      () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    await controller.load();
    expect(controller.state.status, WardrobeDashboardStatus.failure);

    when(
      () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    when(
      () => repository.fetchToday(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeTodayResponse());

    await controller.refresh();

    expect(controller.state.status, WardrobeDashboardStatus.loaded);
    expect(controller.state.error, isNull);
    expect(controller.state.isRefreshing, isFalse);
  });
}
