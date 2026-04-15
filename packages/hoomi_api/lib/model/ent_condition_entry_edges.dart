//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntConditionEntryEdges {
  /// Returns a new [EntConditionEntryEdges] instance.
  EntConditionEntryEdges({
    this.item,
  });

  /// Item holds the value of the item edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntItem? item;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntConditionEntryEdges &&
    other.item == item;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (item == null ? 0 : item!.hashCode);

  @override
  String toString() => 'EntConditionEntryEdges[item=$item]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.item != null) {
      json[r'item'] = this.item;
    } else {
      json[r'item'] = null;
    }
    return json;
  }

  /// Returns a new [EntConditionEntryEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntConditionEntryEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntConditionEntryEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntConditionEntryEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntConditionEntryEdges(
        item: EntItem.fromJson(json[r'item']),
      );
    }
    return null;
  }

  static List<EntConditionEntryEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntConditionEntryEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntConditionEntryEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntConditionEntryEdges> mapFromJson(dynamic json) {
    final map = <String, EntConditionEntryEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntConditionEntryEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntConditionEntryEdges-objects as value to a dart map
  static Map<String, List<EntConditionEntryEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntConditionEntryEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntConditionEntryEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

