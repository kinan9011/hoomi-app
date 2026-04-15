//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1McpConfig {
  /// Returns a new [V1McpConfig] instance.
  V1McpConfig({
    this.accessLevel,
    this.adminOperations,
    this.enabled,
    this.modules = const {},
    this.version,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? accessLevel;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? adminOperations;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  Map<String, V1McpModuleConf> modules;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1McpConfig &&
    other.accessLevel == accessLevel &&
    other.adminOperations == adminOperations &&
    other.enabled == enabled &&
    _deepEquality.equals(other.modules, modules) &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (accessLevel == null ? 0 : accessLevel!.hashCode) +
    (adminOperations == null ? 0 : adminOperations!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (modules.hashCode) +
    (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'V1McpConfig[accessLevel=$accessLevel, adminOperations=$adminOperations, enabled=$enabled, modules=$modules, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.accessLevel != null) {
      json[r'access_level'] = this.accessLevel;
    } else {
      json[r'access_level'] = null;
    }
    if (this.adminOperations != null) {
      json[r'admin_operations'] = this.adminOperations;
    } else {
      json[r'admin_operations'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
      json[r'modules'] = this.modules;
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [V1McpConfig] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1McpConfig? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1McpConfig[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1McpConfig[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1McpConfig(
        accessLevel: mapValueOfType<String>(json, r'access_level'),
        adminOperations: mapValueOfType<bool>(json, r'admin_operations'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        modules: V1McpModuleConf.mapFromJson(json[r'modules']),
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<V1McpConfig> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1McpConfig>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1McpConfig.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1McpConfig> mapFromJson(dynamic json) {
    final map = <String, V1McpConfig>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1McpConfig.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1McpConfig-objects as value to a dart map
  static Map<String, List<V1McpConfig>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1McpConfig>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1McpConfig.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

