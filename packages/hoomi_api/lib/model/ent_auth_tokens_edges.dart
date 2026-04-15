//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntAuthTokensEdges {
  /// Returns a new [EntAuthTokensEdges] instance.
  EntAuthTokensEdges({
    this.roles,
    this.user,
  });

  /// Roles holds the value of the roles edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntAuthRoles? roles;

  /// User holds the value of the user edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUser? user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntAuthTokensEdges &&
    other.roles == roles &&
    other.user == user;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (roles == null ? 0 : roles!.hashCode) +
    (user == null ? 0 : user!.hashCode);

  @override
  String toString() => 'EntAuthTokensEdges[roles=$roles, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.roles != null) {
      json[r'roles'] = this.roles;
    } else {
      json[r'roles'] = null;
    }
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
    return json;
  }

  /// Returns a new [EntAuthTokensEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntAuthTokensEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntAuthTokensEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntAuthTokensEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntAuthTokensEdges(
        roles: EntAuthRoles.fromJson(json[r'roles']),
        user: EntUser.fromJson(json[r'user']),
      );
    }
    return null;
  }

  static List<EntAuthTokensEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntAuthTokensEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntAuthTokensEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntAuthTokensEdges> mapFromJson(dynamic json) {
    final map = <String, EntAuthTokensEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntAuthTokensEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntAuthTokensEdges-objects as value to a dart map
  static Map<String, List<EntAuthTokensEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntAuthTokensEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntAuthTokensEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

