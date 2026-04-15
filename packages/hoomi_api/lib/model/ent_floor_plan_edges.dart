//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntFloorPlanEdges {
  /// Returns a new [EntFloorPlanEdges] instance.
  EntFloorPlanEdges({
    this.location,
  });

  /// Location holds the value of the location edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLocation? location;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntFloorPlanEdges &&
    other.location == location;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (location == null ? 0 : location!.hashCode);

  @override
  String toString() => 'EntFloorPlanEdges[location=$location]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    return json;
  }

  /// Returns a new [EntFloorPlanEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntFloorPlanEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntFloorPlanEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntFloorPlanEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntFloorPlanEdges(
        location: EntLocation.fromJson(json[r'location']),
      );
    }
    return null;
  }

  static List<EntFloorPlanEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntFloorPlanEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntFloorPlanEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntFloorPlanEdges> mapFromJson(dynamic json) {
    final map = <String, EntFloorPlanEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntFloorPlanEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntFloorPlanEdges-objects as value to a dart map
  static Map<String, List<EntFloorPlanEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntFloorPlanEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntFloorPlanEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

