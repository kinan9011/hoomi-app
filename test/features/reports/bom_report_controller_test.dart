import 'package:dio/dio.dart';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/reports/ui/controllers/bom_report_controller.dart';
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

  // RPT-04: download() calls getBomCsv and triggers share
  test('RPT-04: download() calls getBomCsv and triggers share', () async {
    when(
      () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => Uint8List.fromList([65, 66, 67]));

    container = ProviderContainer(
      overrides: [
        bomReportControllerProvider.overrideWith(
          (ref) => BomReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final controller = container.read(bomReportControllerProvider.notifier);

    // download() calls repo then attempts share — share throws in test env.
    // Catch the error and verify repo was called.
    await controller.download().catchError((_) {});

    verify(
      () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('RPT-04b: initial state has isLoading false and no error', () {
    container = ProviderContainer(
      overrides: [
        bomReportControllerProvider.overrideWith(
          (ref) => BomReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final state = container.read(bomReportControllerProvider);
    expect(state.isLoading, false);
    expect(state.error, isNull);
  });

  test('RPT-04c: copyWith(error: null) clears error field', () {
    const state = BomReportState(error: 'some error');
    final cleared = state.copyWith(error: null);
    expect(cleared.error, isNull);
  });

  test('RPT-04d: download() sets error on repository failure', () async {
    when(
      () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('network error'));

    container = ProviderContainer(
      overrides: [
        bomReportControllerProvider.overrideWith(
          (ref) => BomReportController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );

    final controller = container.read(bomReportControllerProvider.notifier);
    await controller.download();

    final state = container.read(bomReportControllerProvider);
    expect(state.isLoading, false);
    expect(state.error, isNotNull);
  });

  group('sharing', () {
    late List<(Uint8List, String, String)> shared;
    late BomReportController controller;

    setUp(() {
      shared = [];
      controller = BomReportController(
        repository: mockRepo,
        cancelToken: cancelToken,
        clock: () => DateTime(2026, 10, 3),
        share: (bytes, name, {required mimeType, origin}) async {
          shared.add((bytes, name, mimeType));
        },
      );
      container = ProviderContainer();
    });

    tearDown(() => controller.dispose());

    test('shares the CSV under a dated file name', () async {
      when(
        () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => Uint8List.fromList([65]));

      await controller.download();

      expect(shared.single.$2, 'hoomi-bill-of-materials-2026-10-03.csv');
      expect(shared.single.$3, 'text/csv');
      expect(controller.state.isLoading, isFalse);
      expect(controller.state.error, isNull);
      expect(controller.state.cachedCopySavedAt, isNull);
    });

    test('network failure with a saved copy shares it and says so', () async {
      final savedAt = DateTime(2026, 9, 1, 10);
      when(
        () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        CachedReportFallback(bytes: Uint8List.fromList([7]), savedAt: savedAt),
      );

      await controller.download();

      expect(shared.single.$1, [7]);
      expect(controller.state.cachedCopySavedAt, savedAt);
      expect(controller.state.error, isNull);
    });

    test('a share failure surfaces as an error', () async {
      when(
        () => mockRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => Uint8List.fromList([65]));
      final failing = BomReportController(
        repository: mockRepo,
        cancelToken: cancelToken,
        share: (bytes, name, {required mimeType, origin}) =>
            Future.error(StateError('no share sheet')),
      );
      addTearDown(failing.dispose);

      await failing.download();

      expect(failing.state.error, isA<StateError>());
      expect(failing.state.isLoading, isFalse);
    });
  });
}
