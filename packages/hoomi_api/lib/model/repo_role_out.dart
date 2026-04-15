//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRoleOut {
  /// Returns a new [RepoRoleOut] instance.
  RepoRoleOut({
    this.description,
    this.groupId,
    this.id,
    this.isSystem,
    this.name,
    this.permissions = const [],
    this.userCount,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? groupId;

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
  bool? isSystem;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  List<String> permissions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? userCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRoleOut &&
    other.description == description &&
    other.groupId == groupId &&
    other.id == id &&
    other.isSystem == isSystem &&
    other.name == name &&
    _deepEquality.equals(other.permissions, permissions) &&
    other.userCount == userCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (description == null ? 0 : description!.hashCode) +
    (groupId == null ? 0 : groupId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isSystem == null ? 0 : isSystem!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (permissions.hashCode) +
    (userCount == null ? 0 : userCount!.hashCode);

  @override
  String toString() => 'RepoRoleOut[description=$description, groupId=$groupId, id=$id, isSystem=$isSystem, name=$name, permissions=$permissions, userCount=$userCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.groupId != null) {
      json[r'groupId'] = this.groupId;
    } else {
      json[r'groupId'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isSystem != null) {
      json[r'isSystem'] = this.isSystem;
    } else {
      json[r'isSystem'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
      json[r'permissions'] = this.permissions;
    if (this.userCount != null) {
      json[r'userCount'] = this.userCount;
    } else {
      json[r'userCount'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRoleOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRoleOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRoleOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRoleOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRoleOut(
        description: mapValueOfType<String>(json, r'description'),
        groupId: mapValueOfType<String>(json, r'groupId'),
        id: mapValueOfType<String>(json, r'id'),
        isSystem: mapValueOfType<bool>(json, r'isSystem'),
        name: mapValueOfType<String>(json, r'name'),
        permissions: json[r'permissions'] is Iterable
            ? (json[r'permissions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        userCount: mapValueOfType<int>(json, r'userCount'),
      );
    }
    return null;
  }

  static List<RepoRoleOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRoleOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRoleOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRoleOut> mapFromJson(dynamic json) {
    final map = <String, RepoRoleOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRoleOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRoleOut-objects as value to a dart map
  static Map<String, List<RepoRoleOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRoleOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRoleOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

