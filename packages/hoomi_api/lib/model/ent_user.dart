//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUser {
  /// Returns a new [EntUser] instance.
  EntUser({
    this.activatedOn,
    this.createdAt,
    this.defaultGroupId,
    this.edges,
    this.email,
    this.id,
    this.isBlocked,
    this.isSuperuser,
    this.name,
    this.oidcIssuer,
    this.oidcSubject,
    this.superuser,
    this.updatedAt,
  });

  /// ActivatedOn holds the value of the \"activated_on\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? activatedOn;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// DefaultGroupID holds the value of the \"default_group_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultGroupId;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserEdges? edges;

  /// Email holds the value of the \"email\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? email;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// IsBlocked holds the value of the \"is_blocked\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isBlocked;

  /// IsSuperuser holds the value of the \"is_superuser\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isSuperuser;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// OidcIssuer holds the value of the \"oidc_issuer\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oidcIssuer;

  /// OidcSubject holds the value of the \"oidc_subject\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oidcSubject;

  /// Superuser holds the value of the \"superuser\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? superuser;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUser &&
    other.activatedOn == activatedOn &&
    other.createdAt == createdAt &&
    other.defaultGroupId == defaultGroupId &&
    other.edges == edges &&
    other.email == email &&
    other.id == id &&
    other.isBlocked == isBlocked &&
    other.isSuperuser == isSuperuser &&
    other.name == name &&
    other.oidcIssuer == oidcIssuer &&
    other.oidcSubject == oidcSubject &&
    other.superuser == superuser &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (activatedOn == null ? 0 : activatedOn!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (defaultGroupId == null ? 0 : defaultGroupId!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (email == null ? 0 : email!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isBlocked == null ? 0 : isBlocked!.hashCode) +
    (isSuperuser == null ? 0 : isSuperuser!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (oidcIssuer == null ? 0 : oidcIssuer!.hashCode) +
    (oidcSubject == null ? 0 : oidcSubject!.hashCode) +
    (superuser == null ? 0 : superuser!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntUser[activatedOn=$activatedOn, createdAt=$createdAt, defaultGroupId=$defaultGroupId, edges=$edges, email=$email, id=$id, isBlocked=$isBlocked, isSuperuser=$isSuperuser, name=$name, oidcIssuer=$oidcIssuer, oidcSubject=$oidcSubject, superuser=$superuser, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.activatedOn != null) {
      json[r'activated_on'] = this.activatedOn;
    } else {
      json[r'activated_on'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.defaultGroupId != null) {
      json[r'default_group_id'] = this.defaultGroupId;
    } else {
      json[r'default_group_id'] = null;
    }
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.email != null) {
      json[r'email'] = this.email;
    } else {
      json[r'email'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isBlocked != null) {
      json[r'is_blocked'] = this.isBlocked;
    } else {
      json[r'is_blocked'] = null;
    }
    if (this.isSuperuser != null) {
      json[r'is_superuser'] = this.isSuperuser;
    } else {
      json[r'is_superuser'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.oidcIssuer != null) {
      json[r'oidc_issuer'] = this.oidcIssuer;
    } else {
      json[r'oidc_issuer'] = null;
    }
    if (this.oidcSubject != null) {
      json[r'oidc_subject'] = this.oidcSubject;
    } else {
      json[r'oidc_subject'] = null;
    }
    if (this.superuser != null) {
      json[r'superuser'] = this.superuser;
    } else {
      json[r'superuser'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntUser] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUser? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUser[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUser[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUser(
        activatedOn: mapValueOfType<String>(json, r'activated_on'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        defaultGroupId: mapValueOfType<String>(json, r'default_group_id'),
        edges: EntUserEdges.fromJson(json[r'edges']),
        email: mapValueOfType<String>(json, r'email'),
        id: mapValueOfType<String>(json, r'id'),
        isBlocked: mapValueOfType<bool>(json, r'is_blocked'),
        isSuperuser: mapValueOfType<bool>(json, r'is_superuser'),
        name: mapValueOfType<String>(json, r'name'),
        oidcIssuer: mapValueOfType<String>(json, r'oidc_issuer'),
        oidcSubject: mapValueOfType<String>(json, r'oidc_subject'),
        superuser: mapValueOfType<bool>(json, r'superuser'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntUser> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUser>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUser.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUser> mapFromJson(dynamic json) {
    final map = <String, EntUser>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUser.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUser-objects as value to a dart map
  static Map<String, List<EntUser>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUser>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUser.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

