import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/features/analytics/data/analytics_controller.dart';
import 'package:hoomi_app/features/analytics/data/analytics_repository.dart';
import 'package:hoomi_app/features/analytics/models/analytics_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSectionStatus;
import 'package:hoomi_app/features/items/models/item_models.dart'
    show ItemSummary;
import 'package:mocktail/mocktail.dart';

class MockAnalyticsRepository extends Mock implements AnalyticsRepository {}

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
          (ref) => AnalyticsController(repository: mockRepo),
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

    fail('not implemented yet — will pass after plan 02-03');
  });

  // ANLT-02: load() calls all 7 repository methods
  test('ANLT-02: load() calls all 7 repository methods', () async {
    when(() => mockRepo.fetchTagStats()).thenAnswer((_) async => <TagStat>[]);
    when(() => mockRepo.fetchLocationStats())
        .thenAnswer((_) async => <LocationStat>[]);
    when(() => mockRepo.fetchMostExpensive())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(() => mockRepo.fetchWarrantyExpiring())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchActiveLending(),
    ).thenAnswer(
      (_) async => ActiveLendingResponse(
        summary: LendingSummary(totalActive: 0, items: []),
      ),
    );
    when(() => mockRepo.fetchMaintenanceCosts())
        .thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
    when(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).thenAnswer((_) async => ValueOverTime(entries: []));

    container = ProviderContainer(
      overrides: [
        analyticsRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();

    verify(() => mockRepo.fetchTagStats()).called(1);
    verify(() => mockRepo.fetchLocationStats()).called(1);
    verify(() => mockRepo.fetchMostExpensive()).called(1);
    verify(() => mockRepo.fetchWarrantyExpiring()).called(1);
    verify(() => mockRepo.fetchActiveLending()).called(1);
    verify(() => mockRepo.fetchMaintenanceCosts()).called(1);
    verify(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).called(1);

    fail('not implemented yet — will pass after plan 02-03');
  });

  // ANLT-03: Per-section failure isolates — others still loaded
  test('ANLT-03: per-section failure leaves other sections loaded', () async {
    when(() => mockRepo.fetchTagStats()).thenThrow(Exception('network error'));
    when(() => mockRepo.fetchLocationStats())
        .thenAnswer((_) async => <LocationStat>[]);
    when(() => mockRepo.fetchMostExpensive())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(() => mockRepo.fetchWarrantyExpiring())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchActiveLending(),
    ).thenAnswer(
      (_) async => ActiveLendingResponse(
        summary: LendingSummary(totalActive: 0, items: []),
      ),
    );
    when(() => mockRepo.fetchMaintenanceCosts())
        .thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
    when(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).thenAnswer((_) async => ValueOverTime(entries: []));

    container = ProviderContainer(
      overrides: [
        analyticsRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();

    final state = container.read(analyticsControllerProvider);
    expect(state.tagStats.status, DashboardSectionStatus.failure);
    expect(state.locationStats.status, DashboardSectionStatus.loaded);

    fail('not implemented yet — will pass after plan 02-03');
  });

  // ANLT-04: setPeriod() triggers only valueOverTime reload
  test('ANLT-04: setPeriod() triggers only valueOverTime reload', () async {
    when(() => mockRepo.fetchTagStats()).thenAnswer((_) async => <TagStat>[]);
    when(() => mockRepo.fetchLocationStats())
        .thenAnswer((_) async => <LocationStat>[]);
    when(() => mockRepo.fetchMostExpensive())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(() => mockRepo.fetchWarrantyExpiring())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchActiveLending(),
    ).thenAnswer(
      (_) async => ActiveLendingResponse(
        summary: LendingSummary(totalActive: 0, items: []),
      ),
    );
    when(() => mockRepo.fetchMaintenanceCosts())
        .thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
    when(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).thenAnswer((_) async => ValueOverTime(entries: []));

    container = ProviderContainer(
      overrides: [
        analyticsRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );

    final controller = container.read(analyticsControllerProvider.notifier);
    await controller.load();
    await controller.setPeriod(AnalyticsPeriod.oneMonth);

    // fetchPurchasePrice called 2nd time (period changed); others stay at 1
    verify(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).called(2);
    verify(() => mockRepo.fetchTagStats()).called(1);

    fail('not implemented yet — will pass after plan 02-03');
  });

  // ANLT-05: refresh() sets isRefreshing true then false
  test('ANLT-05: refresh() sets isRefreshing true then false', () async {
    when(() => mockRepo.fetchTagStats()).thenAnswer((_) async => <TagStat>[]);
    when(() => mockRepo.fetchLocationStats())
        .thenAnswer((_) async => <LocationStat>[]);
    when(() => mockRepo.fetchMostExpensive())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(() => mockRepo.fetchWarrantyExpiring())
        .thenAnswer((_) async => <ItemSummary>[]);
    when(
      () => mockRepo.fetchActiveLending(),
    ).thenAnswer(
      (_) async => ActiveLendingResponse(
        summary: LendingSummary(totalActive: 0, items: []),
      ),
    );
    when(() => mockRepo.fetchMaintenanceCosts())
        .thenAnswer((_) async => <MaintenanceCostByPeriod>[]);
    when(
      () => mockRepo.fetchPurchasePrice(start: any(named: 'start'), end: any(named: 'end')),
    ).thenAnswer((_) async => ValueOverTime(entries: []));

    container = ProviderContainer(
      overrides: [
        analyticsRepositoryProvider.overrideWithValue(mockRepo),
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

    fail('not implemented yet — will pass after plan 02-03');
  });
}
