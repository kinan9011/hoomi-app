import '../../features/items/models/item_models.dart';
import '../../features/locations/models/location_models.dart';
import '../../features/recipes/models/recipe_models.dart';

/// Which side of a conflicting field the user keeps when merging.
enum ConflictPick { mine, server }

/// One field where the queued write differs from the server's current copy.
class ConflictFieldDiff {
  const ConflictFieldDiff({
    required this.key,
    required this.mine,
    required this.server,
  });

  final String key;

  /// Value in the user's queued write.
  final Object? mine;

  /// Value on the server now.
  final Object? server;
}

/// How the generic conflict machinery reads and rebuilds one entity type's
/// queued write. Everything has a sensible default, so a type needs a spec
/// only when its request JSON and server JSON disagree on shape.
class ConflictEntitySpec {
  const ConflictEntitySpec({
    this.ignoredKeys = const {'id', 'version', 'skipDuplicateCheck'},
    this.requestOf = _defaultRequestOf,
    this.serverValue = _defaultServerValue,
    this.withRequest = _defaultWithRequest,
    this.recreateRequest,
  });

  /// Request keys never offered as a choice.
  final Set<String> ignoredKeys;

  /// The field map of a queued write payload (what is sent as the body).
  final Map<String, dynamic> Function(Map<String, dynamic> payload) requestOf;

  /// The server's value for request field [key] in the [current] entity;
  /// `(found: false, …)` when the field cannot be compared.
  final ({bool found, Object? value}) Function(
    String key,
    Map<String, dynamic> current,
  )
  serverValue;

  /// [payload] with its request replaced by [request].
  final Map<String, dynamic> Function(
    Map<String, dynamic> payload,
    Map<String, dynamic> request,
  )
  withRequest;

  /// Create-request JSON built from a queued update request, to recreate an
  /// entity the server deleted; null when this type cannot be recreated.
  /// Throws if the request does not carry what a create needs.
  final Map<String, dynamic> Function(Map<String, dynamic> request)?
  recreateRequest;

  bool get canRecreate => recreateRequest != null;
}

Map<String, dynamic> _defaultRequestOf(Map<String, dynamic> payload) {
  final request = payload['request'];
  return request is Map ? Map<String, dynamic>.from(request) : const {};
}

({bool found, Object? value}) _defaultServerValue(
  String key,
  Map<String, dynamic> current,
) => (found: current.containsKey(key), value: current[key]);

Map<String, dynamic> _defaultWithRequest(
  Map<String, dynamic> payload,
  Map<String, dynamic> request,
) => {...payload, 'request': request};

({bool found, Object? value}) _itemServerValue(
  String key,
  Map<String, dynamic> current,
) {
  switch (key) {
    case 'locationId':
      final l = current['location'];
      return (
        found: current.containsKey('location'),
        value: l is Map ? l['id'] : null,
      );
    case 'parentId':
      final p = current['parent'];
      return (
        found: current.containsKey('parent'),
        value: p is Map ? p['id'] : null,
      );
    case 'tagIds':
      final t = current['tags'];
      return (
        found: current.containsKey('tags'),
        value: t is List
            ? [
                for (final x in t)
                  if (x is Map) x['id'],
              ]
            : null,
      );
  }
  return _defaultServerValue(key, current);
}

/// The floor-marker write carries `markers` at the top level, and the
/// server returns them typed as `markerList` (or a legacy `markers`).
Map<String, dynamic> _markersRequestOf(Map<String, dynamic> payload) => {
  'markers': payload['markers'] ?? const [],
};

({bool found, Object? value}) _markersServerValue(
  String key,
  Map<String, dynamic> current,
) {
  if (key != 'markers') return (found: false, value: null);
  try {
    final plan = FloorPlan.fromJson(current);
    return (found: true, value: [for (final m in plan.markers) m.toJson()]);
  } catch (_) {
    return (found: false, value: null);
  }
}

Map<String, dynamic> _markersWithRequest(
  Map<String, dynamic> payload,
  Map<String, dynamic> request,
) => {...payload, 'markers': request['markers']};

/// Per outbox entity type. Types not listed use the defaults.
final Map<String, ConflictEntitySpec> conflictEntitySpecs = {
  'item': ConflictEntitySpec(
    serverValue: _itemServerValue,
    recreateRequest: (request) => ItemCreateRequest.fromJson(
      request,
    ).copyWith(skipDuplicateCheck: true).toJson(),
  ),
  'template': ConflictEntitySpec(
    recreateRequest: (request) => TemplateCreateBody.fromJson(request).toJson(),
  ),
  'recipe': ConflictEntitySpec(
    recreateRequest: (request) => RecipeCreate.fromJson(request).toJson(),
  ),
  'location_floor_markers': ConflictEntitySpec(
    requestOf: _markersRequestOf,
    serverValue: _markersServerValue,
    withRequest: _markersWithRequest,
  ),
};

ConflictEntitySpec conflictSpecFor(String entityType) =>
    conflictEntitySpecs[entityType] ?? const ConflictEntitySpec();

/// Fields of the queued write [request] whose value differs from the
/// server's [current] copy. Fields the server entity has no counterpart for
/// are skipped (they cannot be compared), as are [ConflictEntitySpec.ignoredKeys].
List<ConflictFieldDiff> diffConflict({
  required String entityType,
  required Map<String, dynamic> request,
  required Map<String, dynamic> current,
}) {
  final spec = conflictSpecFor(entityType);
  final diffs = <ConflictFieldDiff>[];
  for (final entry in request.entries) {
    if (spec.ignoredKeys.contains(entry.key)) continue;
    final server = spec.serverValue(entry.key, current);
    if (!server.found) continue;
    if (conflictValuesEqual(entry.value, server.value)) continue;
    diffs.add(
      ConflictFieldDiff(
        key: entry.key,
        mine: entry.value,
        server: server.value,
      ),
    );
  }
  return diffs;
}

/// The request to send when the user keeps "mine" for fields not in
/// [picks] or picked as mine, and the server's value for fields picked as
/// server.
Map<String, dynamic> mergeConflictRequest({
  required String entityType,
  required Map<String, dynamic> request,
  required Map<String, dynamic> current,
  required Map<String, ConflictPick> picks,
}) {
  final spec = conflictSpecFor(entityType);
  final merged = Map<String, dynamic>.from(request);
  for (final entry in picks.entries) {
    if (entry.value != ConflictPick.server) continue;
    final server = spec.serverValue(entry.key, current);
    if (server.found) merged[entry.key] = server.value;
  }
  return merged;
}

/// JSON-aware equality for diffing: `null`, `''` and `[]` all mean "empty",
/// numbers compare by value, and a date-only string equals the timestamp of
/// the same day.
bool conflictValuesEqual(Object? a, Object? b) {
  bool isEmpty(Object? v) =>
      v == null || (v is String && v.isEmpty) || (v is List && v.isEmpty);
  if (isEmpty(a) && isEmpty(b)) return true;
  if (a is num && b is num) return a == b;
  if (a is String && b is String) {
    if (a == b) return true;
    final dateOnly = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (dateOnly.hasMatch(a) && b.startsWith(a)) return true;
    if (dateOnly.hasMatch(b) && a.startsWith(b)) return true;
    return false;
  }
  if (a is Map && b is Map) {
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (!b.containsKey(key) || !conflictValuesEqual(a[key], b[key])) {
        return false;
      }
    }
    return true;
  }
  if (a is List && b is List) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!conflictValuesEqual(a[i], b[i])) return false;
    }
    return true;
  }
  return a == b;
}
