//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1BrandingUpdateBody {
  /// Returns a new [V1BrandingUpdateBody] instance.
  V1BrandingUpdateBody({
    this.appName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? appName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1BrandingUpdateBody &&
    other.appName == appName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (appName == null ? 0 : appName!.hashCode);

  @override
  String toString() => 'V1BrandingUpdateBody[appName=$appName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.appName != null) {
      json[r'appName'] = this.appName;
    } else {
      json[r'appName'] = null;
    }
    return json;
  }

  /// Returns a new [V1BrandingUpdateBody] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1BrandingUpdateBody? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1BrandingUpdateBody[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1BrandingUpdateBody[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1BrandingUpdateBody(
        appName: mapValueOfType<String>(json, r'appName'),
      );
    }
    return null;
  }

  static List<V1BrandingUpdateBody> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1BrandingUpdateBody>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1BrandingUpdateBody.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1BrandingUpdateBody> mapFromJson(dynamic json) {
    final map = <String, V1BrandingUpdateBody>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1BrandingUpdateBody.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1BrandingUpdateBody-objects as value to a dart map
  static Map<String, List<V1BrandingUpdateBody>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1BrandingUpdateBody>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1BrandingUpdateBody.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

