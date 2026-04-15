//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1ApiKeyCreateRequest {
  /// Returns a new [V1ApiKeyCreateRequest] instance.
  V1ApiKeyCreateRequest({
    this.expiresAt,
    this.name,
    this.permissions = const {},
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiresAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  Map<String, V1ApiKeyModulePermission> permissions;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1ApiKeyCreateRequest &&
    other.expiresAt == expiresAt &&
    other.name == name &&
    _deepEquality.equals(other.permissions, permissions);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (permissions.hashCode);

  @override
  String toString() => 'V1ApiKeyCreateRequest[expiresAt=$expiresAt, name=$name, permissions=$permissions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt;
    } else {
      json[r'expires_at'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
      json[r'permissions'] = this.permissions;
    return json;
  }

  /// Returns a new [V1ApiKeyCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1ApiKeyCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1ApiKeyCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1ApiKeyCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1ApiKeyCreateRequest(
        expiresAt: mapValueOfType<String>(json, r'expires_at'),
        name: mapValueOfType<String>(json, r'name'),
        permissions: V1ApiKeyModulePermission.mapFromJson(json[r'permissions']),
      );
    }
    return null;
  }

  static List<V1ApiKeyCreateRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ApiKeyCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ApiKeyCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1ApiKeyCreateRequest> mapFromJson(dynamic json) {
    final map = <String, V1ApiKeyCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1ApiKeyCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1ApiKeyCreateRequest-objects as value to a dart map
  static Map<String, List<V1ApiKeyCreateRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1ApiKeyCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1ApiKeyCreateRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

