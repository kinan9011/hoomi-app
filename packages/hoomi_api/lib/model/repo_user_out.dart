//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoUserOut {
  /// Returns a new [RepoUserOut] instance.
  RepoUserOut({
    this.defaultGroupId,
    this.email,
    this.groupIds = const [],
    this.groupRole,
    this.id,
    this.isBlocked,
    this.isOwner,
    this.isSuperuser,
    this.name,
    this.oidcIssuer,
    this.oidcSubject,
    this.permissions = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultGroupId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? email;

  List<String> groupIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? groupRole;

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
  bool? isBlocked;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isOwner;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isSuperuser;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oidcIssuer;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oidcSubject;

  /// Per-group RBAC fields (populated from request context, not from DB)
  List<String> permissions;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoUserOut &&
    other.defaultGroupId == defaultGroupId &&
    other.email == email &&
    _deepEquality.equals(other.groupIds, groupIds) &&
    other.groupRole == groupRole &&
    other.id == id &&
    other.isBlocked == isBlocked &&
    other.isOwner == isOwner &&
    other.isSuperuser == isSuperuser &&
    other.name == name &&
    other.oidcIssuer == oidcIssuer &&
    other.oidcSubject == oidcSubject &&
    _deepEquality.equals(other.permissions, permissions);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (defaultGroupId == null ? 0 : defaultGroupId!.hashCode) +
    (email == null ? 0 : email!.hashCode) +
    (groupIds.hashCode) +
    (groupRole == null ? 0 : groupRole!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isBlocked == null ? 0 : isBlocked!.hashCode) +
    (isOwner == null ? 0 : isOwner!.hashCode) +
    (isSuperuser == null ? 0 : isSuperuser!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (oidcIssuer == null ? 0 : oidcIssuer!.hashCode) +
    (oidcSubject == null ? 0 : oidcSubject!.hashCode) +
    (permissions.hashCode);

  @override
  String toString() => 'RepoUserOut[defaultGroupId=$defaultGroupId, email=$email, groupIds=$groupIds, groupRole=$groupRole, id=$id, isBlocked=$isBlocked, isOwner=$isOwner, isSuperuser=$isSuperuser, name=$name, oidcIssuer=$oidcIssuer, oidcSubject=$oidcSubject, permissions=$permissions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.defaultGroupId != null) {
      json[r'defaultGroupId'] = this.defaultGroupId;
    } else {
      json[r'defaultGroupId'] = null;
    }
    if (this.email != null) {
      json[r'email'] = this.email;
    } else {
      json[r'email'] = null;
    }
      json[r'groupIds'] = this.groupIds;
    if (this.groupRole != null) {
      json[r'groupRole'] = this.groupRole;
    } else {
      json[r'groupRole'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isBlocked != null) {
      json[r'isBlocked'] = this.isBlocked;
    } else {
      json[r'isBlocked'] = null;
    }
    if (this.isOwner != null) {
      json[r'isOwner'] = this.isOwner;
    } else {
      json[r'isOwner'] = null;
    }
    if (this.isSuperuser != null) {
      json[r'isSuperuser'] = this.isSuperuser;
    } else {
      json[r'isSuperuser'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.oidcIssuer != null) {
      json[r'oidcIssuer'] = this.oidcIssuer;
    } else {
      json[r'oidcIssuer'] = null;
    }
    if (this.oidcSubject != null) {
      json[r'oidcSubject'] = this.oidcSubject;
    } else {
      json[r'oidcSubject'] = null;
    }
      json[r'permissions'] = this.permissions;
    return json;
  }

  /// Returns a new [RepoUserOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoUserOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoUserOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoUserOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoUserOut(
        defaultGroupId: mapValueOfType<String>(json, r'defaultGroupId'),
        email: mapValueOfType<String>(json, r'email'),
        groupIds: json[r'groupIds'] is Iterable
            ? (json[r'groupIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        groupRole: mapValueOfType<String>(json, r'groupRole'),
        id: mapValueOfType<String>(json, r'id'),
        isBlocked: mapValueOfType<bool>(json, r'isBlocked'),
        isOwner: mapValueOfType<bool>(json, r'isOwner'),
        isSuperuser: mapValueOfType<bool>(json, r'isSuperuser'),
        name: mapValueOfType<String>(json, r'name'),
        oidcIssuer: mapValueOfType<String>(json, r'oidcIssuer'),
        oidcSubject: mapValueOfType<String>(json, r'oidcSubject'),
        permissions: json[r'permissions'] is Iterable
            ? (json[r'permissions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<RepoUserOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoUserOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoUserOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoUserOut> mapFromJson(dynamic json) {
    final map = <String, RepoUserOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoUserOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoUserOut-objects as value to a dart map
  static Map<String, List<RepoUserOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoUserOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoUserOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

