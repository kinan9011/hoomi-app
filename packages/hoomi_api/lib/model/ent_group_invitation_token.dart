//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntGroupInvitationToken {
  /// Returns a new [EntGroupInvitationToken] instance.
  EntGroupInvitationToken({
    this.createdAt,
    this.edges,
    this.expiresAt,
    this.id,
    this.token = const [],
    this.updatedAt,
    this.uses,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the GroupInvitationTokenQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroupInvitationTokenEdges? edges;

  /// ExpiresAt holds the value of the \"expires_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiresAt;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// Token holds the value of the \"token\" field.
  List<int> token;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// Uses holds the value of the \"uses\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? uses;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntGroupInvitationToken &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.expiresAt == expiresAt &&
    other.id == id &&
    _deepEquality.equals(other.token, token) &&
    other.updatedAt == updatedAt &&
    other.uses == uses;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (token.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (uses == null ? 0 : uses!.hashCode);

  @override
  String toString() => 'EntGroupInvitationToken[createdAt=$createdAt, edges=$edges, expiresAt=$expiresAt, id=$id, token=$token, updatedAt=$updatedAt, uses=$uses]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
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
      json[r'token'] = this.token;
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.uses != null) {
      json[r'uses'] = this.uses;
    } else {
      json[r'uses'] = null;
    }
    return json;
  }

  /// Returns a new [EntGroupInvitationToken] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntGroupInvitationToken? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntGroupInvitationToken[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntGroupInvitationToken[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntGroupInvitationToken(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntGroupInvitationTokenEdges.fromJson(json[r'edges']),
        expiresAt: mapValueOfType<String>(json, r'expires_at'),
        id: mapValueOfType<String>(json, r'id'),
        token: json[r'token'] is Iterable
            ? (json[r'token'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        uses: mapValueOfType<int>(json, r'uses'),
      );
    }
    return null;
  }

  static List<EntGroupInvitationToken> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntGroupInvitationToken>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntGroupInvitationToken.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntGroupInvitationToken> mapFromJson(dynamic json) {
    final map = <String, EntGroupInvitationToken>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntGroupInvitationToken.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntGroupInvitationToken-objects as value to a dart map
  static Map<String, List<EntGroupInvitationToken>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntGroupInvitationToken>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntGroupInvitationToken.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

