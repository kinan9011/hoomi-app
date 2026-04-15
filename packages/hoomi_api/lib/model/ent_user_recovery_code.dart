//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserRecoveryCode {
  /// Returns a new [EntUserRecoveryCode] instance.
  EntUserRecoveryCode({
    this.codeHash,
    this.createdAt,
    this.edges,
    this.id,
    this.updatedAt,
    this.used,
  });

  /// CodeHash holds the value of the \"code_hash\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? codeHash;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserRecoveryCodeQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserRecoveryCodeEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// Used holds the value of the \"used\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? used;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserRecoveryCode &&
    other.codeHash == codeHash &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.id == id &&
    other.updatedAt == updatedAt &&
    other.used == used;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (codeHash == null ? 0 : codeHash!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (used == null ? 0 : used!.hashCode);

  @override
  String toString() => 'EntUserRecoveryCode[codeHash=$codeHash, createdAt=$createdAt, edges=$edges, id=$id, updatedAt=$updatedAt, used=$used]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.codeHash != null) {
      json[r'code_hash'] = this.codeHash;
    } else {
      json[r'code_hash'] = null;
    }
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
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.used != null) {
      json[r'used'] = this.used;
    } else {
      json[r'used'] = null;
    }
    return json;
  }

  /// Returns a new [EntUserRecoveryCode] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserRecoveryCode? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserRecoveryCode[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserRecoveryCode[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserRecoveryCode(
        codeHash: mapValueOfType<String>(json, r'code_hash'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntUserRecoveryCodeEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        used: mapValueOfType<bool>(json, r'used'),
      );
    }
    return null;
  }

  static List<EntUserRecoveryCode> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserRecoveryCode>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserRecoveryCode.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserRecoveryCode> mapFromJson(dynamic json) {
    final map = <String, EntUserRecoveryCode>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserRecoveryCode.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserRecoveryCode-objects as value to a dart map
  static Map<String, List<EntUserRecoveryCode>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserRecoveryCode>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserRecoveryCode.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

