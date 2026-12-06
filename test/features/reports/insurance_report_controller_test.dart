import 'package:dio/dio.dart';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/reports/ui/controllers/insurance_report_controller.dart';
import 'package:mocktail/mocktail.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late MockReportsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockReportsRepository();
  });
  tearDown(() {
    container.dispose();
  });

  // RPT-02: generate() calls getInsurancePdf with correct params
  test('RPT-02: generate() calls getInsurancePdf with correct params', () async {
    when(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));

    container = ProviderContainer(
      overrides: [
        insuranceReportControllerProvider.overrideWith(
          (ref) => InsuranceReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final controller = container.read(
      insuranceReportControllerProvider.notifier,
    );

    // Add a location and tag, enable insuredOnly to test param forwarding
    controller.toggleLocation('loc-1');
    controller.toggleTag('tag-1');
    controller.setInsuredOnly(true);

    // generate() will call repo then attempt to share — share throws in test env
    // We catch the error but verify the repo WAS called with correct params.
    await controller.generate().catchError((_) {});

    verify(
      () => mockRepo.getInsurancePdf(
        locationIds: ['loc-1'],
        tagIds: ['tag-1'],
        insuredOnly: true,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('generate() forwards the app language to the PDF (RPT2)', () async {
    when(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        lang: any(named: 'lang'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));
    container = ProviderContainer(
      overrides: [
        insuranceReportControllerProvider.overrideWith(
          (ref) => InsuranceReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    await container
        .read(insuranceReportControllerProvider.notifier)
        .generate(lang: 'de')
        .catchError((_) {});

    verify(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        lang: 'de',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('RPT-02b: initial state has isLoading false and no error', () {
    container = ProviderContainer(
      overrides: [
        insuranceReportControllerProvider.overrideWith(
          (ref) => InsuranceReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final state = container.read(insuranceReportControllerProvider);
    expect(state.isLoading, false);
    expect(state.error, isNull);
    expect(state.selectedLocationIds, isEmpty);
    expect(state.selectedTagIds, isEmpty);
    expect(state.insuredOnly, false);
  });

  test('RPT-02c: toggleLocation adds and removes IDs correctly', () {
    container = ProviderContainer(
      overrides: [
        insuranceReportControllerProvider.overrideWith(
          (ref) => InsuranceReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final controller = container.read(
      insuranceReportControllerProvider.notifier,
    );

    controller.toggleLocation('loc-1');
    expect(
      container.read(insuranceReportControllerProvider).selectedLocationIds,
      contains('loc-1'),
    );

    controller.toggleLocation('loc-1');
    expect(
      container.read(insuranceReportControllerProvider).selectedLocationIds,
      isNot(contains('loc-1')),
    );
  });

  test('RPT-02d: copyWith(error: null) clears error field', () {
    const state = InsuranceReportState(error: 'some error');
    final cleared = state.copyWith(error: null);
    expect(cleared.error, isNull);
  });

  test('RPT-02e: generate() sets error on repository failure', () async {
    when(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('network error'));

    container = ProviderContainer(
      overrides: [
        insuranceReportControllerProvider.overrideWith(
          (ref) => InsuranceReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final controller = container.read(
      insuranceReportControllerProvider.notifier,
    );
    await controller.generate();

    final state = container.read(insuranceReportControllerProvider);
    expect(state.isLoading, false);
    expect(state.error, isNotNull);
  });

  test('setLocations/setTags replace the selection', () {
    final controller = InsuranceReportController(
      repository: mockRepo,
      cancelToken: cancelToken,
    );
    addTearDown(controller.dispose);
    container = ProviderContainer();

    controller.setLocations(['a', 'b']);
    controller.setTags(['t']);
    controller.setLocations(['b']);

    expect(controller.state.selectedLocationIds, ['b']);
    expect(controller.state.selectedTagIds, ['t']);
  });

  test('generate() shares a dated PDF; fallback copy is flagged', () async {
    final shared = <(String, String)>[];
    final controller = InsuranceReportController(
      repository: mockRepo,
      cancelToken: cancelToken,
      clock: () => DateTime(2026, 1, 9),
      share: (bytes, name, {required mimeType, origin}) async {
        shared.add((name, mimeType));
      },
    );
    addTearDown(controller.dispose);
    container = ProviderContainer();

    when(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => Uint8List.fromList([1]));
    await controller.generate();
    expect(shared.single, (
      'hoomi-insurance-report-2026-01-09.pdf',
      'application/pdf',
    ));
    expect(controller.state.cachedCopySavedAt, isNull);

    final savedAt = DateTime(2025, 12, 24);
    when(
      () => mockRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(
      CachedReportFallback(bytes: Uint8List.fromList([2]), savedAt: savedAt),
    );
    await controller.generate();
    expect(shared, hasLength(2));
    expect(controller.state.cachedCopySavedAt, savedAt);
    expect(controller.state.error, isNull);
  });
}
