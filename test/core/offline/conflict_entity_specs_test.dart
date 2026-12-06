import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/api_error_mapper.dart';
import 'package:hoomi_app/core/offline/conflict_entity_specs.dart';
import 'package:hoomi_app/core/offline/version_conflict.dart';
import 'package:dio/dio.dart';

void main() {
  group('diffConflict', () {
    test(
      'lists only differing fields; empty and equal values do not count',
      () {
        final diffs = diffConflict(
          entityType: 'template',
          request: {
            'name': 'Mine',
            'description': '',
            'notes': 'same',
            'defaultQuantity': 2,
            'id': 'ignored',
          },
          current: {
            'name': 'Server',
            'description': null,
            'notes': 'same',
            'defaultQuantity': 2.0,
            'extra': 'only on server',
          },
        );
        expect(diffs.map((d) => d.key), ['name']);
        expect(diffs.single.mine, 'Mine');
        expect(diffs.single.server, 'Server');
      },
    );

    test('request fields the server entity has no counterpart for are '
        'skipped', () {
      final diffs = diffConflict(
        entityType: 'template',
        request: {'name': 'x', 'unknownField': 'y'},
        current: {'name': 'x'},
      );
      expect(diffs, isEmpty);
    });

    test('items: locationId and tagIds are compared with the nested server '
        'objects', () {
      final diffs = diffConflict(
        entityType: 'item',
        request: {
          'name': 'Same',
          'locationId': 'loc-1',
          'tagIds': ['t1', 't2'],
          'skipDuplicateCheck': true,
        },
        current: {
          'name': 'Same',
          'location': {'id': 'loc-2', 'name': 'Attic'},
          'tags': [
            {'id': 't1'},
            {'id': 't2'},
          ],
        },
      );
      expect(diffs.map((d) => d.key), ['locationId']);
      expect(diffs.single.server, 'loc-2');
    });

    test('a date-only value equals the timestamp of the same day', () {
      expect(conflictValuesEqual('2026-05-01', '2026-05-01T00:00:00Z'), isTrue);
      expect(
        conflictValuesEqual('2026-05-01', '2026-05-02T00:00:00Z'),
        isFalse,
      );
    });
  });

  group('mergeConflictRequest', () {
    test('takes the server value only for fields picked as server', () {
      final merged = mergeConflictRequest(
        entityType: 'template',
        request: {'name': 'Mine', 'notes': 'my notes'},
        current: {'name': 'Server', 'notes': 'server notes'},
        picks: {'name': ConflictPick.server, 'notes': ConflictPick.mine},
      );
      expect(merged, {'name': 'Server', 'notes': 'my notes'});
    });
  });

  group('409 body', () {
    DioException conflictResponse(Object? body) => DioException(
      requestOptions: RequestOptions(path: '/items/a'),
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(
        requestOptions: RequestOptions(path: '/items/a'),
        statusCode: 409,
        data: body,
      ),
    );

    test('ApiErrorMapper keeps the body: ConflictException exposes the code '
        'and the current entity', () {
      final mapped = ApiErrorMapper.map(
        conflictResponse({
          'error': 'version conflict',
          'code': 'version_conflict',
          'current': {'id': 'a', 'version': 8},
        }),
      );
      expect(mapped, isA<ConflictException>());
      final conflict = mapped as ConflictException;
      expect(conflict.isVersionConflict, isTrue);
      expect(conflict.code, 'version_conflict');
      expect(conflict.current, {'id': 'a', 'version': 8});
      expect(versionConflictOf(conflict)!.currentVersion, 8);
    });

    test('other 409s are not version conflicts', () {
      final mapped =
          ApiErrorMapper.map(conflictResponse({'error': 'duplicate'}))
              as ConflictException;
      expect(mapped.isVersionConflict, isFalse);
      expect(mapped.current, isNull);
      expect(versionConflictOf(mapped), isNull);
    });

    test('versionConflictOf understands a raw DioException', () {
      final conflict = versionConflictOf(
        conflictResponse({
          'code': 'version_conflict',
          'current': {'version': 3},
        }),
      );
      expect(conflict!.currentVersion, 3);
    });
  });
}
