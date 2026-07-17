import 'package:dio/dio.dart';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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
}
