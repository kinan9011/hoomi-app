//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntGroupMemberEdges {
  /// Returns a new [EntGroupMemberEdges] instance.
  EntGroupMemberEdges({
    this.group,
    this.role,
    this.user,
  });

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// Role holds the value of the role edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntRole? role;

  /// User holds the value of the user edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUser? user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntGroupMemberEdges &&
    other.group == group &&
    other.role == role &&
    other.user == user;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (group == null ? 0 : group!.hashCode) +
    (role == null ? 0 : role!.hashCode) +
    (user == null ? 0 : user!.hashCode);

  @override
  String toString() => 'EntGroupMemberEdges[group=$group, role=$role, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    if (this.role != null) {
      json[r'role'] = this.role;
    } else {
      json[r'role'] = null;
    }
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
    return json;
  }

  /// Returns a new [EntGroupMemberEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntGroupMemberEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntGroupMemberEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntGroupMemberEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntGroupMemberEdges(
        group: EntGroup.fromJson(json[r'group']),
        role: EntRole.fromJson(json[r'role']),
        user: EntUser.fromJson(json[r'user']),
      );
    }
    return null;
  }

  static List<EntGroupMemberEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntGroupMemberEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntGroupMemberEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntGroupMemberEdges> mapFromJson(dynamic json) {
    final map = <String, EntGroupMemberEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntGroupMemberEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntGroupMemberEdges-objects as value to a dart map
  static Map<String, List<EntGroupMemberEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntGroupMemberEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntGroupMemberEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

