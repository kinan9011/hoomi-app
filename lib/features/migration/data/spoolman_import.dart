import 'dart:convert';

/// A Spoolman `location` string and how many spools sit in it.
class SpoolmanLocationUse {
  const SpoolmanLocationUse(this.name, this.spoolCount);

  final String name;
  final int spoolCount;
}

/// Parses a Spoolman spool export (`GET /api/v1/export/spools?fmt=json`, or a
/// file saved from it): a JSON array of spools, or `{"spools": [...]}`.
/// Throws [FormatException] when it isn't one.
List<Map<String, dynamic>> parseSpoolmanExport(String json) {
  final Object? data;
  try {
    data = jsonDecode(json);
  } on FormatException {
    throw const FormatException('not JSON');
  }
  return spoolmanSpoolsFrom(data);
}

/// [data] is an already-decoded export body.
List<Map<String, dynamic>> spoolmanSpoolsFrom(Object? data) {
  final list = data is Map ? data['spools'] : data;
  if (list is! List) throw const FormatException('not a spool list');
  final spools = [
    for (final s in list)
      if (s is Map) Map<String, dynamic>.from(s),
  ];
  // A filament object is what tells a spool from some other JSON array.
  if (spools.isNotEmpty && !spools.any((s) => s['filament'] is Map)) {
    throw const FormatException('not a spool list');
  }
  return spools;
}

/// Distinct non-empty `location` strings in first-seen order, trimmed, each
/// with its spool count. Spools differing only in case or surrounding spaces
/// share one entry (the first spelling wins).
List<SpoolmanLocationUse> collectSpoolmanLocations(
  List<Map<String, dynamic>> spools,
) {
  final order = <String>[];
  final names = <String, String>{};
  final counts = <String, int>{};
  for (final s in spools) {
    final raw = s['location'];
    if (raw is! String) continue;
    final name = raw.trim();
    if (name.isEmpty) continue;
    final key = name.toLowerCase();
    if (!names.containsKey(key)) {
      names[key] = name;
      order.add(key);
    }
    counts[key] = (counts[key] ?? 0) + 1;
  }
  return [for (final k in order) SpoolmanLocationUse(names[k]!, counts[k]!)];
}

/// Spoolman location name → id of the Hoomi location with the same name
/// (case-insensitive). Names with no match are left out.
Map<String, String> matchLocationsByName(
  Iterable<String> spoolmanNames,
  Iterable<({String id, String name})> hoomiLocations,
) {
  final byName = <String, String>{};
  for (final l in hoomiLocations) {
    byName.putIfAbsent(l.name.trim().toLowerCase(), () => l.id);
  }
  return {for (final n in spoolmanNames) n: ?byName[n.trim().toLowerCase()]};
}
