import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

void main() {
  late _MockDio dio;
  late PrintingRepository repo;

  setUp(() {
    dio = _MockDio();
    repo = PrintingRepository(dio);
  });

  setUpAll(() {
    registerFallbackValue(_options());
    registerFallbackValue(Options());
  });

  group('fetchSpools', () {
    test('parses envelope + applies archived query', () async {
      when(
        () => dio.get<dynamic>(
          any(),
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final qp =
            invocation.namedArguments[#queryParameters]
                as Map<String, dynamic>?;
        expect(qp?['archived'], false);
        // Without all=true the backend pages at 50 spools.
        expect(qp?['all'], true);
        return _resp<dynamic>(<String, dynamic>{
          'items': <Map<String, dynamic>>[
            {
              'id': 'spool-1',
              'materialId': 'mat-1',
              'weightTotal': 1000.0,
              'weightRemaining': 1000.0,
              'percentRemaining': 100.0,
              'archived': false,
            },
          ],
          'total': 1,
        });
      });

      final result = await repo.fetchSpools(archived: false);
      expect(result, hasLength(1));
    });
  });

  group('createSpool', () {
    test('sends SpoolCreate.toJson()', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'spool-1',
          'materialId': 'mat-1',
          'weightTotal': 1000.0,
          'weightRemaining': 1000.0,
          'percentRemaining': 100.0,
        });
      });

      await repo.createSpool(
        SpoolCreate(
          materialId: 'mat-1',
          weightTotal: 1000.0,
          weightUsed: 0,
          emptySpoolWeight: 230.0,
        ),
      );

      expect(captured!['materialId'], 'mat-1');
      expect(captured!['weightTotal'], 1000.0);
      expect(captured!['weightUsed'], 0);
      expect(captured!['emptySpoolWeight'], 230.0);
    });
  });

  group('updateSpool', () {
    test(
      'routes body through spoolUpdateToJson — sets only weightTotal',
      () async {
        Map<String, dynamic>? captured;
        when(
          () => dio.put<Map<String, dynamic>>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((invocation) async {
          captured = invocation.namedArguments[#data] as Map<String, dynamic>;
          return _resp<Map<String, dynamic>>(<String, dynamic>{
            'id': 'spool-1',
            'materialId': 'mat-1',
            'weightTotal': 500.0,
            'weightRemaining': 500.0,
            'percentRemaining': 100.0,
          });
        });

        await repo.updateSpool('spool-1', SpoolUpdate(weightTotal: 500.0));

        expect(captured!['weightTotal'], 500.0);
        expect(captured!.containsKey('locationId'), isFalse);
        expect(captured!.containsKey('extraFields'), isFalse);
      },
    );

    test('clearLocationId emits locationId: null only (PRT3)', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'spool-1',
          'materialId': 'mat-1',
          'weightTotal': 0,
          'weightRemaining': 0,
          'percentRemaining': 0,
        });
      });

      await repo.updateSpool('spool-1', SpoolUpdate(clearLocationId: true));

      expect(captured!.containsKey('locationId'), isTrue);
      expect(captured!['locationId'], isNull);
      expect(captured!.containsKey('clearLocationId'), isFalse);
    });
  });

  group('adjustSpoolWeight', () {
    test('sends WeightAdjustment to /spools/{id}/adjust-weight', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.patch<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'id': 'spool-1',
          'materialId': 'mat-1',
          'weightTotal': 1000.0,
          'weightUsed': 250.0,
          'weightRemaining': 750.0,
          'percentRemaining': 75.0,
        });
      });

      await repo.adjustSpoolWeight(
        'spool-1',
        WeightAdjustment(weightUsed: 250.0),
      );

      expect(captured!['weightUsed'], 250.0);
      verify(
        () => dio.patch<Map<String, dynamic>>(
          PrintingApiPaths.spoolAdjustWeight('spool-1'),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('bulkDeleteSpools — wire shape', () {
    test('sends {action: "delete", ids: [...]} — NOT {spoolIds}', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'affected': 2,
          'requested': 2,
        });
      });

      final r = await repo.bulkDeleteSpools(['spool-1', 'spool-2']);
      expect(r.affected, 2);
      expect(captured!['action'], 'delete');
      expect(captured!['ids'], ['spool-1', 'spool-2']);
      expect(captured!.containsKey('spoolIds'), isFalse);
    });

    test('affected=0 for foreign IDs is by design (divergence #1)', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{
          'affected': 0,
          'requested': 3,
        }),
      );

      final r = await repo.bulkDeleteSpools(const [
        'foreign-1',
        'foreign-2',
        'foreign-3',
      ]);
      expect(r.affected, 0);
      expect(r.requested, 3);
    });
  });

  group('bulkUpdateSpools — archive / unarchive', () {
    test('sends {action: "archive", ids} and parses affected', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'affected': 2,
          'requested': 2,
        });
      });

      final r = await repo.bulkUpdateSpools('archive', ['s1', 's2']);
      expect(r.affected, 2);
      expect(captured!['action'], 'archive');
      expect(captured!['ids'], ['s1', 's2']);
    });

    test('sends {action: "unarchive", ids}', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'affected': 1,
          'requested': 1,
        });
      });

      final r = await repo.bulkUpdateSpools('unarchive', ['s1']);
      expect(r.affected, 1);
      expect(captured!['action'], 'unarchive');
      expect(captured!['ids'], ['s1']);
    });
  });
}
