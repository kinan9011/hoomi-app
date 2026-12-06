/// Pure Homebox JSON → Hoomi `HB.*` items-CSV conversion.
///
/// Two Homebox API generations are understood:
/// - v0.26+ "entities": items and locations are one resource; an item's place
///   is its `parent`, tags are `tags`.
/// - legacy "items": an item has a `location` (and an optional `parent` item),
///   tags are `labels`.
///
/// Everything is read defensively (missing keys, numbers as strings, zero
/// dates) because the shape drifts between Homebox releases.
library;

/// Which Homebox API generation a server speaks.
enum HomeboxApi { entities, items }

/// Hoomi's import reference for a Homebox record. The items import returns
/// `refs[importRef] = hoomiItemId`, which is how photos find their item.
String homeboxImportRef(String homeboxId) => 'homebox:$homeboxId';

/// Fixed columns, in export order. Custom fields follow as `HB.field.<name>`.
const List<String> kHomeboxCsvColumns = <String>[
  'HB.import_ref',
  'HB.location',
  'HB.tags',
  'HB.asset_id',
  'HB.archived',
  'HB.url',
  'HB.name',
  'HB.quantity',
  'HB.description',
  'HB.insured',
  'HB.notes',
  'HB.purchase_price',
  'HB.purchase_from',
  'HB.purchase_time',
  'HB.manufacturer',
  'HB.model_number',
  'HB.serial_number',
  'HB.lifetime_warranty',
  'HB.warranty_expires',
  'HB.warranty_details',
  'HB.sold_to',
  'HB.sold_price',
  'HB.sold_time',
  'HB.sold_notes',
];

/// True for a record that is a location rather than an item (entities API).
bool isHomeboxLocation(Map<String, dynamic> e) {
  if (e['isLocation'] == true) return true;
  final type = e['entityType'];
  if (type is Map && type['isLocation'] == true) return true;
  return e['type'] == 'location';
}

/// Location hierarchy from `/locations/tree` or `/entities/tree`:
/// `[{id, name, type?, children: [...]}]`.
class HomeboxLocationIndex {
  HomeboxLocationIndex._(this._names, this._parents);

  factory HomeboxLocationIndex.fromTree(Object? tree) {
    final names = <String, String>{};
    final parents = <String, String?>{};
    void walk(Object? nodes, String? parentId) {
      if (nodes is! List) return;
      for (final n in nodes) {
        if (n is! Map) continue;
        final node = Map<String, dynamic>.from(n);
        // Items sit in the tree only when it was asked for them; they are
        // never part of a location path.
        final type = node['type'];
        final isItem = type == 'item' || type == 'entity';
        final id = _str(node['id']);
        if (isItem || id.isEmpty) continue;
        names[id] = _str(node['name']);
        parents[id] = parentId;
        walk(node['children'], id);
      }
    }

    walk(tree, null);
    return HomeboxLocationIndex._(names, parents);
  }

  final Map<String, String> _names;
  final Map<String, String?> _parents;

  bool contains(String id) => _names.containsKey(id);

  /// Names from the root location down to [id]; empty when unknown.
  List<String> pathOf(String id) {
    final path = <String>[];
    String? cur = id;
    var guard = 0;
    while (cur != null && _names.containsKey(cur) && guard++ < 64) {
      path.add(_names[cur]!);
      cur = _parents[cur];
    }
    return path.reversed.toList();
  }
}

/// One file attached to a Homebox item.
class HomeboxAttachment {
  const HomeboxAttachment({
    required this.id,
    required this.type,
    required this.primary,
    required this.title,
    required this.path,
  });

  final String id;

  /// Hoomi attachment type: photo, manual, warranty, receipt or attachment.
  final String type;
  final bool primary;
  final String title;
  final String path;
}

const Set<String> _hoomiAttachmentTypes = {
  'photo',
  'manual',
  'warranty',
  'receipt',
  'attachment',
};

/// Attachments of an item detail. Homebox's generated `thumbnail` entries are
/// skipped (Hoomi makes its own).
List<HomeboxAttachment> homeboxAttachmentsOf(Map<String, dynamic> item) {
  final raw = item['attachments'];
  if (raw is! List) return const [];
  final out = <HomeboxAttachment>[];
  for (final a in raw) {
    if (a is! Map) continue;
    final id = _str(a['id']);
    final type = _str(a['type']).toLowerCase();
    if (id.isEmpty || type == 'thumbnail') continue;
    out.add(
      HomeboxAttachment(
        id: id,
        type: _hoomiAttachmentTypes.contains(type) ? type : 'attachment',
        primary: a['primary'] == true,
        title: _str(a['title']),
        path: _str(a['path']),
      ),
    );
  }
  return out;
}

/// Result of [buildHomeboxCsv].
class HomeboxCsv {
  const HomeboxCsv({
    required this.csv,
    required this.rowCount,
    required this.skipped,
  });

  final String csv;
  final int rowCount;

  /// Records left out (no name, or a duplicate id).
  final List<String> skipped;
}

/// Builds the `HB.*` CSV for [items] (item detail objects; locations in the
/// list are ignored). [locations] resolves the `A / B / C` location path.
/// [tagNames] maps a tag id to its name for servers that list bare ids.
HomeboxCsv buildHomeboxCsv(
  List<Map<String, dynamic>> items,
  HomeboxLocationIndex locations, {
  Map<String, String> tagNames = const {},
}) {
  final real = [
    for (final i in items)
      if (!isHomeboxLocation(i)) i,
  ];
  final byId = {for (final i in real) _str(i['id']): i};
  final fieldNames = <String>[];
  final fieldSeen = <String>{};
  final rows = <Map<String, String>>[];
  final skipped = <String>[];
  final seen = <String>{};

  for (final item in real) {
    final id = _str(item['id']);
    final name = _str(item['name']).trim();
    if (id.isEmpty || name.isEmpty || !seen.add(id)) {
      skipped.add(name.isEmpty ? id : name);
      continue;
    }
    final fields = _customFields(item);
    for (final f in fields.keys) {
      if (fieldSeen.add(f)) fieldNames.add(f);
    }
    rows.add({
      'HB.import_ref': homeboxImportRef(id),
      'HB.location': _locationPath(item, byId, locations).join(' / '),
      'HB.tags': _tags(item, tagNames).join(';'),
      'HB.asset_id': _assetId(item['assetId']),
      'HB.archived': _bool(item['archived']),
      'HB.url': _str(item['url']),
      'HB.name': name,
      'HB.quantity': _quantity(item['quantity']),
      'HB.description': _str(item['description']),
      'HB.insured': _bool(item['insured']),
      'HB.notes': _str(item['notes']),
      'HB.purchase_price': _price(item['purchasePrice']),
      'HB.purchase_from': _str(item['purchaseFrom']),
      'HB.purchase_time': _date(item['purchaseTime']),
      'HB.manufacturer': _str(item['manufacturer']),
      'HB.model_number': _str(item['modelNumber']),
      'HB.serial_number': _str(item['serialNumber']),
      'HB.lifetime_warranty': _bool(item['lifetimeWarranty']),
      'HB.warranty_expires': _date(item['warrantyExpires']),
      'HB.warranty_details': _str(item['warrantyDetails']),
      'HB.sold_to': _str(item['soldTo']),
      'HB.sold_price': _price(item['soldPrice']),
      'HB.sold_time': _date(item['soldTime']),
      'HB.sold_notes': _str(item['soldNotes']),
      for (final e in fields.entries) 'HB.field.${e.key}': e.value,
    });
  }

  final header = [
    ...kHomeboxCsvColumns,
    for (final f in fieldNames) 'HB.field.$f',
  ];
  final out = StringBuffer(_csvLine(header));
  for (final row in rows) {
    out.write('\n');
    out.write(_csvLine([for (final h in header) row[h] ?? '']));
  }
  return HomeboxCsv(
    csv: out.toString(),
    rowCount: rows.length,
    skipped: skipped,
  );
}

// ── helpers ────────────────────────────────────────────────────────────────

String _str(Object? v) => switch (v) {
  null => '',
  String s => s,
  num n => n.toString(),
  bool b => b.toString(),
  _ => '',
};

String _bool(Object? v) => v == true || v == 'true' ? 'true' : 'false';

String _quantity(Object? v) {
  final n = v is num ? v.round() : int.tryParse(_str(v));
  return (n == null || n < 1) ? '1' : '$n';
}

String _price(Object? v) {
  final n = v is num ? v : num.tryParse(_str(v));
  if (n == null || n == 0) return '';
  return n.toString();
}

/// `YYYY-MM-DD` from an ISO timestamp; Homebox's zero time is no date.
String _date(Object? v) {
  final s = _str(v).trim();
  if (s.isEmpty || s.startsWith('0001-') || s.startsWith('0000-')) return '';
  final m = RegExp(r'^\d{4}-\d{2}-\d{2}').firstMatch(s);
  return m?.group(0) ?? s;
}

/// Homebox asset ids look like `000-123`; `0` / `000-000` mean none.
String _assetId(Object? v) {
  final s = _str(v).trim();
  final digits = s.replaceAll('-', '');
  if (digits.isEmpty || int.tryParse(digits) == 0) return '';
  return s;
}

List<String> _tags(Map<String, dynamic> item, Map<String, String> tagNames) {
  final raw = item['tags'] is List ? item['tags'] : item['labels'];
  if (raw is! List) return const [];
  final out = <String>[];
  for (final t in raw) {
    var name = switch (t) {
      Map m => _str(m['name']),
      String s => tagNames[s] ?? s,
      _ => '',
    };
    // `;` separates tags in the CSV.
    name = name.replaceAll(';', ',').trim();
    if (name.isNotEmpty && !out.contains(name)) out.add(name);
  }
  return out;
}

/// Location path of [item]: its `location` (legacy) or `parent` (entities).
/// A parent that is itself an item is followed up to its location.
List<String> _locationPath(
  Map<String, dynamic> item,
  Map<String, Map<String, dynamic>> byId,
  HomeboxLocationIndex locations,
) {
  var cur = item;
  for (var depth = 0; depth < 16; depth++) {
    final ref = cur['location'] is Map ? cur['location'] : cur['parent'];
    if (ref is! Map) return const [];
    final id = _str(ref['id']);
    if (locations.contains(id)) return locations.pathOf(id);
    final parentItem = byId[id];
    if (parentItem != null && !identical(parentItem, cur)) {
      cur = parentItem;
      continue;
    }
    final name = _str(ref['name']).trim();
    return name.isEmpty ? const [] : [name];
  }
  return const [];
}

/// Custom fields as `name → value` (insertion order kept). Empty values are
/// dropped so they don't create blank columns.
Map<String, String> _customFields(Map<String, dynamic> item) {
  final raw = item['fields'];
  final out = <String, String>{};
  if (raw is! List) return out;
  for (final f in raw) {
    if (f is! Map) continue;
    final name = _str(f['name']).trim();
    if (name.isEmpty) continue;
    final value = switch (_str(f['type']).toLowerCase()) {
      'number' => _number(f['numberValue']),
      'boolean' => _str(f['booleanValue']),
      'time' => _date(f['timeValue']),
      _ => _str(f['textValue']),
    };
    final v = value.isNotEmpty
        ? value
        : [
            _str(f['textValue']),
            _number(f['numberValue']),
          ].firstWhere((s) => s.isNotEmpty && s != '0', orElse: () => '');
    if (v.isNotEmpty) out[name] = v;
  }
  return out;
}

String _number(Object? v) {
  if (v is num) return v == v.roundToDouble() ? v.toInt().toString() : '$v';
  return _str(v);
}

String _csvLine(List<String> cells) => cells.map(_csvCell).join(',');

String _csvCell(String s) {
  if (s.contains(RegExp(r'[",\r\n]'))) {
    return '"${s.replaceAll('"', '""')}"';
  }
  return s;
}
