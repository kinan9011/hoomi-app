import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/homebox_csv.dart';

/// Minimal RFC 4180 reader: rows of cells, quotes and newlines inside cells.
List<List<String>> parseCsv(String text) {
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;
  for (var i = 0; i < text.length; i++) {
    final c = text[i];
    if (quoted) {
      if (c == '"' && i + 1 < text.length && text[i + 1] == '"') {
        cell.write('"');
        i++;
      } else if (c == '"') {
        quoted = false;
      } else {
        cell.write(c);
      }
    } else if (c == '"') {
      quoted = true;
    } else if (c == ',') {
      row.add(cell.toString());
      cell.clear();
    } else if (c == '\n') {
      row.add(cell.toString());
      cell.clear();
      rows.add(row);
      row = <String>[];
    } else {
      cell.write(c);
    }
  }
  row.add(cell.toString());
  rows.add(row);
  return rows;
}

/// Rows as header → value maps.
List<Map<String, String>> records(String csv) {
  final rows = parseCsv(csv);
  final header = rows.first;
  return [
    for (final r in rows.skip(1))
      {for (var i = 0; i < header.length; i++) header[i]: r[i]},
  ];
}

void main() {
  group('entities API shape (v0.26+)', () {
    final tree = [
      {
        'id': 'loc-home',
        'name': 'Home',
        'type': 'location',
        'children': [
          {
            'id': 'loc-garage',
            'name': 'Garage',
            'type': 'location',
            'children': [
              {'id': 'loc-shelf', 'name': 'Shelf 2', 'type': 'location'},
            ],
          },
        ],
      },
    ];
    final items = <Map<String, dynamic>>[
      {
        'id': 'loc-garage',
        'name': 'Garage',
        'entityType': {'isLocation': true},
      },
      {
        'id': 'i1',
        'name': 'Cordless drill, 18V',
        'description': 'Line one\nLine "two"',
        'quantity': 2,
        'insured': true,
        'archived': false,
        'assetId': '000-042',
        'parent': {'id': 'loc-shelf', 'name': 'Shelf 2'},
        'tags': [
          {'id': 't1', 'name': 'Tools'},
          {'id': 't2', 'name': 'Power; Cordless'},
        ],
        'purchasePrice': 129.5,
        'purchaseTime': '2024-03-05T00:00:00Z',
        'warrantyExpires': '0001-01-01T00:00:00Z',
        'manufacturer': 'Makita',
        'modelNumber': 'XFD',
        'serialNumber': 'SN-1',
        'fields': [
          {'name': 'Voltage', 'type': 'number', 'numberValue': 18},
          {'name': 'Color', 'type': 'text', 'textValue': 'Teal'},
          {'name': 'Empty', 'type': 'text', 'textValue': ''},
        ],
        'attachments': [
          {'id': 'a1', 'type': 'photo', 'primary': true, 'title': 'drill'},
          {'id': 'a2', 'type': 'thumbnail', 'title': 't'},
        ],
      },
      {
        'id': 'i2',
        'name': 'Charger',
        'parent': {'id': 'i1', 'name': 'Cordless drill, 18V'},
        'quantity': 0,
        'assetId': '000-000',
        'purchasePrice': 0,
      },
      {'id': 'i3', 'name': '   '},
    ];

    test('builds one row per item with HB.* columns', () {
      final built = buildHomeboxCsv(items, HomeboxLocationIndex.fromTree(tree));
      expect(built.rowCount, 2);
      expect(built.skipped, ['i3']);
      final rows = records(built.csv);
      final drill = rows.first;
      expect(drill['HB.import_ref'], 'homebox:i1');
      expect(drill['HB.location'], 'Home / Garage / Shelf 2');
      expect(drill['HB.name'], 'Cordless drill, 18V');
      expect(drill['HB.description'], 'Line one\nLine "two"');
      expect(drill['HB.quantity'], '2');
      expect(drill['HB.insured'], 'true');
      expect(drill['HB.archived'], 'false');
      expect(drill['HB.asset_id'], '000-042');
      expect(drill['HB.tags'], 'Tools;Power, Cordless');
      expect(drill['HB.purchase_price'], '129.5');
      expect(drill['HB.purchase_time'], '2024-03-05');
      expect(drill['HB.warranty_expires'], '');
      expect(drill['HB.manufacturer'], 'Makita');
      expect(drill['HB.model_number'], 'XFD');
      expect(drill['HB.serial_number'], 'SN-1');
      expect(drill['HB.field.Voltage'], '18');
      expect(drill['HB.field.Color'], 'Teal');
      expect(drill.containsKey('HB.field.Empty'), isFalse);
    });

    test(
      'location entities are not rows; items inside items inherit place',
      () {
        final built = buildHomeboxCsv(
          items,
          HomeboxLocationIndex.fromTree(tree),
        );
        final rows = records(built.csv);
        expect(rows.map((r) => r['HB.name']), isNot(contains('Garage')));
        final charger = rows.last;
        expect(charger['HB.location'], 'Home / Garage / Shelf 2');
        expect(charger['HB.quantity'], '1');
        expect(charger['HB.asset_id'], '');
        expect(charger['HB.purchase_price'], '');
        expect(charger['HB.field.Voltage'], '');
      },
    );

    test('header has the fixed columns then custom fields', () {
      final built = buildHomeboxCsv(items, HomeboxLocationIndex.fromTree(tree));
      final header = parseCsv(built.csv).first;
      expect(header.take(kHomeboxCsvColumns.length), kHomeboxCsvColumns);
      expect(header.skip(kHomeboxCsvColumns.length), [
        'HB.field.Voltage',
        'HB.field.Color',
      ]);
    });

    test('attachments skip thumbnails and map types', () {
      final files = homeboxAttachmentsOf(items[1]);
      expect(files, hasLength(1));
      expect(files.single.id, 'a1');
      expect(files.single.type, 'photo');
      expect(files.single.primary, isTrue);
    });
  });

  group('legacy items API shape', () {
    final tree = [
      {
        'id': 'l1',
        'name': 'Kitchen',
        'children': [
          {'id': 'l2', 'name': 'Drawer'},
        ],
      },
    ];
    final items = <Map<String, dynamic>>[
      {
        'id': 'x1',
        'name': 'Whisk',
        'quantity': 3,
        'location': {'id': 'l2', 'name': 'Drawer'},
        'labels': [
          {'id': 'b1', 'name': 'Cooking'},
        ],
        'assetId': 7,
        'lifetimeWarranty': true,
        'soldTime': '2023-01-02T10:00:00Z',
        'soldPrice': 4,
        'fields': [
          {'name': 'Packed', 'type': 'boolean', 'booleanValue': true},
          {
            'name': 'Since',
            'type': 'time',
            'timeValue': '2020-05-06T00:00:00Z',
          },
        ],
        'attachments': [
          {'id': 'p1', 'type': 'manual', 'title': 'Manual', 'path': 'a/b.pdf'},
          {'id': 'p2', 'type': 'weird', 'title': 'x'},
        ],
      },
      {
        'id': 'x2',
        'name': 'Spatula',
        'location': {'id': 'unknown', 'name': 'Loose'},
        'labels': ['b1'],
      },
      {'id': 'x3', 'name': 'Orphan'},
    ];

    test('uses location, labels and keeps ids/names resolvable', () {
      final built = buildHomeboxCsv(
        items,
        HomeboxLocationIndex.fromTree(tree),
        tagNames: {'b1': 'Cooking'},
      );
      final rows = records(built.csv);
      expect(rows, hasLength(3));
      expect(rows[0]['HB.location'], 'Kitchen / Drawer');
      expect(rows[0]['HB.tags'], 'Cooking');
      expect(rows[0]['HB.asset_id'], '7');
      expect(rows[0]['HB.lifetime_warranty'], 'true');
      expect(rows[0]['HB.sold_time'], '2023-01-02');
      expect(rows[0]['HB.sold_price'], '4');
      expect(rows[0]['HB.field.Packed'], 'true');
      expect(rows[0]['HB.field.Since'], '2020-05-06');
      // A location the tree doesn't know falls back to its own name.
      expect(rows[1]['HB.location'], 'Loose');
      expect(rows[1]['HB.tags'], 'Cooking');
      expect(rows[2]['HB.location'], '');
    });

    test('unknown attachment types become plain attachments', () {
      final files = homeboxAttachmentsOf(items.first);
      expect(files.map((f) => f.type), ['manual', 'attachment']);
    });
  });

  test('empty input is a header-only CSV', () {
    final built = buildHomeboxCsv(
      const [],
      HomeboxLocationIndex.fromTree(null),
    );
    expect(built.rowCount, 0);
    expect(parseCsv(built.csv), hasLength(1));
  });

  test('duplicate ids are written once', () {
    final built = buildHomeboxCsv([
      {'id': 'a', 'name': 'One'},
      {'id': 'a', 'name': 'One again'},
    ], HomeboxLocationIndex.fromTree(null));
    expect(built.rowCount, 1);
    expect(built.skipped, ['One again']);
  });

  test(
    'import ref format',
    () => expect(homeboxImportRef('abc'), 'homebox:abc'),
  );
}
