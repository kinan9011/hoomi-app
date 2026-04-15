//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoDuplicateOptions {
  /// Returns a new [RepoDuplicateOptions] instance.
  RepoDuplicateOptions({
    this.copyAttachments,
    this.copyCustomFields,
    this.copyMaintenance,
    this.copyPrefix,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? copyAttachments;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? copyCustomFields;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? copyMaintenance;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? copyPrefix;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoDuplicateOptions &&
    other.copyAttachments == copyAttachments &&
    other.copyCustomFields == copyCustomFields &&
    other.copyMaintenance == copyMaintenance &&
    other.copyPrefix == copyPrefix;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (copyAttachments == null ? 0 : copyAttachments!.hashCode) +
    (copyCustomFields == null ? 0 : copyCustomFields!.hashCode) +
    (copyMaintenance == null ? 0 : copyMaintenance!.hashCode) +
    (copyPrefix == null ? 0 : copyPrefix!.hashCode);

  @override
  String toString() => 'RepoDuplicateOptions[copyAttachments=$copyAttachments, copyCustomFields=$copyCustomFields, copyMaintenance=$copyMaintenance, copyPrefix=$copyPrefix]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.copyAttachments != null) {
      json[r'copyAttachments'] = this.copyAttachments;
    } else {
      json[r'copyAttachments'] = null;
    }
    if (this.copyCustomFields != null) {
      json[r'copyCustomFields'] = this.copyCustomFields;
    } else {
      json[r'copyCustomFields'] = null;
    }
    if (this.copyMaintenance != null) {
      json[r'copyMaintenance'] = this.copyMaintenance;
    } else {
      json[r'copyMaintenance'] = null;
    }
    if (this.copyPrefix != null) {
      json[r'copyPrefix'] = this.copyPrefix;
    } else {
      json[r'copyPrefix'] = null;
    }
    return json;
  }

  /// Returns a new [RepoDuplicateOptions] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoDuplicateOptions? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoDuplicateOptions[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoDuplicateOptions[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoDuplicateOptions(
        copyAttachments: mapValueOfType<bool>(json, r'copyAttachments'),
        copyCustomFields: mapValueOfType<bool>(json, r'copyCustomFields'),
        copyMaintenance: mapValueOfType<bool>(json, r'copyMaintenance'),
        copyPrefix: mapValueOfType<String>(json, r'copyPrefix'),
      );
    }
    return null;
  }

  static List<RepoDuplicateOptions> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoDuplicateOptions>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoDuplicateOptions.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoDuplicateOptions> mapFromJson(dynamic json) {
    final map = <String, RepoDuplicateOptions>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoDuplicateOptions.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoDuplicateOptions-objects as value to a dart map
  static Map<String, List<RepoDuplicateOptions>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoDuplicateOptions>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoDuplicateOptions.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

