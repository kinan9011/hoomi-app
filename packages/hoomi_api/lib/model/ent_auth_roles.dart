//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntAuthRoles {
  /// Returns a new [EntAuthRoles] instance.
  EntAuthRoles({
    this.edges,
    this.id,
    this.role,
  });

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the AuthRolesQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntAuthRolesEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? id;

  /// Role holds the value of the \"role\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AuthrolesRole? role;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntAuthRoles &&
    other.edges == edges &&
    other.id == id &&
    other.role == role;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (role == null ? 0 : role!.hashCode);

  @override
  String toString() => 'EntAuthRoles[edges=$edges, id=$id, role=$role]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.role != null) {
      json[r'role'] = this.role;
    } else {
      json[r'role'] = null;
    }
    return json;
  }

  /// Returns a new [EntAuthRoles] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntAuthRoles? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntAuthRoles[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntAuthRoles[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntAuthRoles(
        edges: EntAuthRolesEdges.fromJson(json[r'edges']),
        id: mapValueOfType<int>(json, r'id'),
        role: AuthrolesRole.fromJson(json[r'role']),
      );
    }
    return null;
  }

  static List<EntAuthRoles> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntAuthRoles>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntAuthRoles.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntAuthRoles> mapFromJson(dynamic json) {
    final map = <String, EntAuthRoles>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntAuthRoles.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntAuthRoles-objects as value to a dart map
  static Map<String, List<EntAuthRoles>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntAuthRoles>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntAuthRoles.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

