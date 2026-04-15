//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoApiKeyCreateResult {
  /// Returns a new [RepoApiKeyCreateResult] instance.
  RepoApiKeyCreateResult({
    this.createdAt,
    this.expiresAt,
    this.id,
    this.keyPrefix,
    this.lastUsedAt,
    this.name,
    this.permissions = const [],
    this.rawKey,
    this.updatedAt,
    this.userId,
    this.userName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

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
  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? keyPrefix;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastUsedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  List<int> permissions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? rawKey;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoApiKeyCreateResult &&
    other.createdAt == createdAt &&
    other.expiresAt == expiresAt &&
    other.id == id &&
    other.keyPrefix == keyPrefix &&
    other.lastUsedAt == lastUsedAt &&
    other.name == name &&
    _deepEquality.equals(other.permissions, permissions) &&
    other.rawKey == rawKey &&
    other.updatedAt == updatedAt &&
    other.userId == userId &&
    other.userName == userName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (keyPrefix == null ? 0 : keyPrefix!.hashCode) +
    (lastUsedAt == null ? 0 : lastUsedAt!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (permissions.hashCode) +
    (rawKey == null ? 0 : rawKey!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (userId == null ? 0 : userId!.hashCode) +
    (userName == null ? 0 : userName!.hashCode);

  @override
  String toString() => 'RepoApiKeyCreateResult[createdAt=$createdAt, expiresAt=$expiresAt, id=$id, keyPrefix=$keyPrefix, lastUsedAt=$lastUsedAt, name=$name, permissions=$permissions, rawKey=$rawKey, updatedAt=$updatedAt, userId=$userId, userName=$userName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt;
    } else {
      json[r'expires_at'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.keyPrefix != null) {
      json[r'key_prefix'] = this.keyPrefix;
    } else {
      json[r'key_prefix'] = null;
    }
    if (this.lastUsedAt != null) {
      json[r'last_used_at'] = this.lastUsedAt;
    } else {
      json[r'last_used_at'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
      json[r'permissions'] = this.permissions;
    if (this.rawKey != null) {
      json[r'raw_key'] = this.rawKey;
    } else {
      json[r'raw_key'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.userId != null) {
      json[r'user_id'] = this.userId;
    } else {
      json[r'user_id'] = null;
    }
    if (this.userName != null) {
      json[r'user_name'] = this.userName;
    } else {
      json[r'user_name'] = null;
    }
    return json;
  }

  /// Returns a new [RepoApiKeyCreateResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoApiKeyCreateResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoApiKeyCreateResult[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoApiKeyCreateResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoApiKeyCreateResult(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        expiresAt: mapValueOfType<String>(json, r'expires_at'),
        id: mapValueOfType<String>(json, r'id'),
        keyPrefix: mapValueOfType<String>(json, r'key_prefix'),
        lastUsedAt: mapValueOfType<String>(json, r'last_used_at'),
        name: mapValueOfType<String>(json, r'name'),
        permissions: json[r'permissions'] is Iterable
            ? (json[r'permissions'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        rawKey: mapValueOfType<String>(json, r'raw_key'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        userId: mapValueOfType<String>(json, r'user_id'),
        userName: mapValueOfType<String>(json, r'user_name'),
      );
    }
    return null;
  }

  static List<RepoApiKeyCreateResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoApiKeyCreateResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoApiKeyCreateResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoApiKeyCreateResult> mapFromJson(dynamic json) {
    final map = <String, RepoApiKeyCreateResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoApiKeyCreateResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoApiKeyCreateResult-objects as value to a dart map
  static Map<String, List<RepoApiKeyCreateResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoApiKeyCreateResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoApiKeyCreateResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

