//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1LoginForm {
  /// Returns a new [V1LoginForm] instance.
  V1LoginForm({
    this.password,
    this.stayLoggedIn,
    this.username,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? password;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? stayLoggedIn;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? username;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1LoginForm &&
    other.password == password &&
    other.stayLoggedIn == stayLoggedIn &&
    other.username == username;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (password == null ? 0 : password!.hashCode) +
    (stayLoggedIn == null ? 0 : stayLoggedIn!.hashCode) +
    (username == null ? 0 : username!.hashCode);

  @override
  String toString() => 'V1LoginForm[password=$password, stayLoggedIn=$stayLoggedIn, username=$username]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.password != null) {
      json[r'password'] = this.password;
    } else {
      json[r'password'] = null;
    }
    if (this.stayLoggedIn != null) {
      json[r'stayLoggedIn'] = this.stayLoggedIn;
    } else {
      json[r'stayLoggedIn'] = null;
    }
    if (this.username != null) {
      json[r'username'] = this.username;
    } else {
      json[r'username'] = null;
    }
    return json;
  }

  /// Returns a new [V1LoginForm] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1LoginForm? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1LoginForm[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1LoginForm[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1LoginForm(
        password: mapValueOfType<String>(json, r'password'),
        stayLoggedIn: mapValueOfType<bool>(json, r'stayLoggedIn'),
        username: mapValueOfType<String>(json, r'username'),
      );
    }
    return null;
  }

  static List<V1LoginForm> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1LoginForm>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1LoginForm.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1LoginForm> mapFromJson(dynamic json) {
    final map = <String, V1LoginForm>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1LoginForm.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1LoginForm-objects as value to a dart map
  static Map<String, List<V1LoginForm>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1LoginForm>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1LoginForm.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

