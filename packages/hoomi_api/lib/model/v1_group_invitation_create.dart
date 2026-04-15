//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1GroupInvitationCreate {
  /// Returns a new [V1GroupInvitationCreate] instance.
  V1GroupInvitationCreate({
    this.expiresAt,
    required this.uses,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiresAt;

  /// Minimum value: 1
  /// Maximum value: 100
  int uses;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1GroupInvitationCreate &&
    other.expiresAt == expiresAt &&
    other.uses == uses;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (uses.hashCode);

  @override
  String toString() => 'V1GroupInvitationCreate[expiresAt=$expiresAt, uses=$uses]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
    }
      json[r'uses'] = this.uses;
    return json;
  }

  /// Returns a new [V1GroupInvitationCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1GroupInvitationCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1GroupInvitationCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1GroupInvitationCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1GroupInvitationCreate(
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        uses: mapValueOfType<int>(json, r'uses')!,
      );
    }
    return null;
  }

  static List<V1GroupInvitationCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1GroupInvitationCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1GroupInvitationCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1GroupInvitationCreate> mapFromJson(dynamic json) {
    final map = <String, V1GroupInvitationCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1GroupInvitationCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1GroupInvitationCreate-objects as value to a dart map
  static Map<String, List<V1GroupInvitationCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1GroupInvitationCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1GroupInvitationCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'uses',
  };
}

