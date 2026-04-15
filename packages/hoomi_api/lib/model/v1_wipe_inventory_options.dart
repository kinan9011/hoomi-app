//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1WipeInventoryOptions {
  /// Returns a new [V1WipeInventoryOptions] instance.
  V1WipeInventoryOptions({
    this.wipeLocations,
    this.wipeMaintenance,
    this.wipeTags,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? wipeLocations;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? wipeMaintenance;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? wipeTags;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1WipeInventoryOptions &&
    other.wipeLocations == wipeLocations &&
    other.wipeMaintenance == wipeMaintenance &&
    other.wipeTags == wipeTags;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (wipeLocations == null ? 0 : wipeLocations!.hashCode) +
    (wipeMaintenance == null ? 0 : wipeMaintenance!.hashCode) +
    (wipeTags == null ? 0 : wipeTags!.hashCode);

  @override
  String toString() => 'V1WipeInventoryOptions[wipeLocations=$wipeLocations, wipeMaintenance=$wipeMaintenance, wipeTags=$wipeTags]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.wipeLocations != null) {
      json[r'wipeLocations'] = this.wipeLocations;
    } else {
      json[r'wipeLocations'] = null;
    }
    if (this.wipeMaintenance != null) {
      json[r'wipeMaintenance'] = this.wipeMaintenance;
    } else {
      json[r'wipeMaintenance'] = null;
    }
    if (this.wipeTags != null) {
      json[r'wipeTags'] = this.wipeTags;
    } else {
      json[r'wipeTags'] = null;
    }
    return json;
  }

  /// Returns a new [V1WipeInventoryOptions] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1WipeInventoryOptions? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1WipeInventoryOptions[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1WipeInventoryOptions[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1WipeInventoryOptions(
        wipeLocations: mapValueOfType<bool>(json, r'wipeLocations'),
        wipeMaintenance: mapValueOfType<bool>(json, r'wipeMaintenance'),
        wipeTags: mapValueOfType<bool>(json, r'wipeTags'),
      );
    }
    return null;
  }

  static List<V1WipeInventoryOptions> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1WipeInventoryOptions>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1WipeInventoryOptions.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1WipeInventoryOptions> mapFromJson(dynamic json) {
    final map = <String, V1WipeInventoryOptions>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1WipeInventoryOptions.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1WipeInventoryOptions-objects as value to a dart map
  static Map<String, List<V1WipeInventoryOptions>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1WipeInventoryOptions>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1WipeInventoryOptions.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

