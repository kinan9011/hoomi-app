//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserTOTP {
  /// Returns a new [EntUserTOTP] instance.
  EntUserTOTP({
    this.createdAt,
    this.edges,
    this.id,
    this.lastUsedCounter,
    this.updatedAt,
    this.verified,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserTOTPQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserTOTPEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// LastUsedCounter holds the value of the \"last_used_counter\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? lastUsedCounter;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// Verified holds the value of the \"verified\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? verified;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserTOTP &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.id == id &&
    other.lastUsedCounter == lastUsedCounter &&
    other.updatedAt == updatedAt &&
    other.verified == verified;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (lastUsedCounter == null ? 0 : lastUsedCounter!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (verified == null ? 0 : verified!.hashCode);

  @override
  String toString() => 'EntUserTOTP[createdAt=$createdAt, edges=$edges, id=$id, lastUsedCounter=$lastUsedCounter, updatedAt=$updatedAt, verified=$verified]';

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
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.lastUsedCounter != null) {
      json[r'last_used_counter'] = this.lastUsedCounter;
    } else {
      json[r'last_used_counter'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.verified != null) {
      json[r'verified'] = this.verified;
    } else {
      json[r'verified'] = null;
    }
    return json;
  }

  /// Returns a new [EntUserTOTP] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserTOTP? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserTOTP[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserTOTP[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserTOTP(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntUserTOTPEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        lastUsedCounter: mapValueOfType<int>(json, r'last_used_counter'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        verified: mapValueOfType<bool>(json, r'verified'),
      );
    }
    return null;
  }

  static List<EntUserTOTP> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserTOTP>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserTOTP.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserTOTP> mapFromJson(dynamic json) {
    final map = <String, EntUserTOTP>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserTOTP.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserTOTP-objects as value to a dart map
  static Map<String, List<EntUserTOTP>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserTOTP>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserTOTP.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

