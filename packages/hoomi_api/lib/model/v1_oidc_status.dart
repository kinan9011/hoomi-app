//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1OIDCStatus {
  /// Returns a new [V1OIDCStatus] instance.
  V1OIDCStatus({
    this.allowLocal,
    this.autoRedirect,
    this.buttonText,
    this.enabled,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? allowLocal;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? autoRedirect;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? buttonText;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1OIDCStatus &&
    other.allowLocal == allowLocal &&
    other.autoRedirect == autoRedirect &&
    other.buttonText == buttonText &&
    other.enabled == enabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (allowLocal == null ? 0 : allowLocal!.hashCode) +
    (autoRedirect == null ? 0 : autoRedirect!.hashCode) +
    (buttonText == null ? 0 : buttonText!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode);

  @override
  String toString() => 'V1OIDCStatus[allowLocal=$allowLocal, autoRedirect=$autoRedirect, buttonText=$buttonText, enabled=$enabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.allowLocal != null) {
      json[r'allowLocal'] = this.allowLocal;
    } else {
      json[r'allowLocal'] = null;
    }
    if (this.autoRedirect != null) {
      json[r'autoRedirect'] = this.autoRedirect;
    } else {
      json[r'autoRedirect'] = null;
    }
    if (this.buttonText != null) {
      json[r'buttonText'] = this.buttonText;
    } else {
      json[r'buttonText'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    return json;
  }

  /// Returns a new [V1OIDCStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1OIDCStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1OIDCStatus[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1OIDCStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1OIDCStatus(
        allowLocal: mapValueOfType<bool>(json, r'allowLocal'),
        autoRedirect: mapValueOfType<bool>(json, r'autoRedirect'),
        buttonText: mapValueOfType<String>(json, r'buttonText'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
      );
    }
    return null;
  }

  static List<V1OIDCStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1OIDCStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1OIDCStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1OIDCStatus> mapFromJson(dynamic json) {
    final map = <String, V1OIDCStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1OIDCStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1OIDCStatus-objects as value to a dart map
  static Map<String, List<V1OIDCStatus>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1OIDCStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1OIDCStatus.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

