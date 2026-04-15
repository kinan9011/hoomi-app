//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ServicesTwoFactorStatus {
  /// Returns a new [ServicesTwoFactorStatus] instance.
  ServicesTwoFactorStatus({
    this.recoveryCodesRemaining,
    this.totpEnabled,
    this.webauthnCount,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? recoveryCodesRemaining;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? totpEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? webauthnCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ServicesTwoFactorStatus &&
    other.recoveryCodesRemaining == recoveryCodesRemaining &&
    other.totpEnabled == totpEnabled &&
    other.webauthnCount == webauthnCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (recoveryCodesRemaining == null ? 0 : recoveryCodesRemaining!.hashCode) +
    (totpEnabled == null ? 0 : totpEnabled!.hashCode) +
    (webauthnCount == null ? 0 : webauthnCount!.hashCode);

  @override
  String toString() => 'ServicesTwoFactorStatus[recoveryCodesRemaining=$recoveryCodesRemaining, totpEnabled=$totpEnabled, webauthnCount=$webauthnCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.recoveryCodesRemaining != null) {
      json[r'recoveryCodesRemaining'] = this.recoveryCodesRemaining;
    } else {
      json[r'recoveryCodesRemaining'] = null;
    }
    if (this.totpEnabled != null) {
      json[r'totpEnabled'] = this.totpEnabled;
    } else {
      json[r'totpEnabled'] = null;
    }
    if (this.webauthnCount != null) {
      json[r'webauthnCount'] = this.webauthnCount;
    } else {
      json[r'webauthnCount'] = null;
    }
    return json;
  }

  /// Returns a new [ServicesTwoFactorStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ServicesTwoFactorStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ServicesTwoFactorStatus[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ServicesTwoFactorStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ServicesTwoFactorStatus(
        recoveryCodesRemaining: mapValueOfType<int>(json, r'recoveryCodesRemaining'),
        totpEnabled: mapValueOfType<bool>(json, r'totpEnabled'),
        webauthnCount: mapValueOfType<int>(json, r'webauthnCount'),
      );
    }
    return null;
  }

  static List<ServicesTwoFactorStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ServicesTwoFactorStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ServicesTwoFactorStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ServicesTwoFactorStatus> mapFromJson(dynamic json) {
    final map = <String, ServicesTwoFactorStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ServicesTwoFactorStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ServicesTwoFactorStatus-objects as value to a dart map
  static Map<String, List<ServicesTwoFactorStatus>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ServicesTwoFactorStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ServicesTwoFactorStatus.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

