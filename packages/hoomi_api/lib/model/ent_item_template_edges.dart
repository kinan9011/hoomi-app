//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntItemTemplateEdges {
  /// Returns a new [EntItemTemplateEdges] instance.
  EntItemTemplateEdges({
    this.fields = const [],
    this.group,
    this.location,
  });

  /// Fields holds the value of the fields edge.
  List<EntTemplateField> fields;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// Location holds the value of the location edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLocation? location;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntItemTemplateEdges &&
    _deepEquality.equals(other.fields, fields) &&
    other.group == group &&
    other.location == location;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (fields.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (location == null ? 0 : location!.hashCode);

  @override
  String toString() => 'EntItemTemplateEdges[fields=$fields, group=$group, location=$location]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'fields'] = this.fields;
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    return json;
  }

  /// Returns a new [EntItemTemplateEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntItemTemplateEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntItemTemplateEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntItemTemplateEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntItemTemplateEdges(
        fields: EntTemplateField.listFromJson(json[r'fields']),
        group: EntGroup.fromJson(json[r'group']),
        location: EntLocation.fromJson(json[r'location']),
      );
    }
    return null;
  }

  static List<EntItemTemplateEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntItemTemplateEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntItemTemplateEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntItemTemplateEdges> mapFromJson(dynamic json) {
    final map = <String, EntItemTemplateEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntItemTemplateEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntItemTemplateEdges-objects as value to a dart map
  static Map<String, List<EntItemTemplateEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntItemTemplateEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntItemTemplateEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

