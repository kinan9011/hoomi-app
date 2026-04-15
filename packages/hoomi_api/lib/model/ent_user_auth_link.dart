//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserAuthLink {
  /// Returns a new [EntUserAuthLink] instance.
  EntUserAuthLink({
    this.createdAt,
    this.edges,
    this.id,
    this.providerEmail,
    this.providerSlug,
    this.providerSubject,
    this.updatedAt,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserAuthLinkQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserAuthLinkEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ProviderEmail holds the value of the \"provider_email\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? providerEmail;

  /// ProviderSlug holds the value of the \"provider_slug\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? providerSlug;

  /// ProviderSubject holds the value of the \"provider_subject\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? providerSubject;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserAuthLink &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.id == id &&
    other.providerEmail == providerEmail &&
    other.providerSlug == providerSlug &&
    other.providerSubject == providerSubject &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (providerEmail == null ? 0 : providerEmail!.hashCode) +
    (providerSlug == null ? 0 : providerSlug!.hashCode) +
    (providerSubject == null ? 0 : providerSubject!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntUserAuthLink[createdAt=$createdAt, edges=$edges, id=$id, providerEmail=$providerEmail, providerSlug=$providerSlug, providerSubject=$providerSubject, updatedAt=$updatedAt]';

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
    if (this.providerEmail != null) {
      json[r'provider_email'] = this.providerEmail;
    } else {
      json[r'provider_email'] = null;
    }
    if (this.providerSlug != null) {
      json[r'provider_slug'] = this.providerSlug;
    } else {
      json[r'provider_slug'] = null;
    }
    if (this.providerSubject != null) {
      json[r'provider_subject'] = this.providerSubject;
    } else {
      json[r'provider_subject'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntUserAuthLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserAuthLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserAuthLink[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserAuthLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserAuthLink(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntUserAuthLinkEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        providerEmail: mapValueOfType<String>(json, r'provider_email'),
        providerSlug: mapValueOfType<String>(json, r'provider_slug'),
        providerSubject: mapValueOfType<String>(json, r'provider_subject'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntUserAuthLink> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserAuthLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserAuthLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserAuthLink> mapFromJson(dynamic json) {
    final map = <String, EntUserAuthLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserAuthLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserAuthLink-objects as value to a dart map
  static Map<String, List<EntUserAuthLink>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserAuthLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserAuthLink.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

