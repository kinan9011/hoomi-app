import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSectionStatus;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    show ItemSummary;
import 'package:mocktail/mocktail.dart';

class MockAnalyticsRepository extends Mock implements AnalyticsRepository {}

void _stubAllMethods(MockAnalyticsRepository mock) {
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
  ).thenAnswer((_) async => const ActiveLendingResponse(count: 0, items: []));
  when(
    () => mock.fetchMaintenanceCosts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
  when(
    () => mock.fetchPurchasePrice(
      start: any(named: 'start'),
      end: any(named: 'end'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => const ValueOverTime(
      priceAtStart: 0,
      priceAtEnd: 0,
      start: null,
      end: null,
      entries: [],
    ),
  );
}

void main() {
  late MockAnalyticsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockAnalyticsRepository();
  });

  tearDown(() {
    container.dispose();
  });

  // ANLT-01: Initial state has 7 sections all DashboardSectionStatus.initial
  test('ANLT-01: initial state has 7 sections all initial', () {
    container = ProviderContainer(
      overrides: [
        analyticsControllerProvider.overrideWith(
          (ref) => AnalyticsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );

    final state = container.read(analyticsControllerProvider);

    expect(state.tagStats.status, DashboardSectionStatus.initial);
    expect(state.locationStats.status, DashboardSectionStatus.initial);
    expect(state.mostExpensive.status, DashboardSectionStatus.initial);
    expect(state.warrantyExpiring.status, DashboardSectionStatus.initial);
    expect(state.activeLending.status, DashboardSectionStatus.initial);
    expect(state.maintenanceCosts.status, DashboardSectionStatus.initial);
    expect(state.valueOverTime.status, DashboardSectionStatus.initial);
  });

  // ANLT-02: load() calls all 7 repository methods
  test('ANLT-02: load() calls all 7 repository methods', () async {
    _stubAllMethods(mockRepo);

    container = ProviderContainer(
      overrides: [
        analyticsControllerProvider.overrideWith(
          (ref) => AnalyticsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();

    verify(
      () => mockRepo.fetchTagStats(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verify(
      () => mockRepo.fetchLocationStats(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verify(
      () => mockRepo.fetchMostExpensive(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verify(
      () => mockRepo.fetchWarrantyExpiring(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => mockRepo.fetchActiveLending(cancelToken: any(named: 'cancelToken')),
    ).called(1);
    verify(
      () => mockRepo.fetchMaintenanceCosts(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => mockRepo.fetchPurchasePrice(
        start: any(named: 'start'),
        end: any(named: 'end'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  // ANLT-03: Per-section failure isolates — others still loaded
  test('ANLT-03: per-section failure leaves other sections loaded', () async {
    when(
      () => mockRepo.fetchTagStats(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('network error'));
    when(
      () => mockRepo.fetchLocationStats(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => <LocationStat>[]);
    when(
      () => mockRepo.fetchMostExpensive(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchWarrantyExpiring(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchActiveLending(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const ActiveLendingResponse(count: 0, items: []));
    when(
      () => mockRepo.fetchMaintenanceCosts(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
    when(
      () => mockRepo.fetchPurchasePrice(
        start: any(named: 'start'),
        end: any(named: 'end'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const ValueOverTime(
        priceAtStart: 0,
        priceAtEnd: 0,
        start: null,
        end: null,
        entries: [],
      ),
    );

    container = ProviderContainer(
      overrides: [
        analyticsControllerProvider.overrideWith(
          (ref) => AnalyticsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();

    final state = container.read(analyticsControllerProvider);
    expect(state.tagStats.status, DashboardSectionStatus.failure);
    expect(state.locationStats.status, DashboardSectionStatus.empty);
  });

  // ANLT-04: setPeriod() triggers only valueOverTime reload
  test('ANLT-04: setPeriod() triggers only valueOverTime reload', () async {
    _stubAllMethods(mockRepo);

    container = ProviderContainer(
      overrides: [
        analyticsControllerProvider.overrideWith(
          (ref) => AnalyticsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();
    await controller.setPeriod(AnalyticsPeriod.oneMonth);

    // fetchPurchasePrice called twice (load + setPeriod); others only once
    verify(
      () => mockRepo.fetchPurchasePrice(
        start: any(named: 'start'),
        end: any(named: 'end'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(2);
    verify(
      () => mockRepo.fetchTagStats(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  // ANLT-05: refresh() sets isRefreshing true then false
  test('ANLT-05: refresh() sets isRefreshing true then false', () async {
    _stubAllMethods(mockRepo);

    container = ProviderContainer(
      overrides: [
        analyticsControllerProvider.overrideWith(
          (ref) => AnalyticsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();

    bool sawRefreshing = false;
    container.listen(analyticsControllerProvider, (prev, next) {
      if (next.isRefreshing) sawRefreshing = true;
    });

    await controller.refresh();

    expect(sawRefreshing, isTrue);
    expect(container.read(analyticsControllerProvider).isRefreshing, isFalse);
  });
}
