import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/concurrency.dart';
import 'package:hoomi_app/features/migration/data/source_url.dart';
import 'package:hoomi_app/features/migration/data/spoolman_import.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';

void main() {
  group('normalizeSourceUrl', () {
    test('keeps scheme, host and port; drops /api and trailing slash', () {
      expect(
        normalizeSourceUrl('http://192.168.1.20:7745/'),
        'http://192.168.1.20:7745',
      );
      expect(
        normalizeSourceUrl('https://hb.example.com/api/v1/'),
        'https://hb.example.com',
      );
      expect(
        normalizeSourceUrl('https://example.com/homebox/api'),
        'https://example.com/homebox',
      );
    });

    test('guesses http for LAN hosts and https otherwise', () {
      expect(normalizeSourceUrl('192.168.1.5:7912'), 'http://192.168.1.5:7912');
      expect(normalizeSourceUrl('spoolman.local'), 'http://spoolman.local');
      expect(normalizeSourceUrl('localhost:8000'), 'http://localhost:8000');
      expect(
        normalizeSourceUrl('homebox.example.com'),
        'https://homebox.example.com',
      );
    });

    test('rejects junk', () {
      expect(normalizeSourceUrl(''), isNull);
      expect(normalizeSourceUrl('   '), isNull);
      expect(normalizeSourceUrl('ftp://host'), isNull);
      expect(normalizeSourceUrl('not a url'), isNull);
    });

    test('flags plain http', () {
      expect(isInsecureSourceUrl('http://10.0.0.2'), isTrue);
      expect(isInsecureSourceUrl('https://10.0.0.2'), isFalse);
    });
  });

  group('mapConcurrent', () {
    test('keeps order and never exceeds the limit', () async {
      var running = 0;
      var peak = 0;
      final out = await mapConcurrent<int, int>(
        List.generate(12, (i) => i),
        4,
        (n, _) async {
          peak = peak < ++running ? running : peak;
          await Future<void>.delayed(Duration(milliseconds: 12 - n));
          running--;
          return n * 2;
        },
      );
      expect(out, List.generate(12, (i) => i * 2));
      expect(peak, 4);
    });

    test('rethrows the first failure', () async {
      await expectLater(
        mapConcurrent<int, int>([1, 2, 3], 2, (n, _) async {
          if (n == 2) throw StateError('boom');
          return n;
        }),
        throwsStateError,
      );
    });

    test('empty list', () async {
      expect(await mapConcurrent<int, int>([], 4, (n, _) async => n), isEmpty);
    });
  });

  group('spoolman export', () {
    final spools = [
      {
        'id': 1,
        'location': 'Shelf A',
        'filament': {'id': 1, 'name': 'PLA'},
      },
      {
        'id': 2,
        'location': ' shelf a ',
        'filament': {'id': 1, 'name': 'PLA'},
      },
      {
        'id': 3,
        'location': 'Dry box',
        'filament': {'id': 2, 'name': 'PETG'},
      },
      {
        'id': 4,
        'location': '',
        'filament': {'id': 2, 'name': 'PETG'},
      },
      {
        'id': 5,
        'filament': {'id': 2, 'name': 'PETG'},
      },
    ];

    test('parses an array or {spools: []}', () {
      expect(parseSpoolmanExport(jsonEncode(spools)), hasLength(5));
      expect(parseSpoolmanExport(jsonEncode({'spools': spools})), hasLength(5));
      expect(parseSpoolmanExport('[]'), isEmpty);
    });

    test('rejects things that are not spools', () {
      expect(() => parseSpoolmanExport('nope'), throwsFormatException);
      expect(() => parseSpoolmanExport('{"a":1}'), throwsFormatException);
      expect(
        () => parseSpoolmanExport('[{"id":1,"name":"x"}]'),
        throwsFormatException,
      );
    });

    test('collects distinct locations with counts, first spelling wins', () {
      final uses = collectSpoolmanLocations(
        parseSpoolmanExport(jsonEncode(spools)),
      );
      expect([for (final u in uses) u.name], ['Shelf A', 'Dry box']);
      expect([for (final u in uses) u.spoolCount], [2, 1]);
    });

    test('no locations at all', () {
      expect(
        collectSpoolmanLocations([
          {'id': 1, 'filament': <String, dynamic>{}},
        ]),
        isEmpty,
      );
    });

    test('matches existing Hoomi locations by name, ignoring case', () {
      final map = matchLocationsByName(
        ['Shelf A', 'Dry box', 'Attic'],
        [
          (id: 'u1', name: 'shelf a'),
          (id: 'u2', name: 'Dry Box '),
          (id: 'u3', name: 'Garage'),
        ],
      );
      expect(map, {'Shelf A': 'u1', 'Dry box': 'u2'});
    });
  });

  group('import results', () {
    test('ImportSummary is lenient', () {
      final s = ImportSummary.fromJson({
        'imported': 3,
        'skipped': '2',
        'errors': ['a', 5],
      });
      expect([s.imported, s.skipped], [3, 2]);
      expect(s.errors, ['a', '5']);
      expect(ImportSummary.fromJson(const {}).imported, 0);
    });

    test('items import tolerates servers without refs', () {
      expect(ItemsImportResult.fromResponse({'count': 4}).refs, isEmpty);
      final r = ItemsImportResult.fromResponse({
        'count': 2,
        'refs': {'homebox:a': 'u-1', 'bad': 5},
      });
      expect(r.count, 2);
      expect(r.refs, {'homebox:a': 'u-1'});
      expect(ItemsImportResult.fromResponse(null).count, 0);
    });
  });
}
