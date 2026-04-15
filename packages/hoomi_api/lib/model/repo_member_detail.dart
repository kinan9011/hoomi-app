//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoMemberDetail {
  /// Returns a new [RepoMemberDetail] instance.
  RepoMemberDetail({
    this.groupId,
    this.groupName,
    this.has2fa,
    this.id,
    this.isBlocked,
    this.isSuperuser,
    this.joinedAt,
    this.roleId,
    this.roleName,
    this.userEmail,
    this.userId,
    this.userName,
  });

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
  String? groupName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? has2fa;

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
  bool? isSuperuser;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? joinedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? roleId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? roleName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userEmail;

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
  bool operator ==(Object other) => identical(this, other) || other is RepoMemberDetail &&
    other.groupId == groupId &&
    other.groupName == groupName &&
    other.has2fa == has2fa &&
    other.id == id &&
    other.isBlocked == isBlocked &&
    other.isSuperuser == isSuperuser &&
    other.joinedAt == joinedAt &&
    other.roleId == roleId &&
    other.roleName == roleName &&
    other.userEmail == userEmail &&
    other.userId == userId &&
    other.userName == userName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (groupId == null ? 0 : groupId!.hashCode) +
    (groupName == null ? 0 : groupName!.hashCode) +
    (has2fa == null ? 0 : has2fa!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isBlocked == null ? 0 : isBlocked!.hashCode) +
    (isSuperuser == null ? 0 : isSuperuser!.hashCode) +
    (joinedAt == null ? 0 : joinedAt!.hashCode) +
    (roleId == null ? 0 : roleId!.hashCode) +
    (roleName == null ? 0 : roleName!.hashCode) +
    (userEmail == null ? 0 : userEmail!.hashCode) +
    (userId == null ? 0 : userId!.hashCode) +
    (userName == null ? 0 : userName!.hashCode);

  @override
  String toString() => 'RepoMemberDetail[groupId=$groupId, groupName=$groupName, has2fa=$has2fa, id=$id, isBlocked=$isBlocked, isSuperuser=$isSuperuser, joinedAt=$joinedAt, roleId=$roleId, roleName=$roleName, userEmail=$userEmail, userId=$userId, userName=$userName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.groupId != null) {
      json[r'groupId'] = this.groupId;
    } else {
      json[r'groupId'] = null;
    }
    if (this.groupName != null) {
      json[r'groupName'] = this.groupName;
    } else {
      json[r'groupName'] = null;
    }
    if (this.has2fa != null) {
      json[r'has2fa'] = this.has2fa;
    } else {
      json[r'has2fa'] = null;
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
    if (this.isSuperuser != null) {
      json[r'isSuperuser'] = this.isSuperuser;
    } else {
      json[r'isSuperuser'] = null;
    }
    if (this.joinedAt != null) {
      json[r'joinedAt'] = this.joinedAt;
    } else {
      json[r'joinedAt'] = null;
    }
    if (this.roleId != null) {
      json[r'roleId'] = this.roleId;
    } else {
      json[r'roleId'] = null;
    }
    if (this.roleName != null) {
      json[r'roleName'] = this.roleName;
    } else {
      json[r'roleName'] = null;
    }
    if (this.userEmail != null) {
      json[r'userEmail'] = this.userEmail;
    } else {
      json[r'userEmail'] = null;
    }
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    if (this.userName != null) {
      json[r'userName'] = this.userName;
    } else {
      json[r'userName'] = null;
    }
    return json;
  }

  /// Returns a new [RepoMemberDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoMemberDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoMemberDetail[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoMemberDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoMemberDetail(
        groupId: mapValueOfType<String>(json, r'groupId'),
        groupName: mapValueOfType<String>(json, r'groupName'),
        has2fa: mapValueOfType<bool>(json, r'has2fa'),
        id: mapValueOfType<String>(json, r'id'),
        isBlocked: mapValueOfType<bool>(json, r'isBlocked'),
        isSuperuser: mapValueOfType<bool>(json, r'isSuperuser'),
        joinedAt: mapValueOfType<String>(json, r'joinedAt'),
        roleId: mapValueOfType<String>(json, r'roleId'),
        roleName: mapValueOfType<String>(json, r'roleName'),
        userEmail: mapValueOfType<String>(json, r'userEmail'),
        userId: mapValueOfType<String>(json, r'userId'),
        userName: mapValueOfType<String>(json, r'userName'),
      );
    }
    return null;
  }

  static List<RepoMemberDetail> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoMemberDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoMemberDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoMemberDetail> mapFromJson(dynamic json) {
    final map = <String, RepoMemberDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoMemberDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoMemberDetail-objects as value to a dart map
  static Map<String, List<RepoMemberDetail>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoMemberDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoMemberDetail.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

