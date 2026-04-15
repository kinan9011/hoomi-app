//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemPatch {
  /// Returns a new [RepoItemPatch] instance.
  RepoItemPatch({
    this.id,
    this.locationId,
    this.quantity,
    this.tagIds = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  String? locationId;

  int? quantity;

  List<String>? tagIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemPatch &&
    other.id == id &&
    other.locationId == locationId &&
    other.quantity == quantity &&
    _deepEquality.equals(other.tagIds, tagIds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (locationId == null ? 0 : locationId!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (tagIds == null ? 0 : tagIds!.hashCode);

  @override
  String toString() => 'RepoItemPatch[id=$id, locationId=$locationId, quantity=$quantity, tagIds=$tagIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.locationId != null) {
      json[r'locationId'] = this.locationId;
    } else {
      json[r'locationId'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.tagIds != null) {
      json[r'tagIds'] = this.tagIds;
    } else {
      json[r'tagIds'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemPatch] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemPatch? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemPatch[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemPatch[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemPatch(
        id: mapValueOfType<String>(json, r'id'),
        locationId: mapValueOfType<String>(json, r'locationId'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        tagIds: json[r'tagIds'] is Iterable
            ? (json[r'tagIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<RepoItemPatch> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemPatch>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemPatch.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemPatch> mapFromJson(dynamic json) {
    final map = <String, RepoItemPatch>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemPatch.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemPatch-objects as value to a dart map
  static Map<String, List<RepoItemPatch>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemPatch>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemPatch.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

