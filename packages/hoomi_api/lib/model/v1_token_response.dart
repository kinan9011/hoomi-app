//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1TokenResponse {
  /// Returns a new [V1TokenResponse] instance.
  V1TokenResponse({
    this.attachmentToken,
    this.expiresAt,
    this.token,
    this.twoFactorRequired,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? attachmentToken;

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
  String? token;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? twoFactorRequired;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1TokenResponse &&
    other.attachmentToken == attachmentToken &&
    other.expiresAt == expiresAt &&
    other.token == token &&
    other.twoFactorRequired == twoFactorRequired;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachmentToken == null ? 0 : attachmentToken!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (token == null ? 0 : token!.hashCode) +
    (twoFactorRequired == null ? 0 : twoFactorRequired!.hashCode);

  @override
  String toString() => 'V1TokenResponse[attachmentToken=$attachmentToken, expiresAt=$expiresAt, token=$token, twoFactorRequired=$twoFactorRequired]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.attachmentToken != null) {
      json[r'attachmentToken'] = this.attachmentToken;
    } else {
      json[r'attachmentToken'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
    }
    if (this.token != null) {
      json[r'token'] = this.token;
    } else {
      json[r'token'] = null;
    }
    if (this.twoFactorRequired != null) {
      json[r'twoFactorRequired'] = this.twoFactorRequired;
    } else {
      json[r'twoFactorRequired'] = null;
    }
    return json;
  }

  /// Returns a new [V1TokenResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1TokenResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1TokenResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1TokenResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1TokenResponse(
        attachmentToken: mapValueOfType<String>(json, r'attachmentToken'),
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        token: mapValueOfType<String>(json, r'token'),
        twoFactorRequired: mapValueOfType<bool>(json, r'twoFactorRequired'),
      );
    }
    return null;
  }

  static List<V1TokenResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1TokenResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1TokenResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1TokenResponse> mapFromJson(dynamic json) {
    final map = <String, V1TokenResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1TokenResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1TokenResponse-objects as value to a dart map
  static Map<String, List<V1TokenResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1TokenResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1TokenResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

