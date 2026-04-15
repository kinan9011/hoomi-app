//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoGroupInvitation {
  /// Returns a new [RepoGroupInvitation] instance.
  RepoGroupInvitation({
    this.expiresAt,
    this.group,
    this.id,
    this.uses,
  });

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
  RepoGroup? group;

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
  int? uses;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoGroupInvitation &&
    other.expiresAt == expiresAt &&
    other.group == group &&
    other.id == id &&
    other.uses == uses;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (uses == null ? 0 : uses!.hashCode);

  @override
  String toString() => 'RepoGroupInvitation[expiresAt=$expiresAt, group=$group, id=$id, uses=$uses]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
    }
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.uses != null) {
      json[r'uses'] = this.uses;
    } else {
      json[r'uses'] = null;
    }
    return json;
  }

  /// Returns a new [RepoGroupInvitation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoGroupInvitation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoGroupInvitation[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoGroupInvitation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoGroupInvitation(
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        group: RepoGroup.fromJson(json[r'group']),
        id: mapValueOfType<String>(json, r'id'),
        uses: mapValueOfType<int>(json, r'uses'),
      );
    }
    return null;
  }

  static List<RepoGroupInvitation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoGroupInvitation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoGroupInvitation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoGroupInvitation> mapFromJson(dynamic json) {
    final map = <String, RepoGroupInvitation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoGroupInvitation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoGroupInvitation-objects as value to a dart map
  static Map<String, List<RepoGroupInvitation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoGroupInvitation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoGroupInvitation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

