//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserWebauthnCredential {
  /// Returns a new [EntUserWebauthnCredential] instance.
  EntUserWebauthnCredential({
    this.aaguid = const [],
    this.attestationType,
    this.createdAt,
    this.credentialId = const [],
    this.edges,
    this.id,
    this.lastUsedAt,
    this.name,
    this.publicKey = const [],
    this.signCount,
    this.updatedAt,
  });

  /// Aaguid holds the value of the \"aaguid\" field.
  List<int> aaguid;

  /// AttestationType holds the value of the \"attestation_type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? attestationType;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// CredentialID holds the value of the \"credential_id\" field.
  List<int> credentialId;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserWebauthnCredentialQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserWebauthnCredentialEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// LastUsedAt holds the value of the \"last_used_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastUsedAt;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// PublicKey holds the value of the \"public_key\" field.
  List<int> publicKey;

  /// SignCount holds the value of the \"sign_count\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? signCount;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserWebauthnCredential &&
    _deepEquality.equals(other.aaguid, aaguid) &&
    other.attestationType == attestationType &&
    other.createdAt == createdAt &&
    _deepEquality.equals(other.credentialId, credentialId) &&
    other.edges == edges &&
    other.id == id &&
    other.lastUsedAt == lastUsedAt &&
    other.name == name &&
    _deepEquality.equals(other.publicKey, publicKey) &&
    other.signCount == signCount &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aaguid.hashCode) +
    (attestationType == null ? 0 : attestationType!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (credentialId.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (lastUsedAt == null ? 0 : lastUsedAt!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (publicKey.hashCode) +
    (signCount == null ? 0 : signCount!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntUserWebauthnCredential[aaguid=$aaguid, attestationType=$attestationType, createdAt=$createdAt, credentialId=$credentialId, edges=$edges, id=$id, lastUsedAt=$lastUsedAt, name=$name, publicKey=$publicKey, signCount=$signCount, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'aaguid'] = this.aaguid;
    if (this.attestationType != null) {
      json[r'attestation_type'] = this.attestationType;
    } else {
      json[r'attestation_type'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
      json[r'credential_id'] = this.credentialId;
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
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
      json[r'public_key'] = this.publicKey;
    if (this.signCount != null) {
      json[r'sign_count'] = this.signCount;
    } else {
      json[r'sign_count'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntUserWebauthnCredential] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserWebauthnCredential? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserWebauthnCredential[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserWebauthnCredential[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserWebauthnCredential(
        aaguid: json[r'aaguid'] is Iterable
            ? (json[r'aaguid'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        attestationType: mapValueOfType<String>(json, r'attestation_type'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        credentialId: json[r'credential_id'] is Iterable
            ? (json[r'credential_id'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        edges: EntUserWebauthnCredentialEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        lastUsedAt: mapValueOfType<String>(json, r'last_used_at'),
        name: mapValueOfType<String>(json, r'name'),
        publicKey: json[r'public_key'] is Iterable
            ? (json[r'public_key'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        signCount: mapValueOfType<int>(json, r'sign_count'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntUserWebauthnCredential> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserWebauthnCredential>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserWebauthnCredential.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserWebauthnCredential> mapFromJson(dynamic json) {
    final map = <String, EntUserWebauthnCredential>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserWebauthnCredential.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserWebauthnCredential-objects as value to a dart map
  static Map<String, List<EntUserWebauthnCredential>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserWebauthnCredential>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserWebauthnCredential.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

