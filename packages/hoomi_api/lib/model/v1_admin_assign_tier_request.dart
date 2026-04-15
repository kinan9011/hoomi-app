//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1AdminAssignTierRequest {
  /// Returns a new [V1AdminAssignTierRequest] instance.
  V1AdminAssignTierRequest({
    this.expiresAt,
    this.notes,
    this.tierId,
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
  String? notes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? tierId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1AdminAssignTierRequest &&
    other.expiresAt == expiresAt &&
    other.notes == notes &&
    other.tierId == tierId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (tierId == null ? 0 : tierId!.hashCode);

  @override
  String toString() => 'V1AdminAssignTierRequest[expiresAt=$expiresAt, notes=$notes, tierId=$tierId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt;
    } else {
      json[r'expires_at'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.tierId != null) {
      json[r'tier_id'] = this.tierId;
    } else {
      json[r'tier_id'] = null;
    }
    return json;
  }

  /// Returns a new [V1AdminAssignTierRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1AdminAssignTierRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1AdminAssignTierRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1AdminAssignTierRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1AdminAssignTierRequest(
        expiresAt: mapValueOfType<String>(json, r'expires_at'),
        notes: mapValueOfType<String>(json, r'notes'),
        tierId: mapValueOfType<String>(json, r'tier_id'),
      );
    }
    return null;
  }

  static List<V1AdminAssignTierRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1AdminAssignTierRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1AdminAssignTierRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1AdminAssignTierRequest> mapFromJson(dynamic json) {
    final map = <String, V1AdminAssignTierRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1AdminAssignTierRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1AdminAssignTierRequest-objects as value to a dart map
  static Map<String, List<V1AdminAssignTierRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1AdminAssignTierRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1AdminAssignTierRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

