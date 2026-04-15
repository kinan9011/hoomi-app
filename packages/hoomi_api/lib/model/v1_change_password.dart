//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1ChangePassword {
  /// Returns a new [V1ChangePassword] instance.
  V1ChangePassword({
    this.current,
    this.new_,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? current;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? new_;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1ChangePassword &&
    other.current == current &&
    other.new_ == new_;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (current == null ? 0 : current!.hashCode) +
    (new_ == null ? 0 : new_!.hashCode);

  @override
  String toString() => 'V1ChangePassword[current=$current, new_=$new_]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.current != null) {
      json[r'current'] = this.current;
    } else {
      json[r'current'] = null;
    }
    if (this.new_ != null) {
      json[r'new'] = this.new_;
    } else {
      json[r'new'] = null;
    }
    return json;
  }

  /// Returns a new [V1ChangePassword] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1ChangePassword? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1ChangePassword[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1ChangePassword[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1ChangePassword(
        current: mapValueOfType<String>(json, r'current'),
        new_: mapValueOfType<String>(json, r'new'),
      );
    }
    return null;
  }

  static List<V1ChangePassword> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ChangePassword>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ChangePassword.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1ChangePassword> mapFromJson(dynamic json) {
    final map = <String, V1ChangePassword>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1ChangePassword.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1ChangePassword-objects as value to a dart map
  static Map<String, List<V1ChangePassword>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1ChangePassword>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1ChangePassword.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

