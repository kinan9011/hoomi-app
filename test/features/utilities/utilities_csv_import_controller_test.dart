import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/features/utilities/data/utilities_csv_import_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:dio/dio.dart';

class MockRepo extends Mock implements UtilitiesRepository {}

class MockDio extends Mock implements Dio {}

void main() {
  late ProviderContainer container;
  late MockRepo repo;

  setUp(() {
    repo = MockRepo();
    container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(MockDio()),
        utilitiesRepositoryProvider.overrideWithValue(repo),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('UtilitiesCsvImportController', () {
    test('CSV-01: missing required header column yields failure', () async {
      final ctrl = container.read(csvImportControllerProvider.notifier);
      final result = await ctrl.importFromText('m1', 'foo,bar\n1,2\n');

      expect(result.status, CsvImportStatus.failure);
      expect(result.error, isA<CsvImportHeaderException>());
    });

    test('CSV-02: empty body sets failure with zero totals', () async {
      final ctrl = container.read(csvImportControllerProvider.notifier);
      final result = await ctrl.importFromText(
        'm1',
        'readingAt,value,readingType\n',
      );

      expect(result.status, CsvImportStatus.failure);
      expect(result.total, 0);
    });

    test(
      'CSV-03: valid rows sum imported across repository responses',
      () async {
        when(
          () => repo.importReadings(
            'm1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => ImportReadingsResult(imported: 2, failed: const []),
        );

        final ctrl = container.read(csvImportControllerProvider.notifier);
        final result = await ctrl.importFromText(
          'm1',
          'readingAt,value,readingType\n'
              '2026-01-01T00:00:00Z,10.5,cumulative\n'
              '2026-01-02T00:00:00Z,11.0,cumulative\n',
        );

        expect(result.status, CsvImportStatus.success);
        expect(result.imported, 2);
        expect(result.total, 2);
      },
    );

    test('server export (snake_case header) imports back', () async {
      List<dynamic>? sent;
      when(
        () => repo.importReadings(
          'm1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as List<dynamic>;
        return const ImportReadingsResult(imported: 1, failed: []);
      });

      final ctrl = container.read(csvImportControllerProvider.notifier);
      final result = await ctrl.importFromText(
        'm1',
        'reading_at,value,reading_type,unit,source,device_id,note\n'
            '2026-01-01T00:00:00Z,10.5,cumulative,kWh,manual,,hello\n',
      );

      expect(result.status, CsvImportStatus.success);
      expect(sent, hasLength(1));
      expect(sent!.single.note, 'hello');
    });

    test(
      'CSV-04: bad row is reported in failed[] and total still counts it',
      () async {
        when(
          () => repo.importReadings(
            'm1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const ImportReadingsResult(imported: 1, failed: []),
        );

        final ctrl = container.read(csvImportControllerProvider.notifier);
        final result = await ctrl.importFromText(
          'm1',
          'readingAt,value,readingType\n'
              '2026-01-01T00:00:00Z,10.5,cumulative\n'
              'not-a-date,oops,unknown\n',
        );

        expect(result.total, 2);
        expect(result.failed.length, 1);
        expect(result.failed.first.row, 3);
      },
    );

    test(
      'CSV-05: returns {imported, failed[], total} aggregate shape',
      () async {
        when(
          () => repo.importReadings(
            'm1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const ImportReadingsResult(imported: 1, failed: []),
        );

        final ctrl = container.read(csvImportControllerProvider.notifier);
        final result = await ctrl.importFromText(
          'm1',
          'readingAt,value,readingType\n'
              '2026-01-01T00:00:00Z,10.5,cumulative\n',
        );

        expect(result.imported, 1);
        expect(result.failed, isA<List<ImportRowError>>());
        expect(result.total, 1);
      },
    );
  });
}
