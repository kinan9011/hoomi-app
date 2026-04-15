//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemShareOut {
  /// Returns a new [RepoItemShareOut] instance.
  RepoItemShareOut({
    this.createdAt,
    this.expiresAt,
    this.groupId,
    this.id,
    this.itemIds,
    this.locationId,
    this.shareToken,
    this.tagIds,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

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
  String? itemIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? locationId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? shareToken;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? tagIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemShareOut &&
    other.createdAt == createdAt &&
    other.expiresAt == expiresAt &&
    other.groupId == groupId &&
    other.id == id &&
    other.itemIds == itemIds &&
    other.locationId == locationId &&
    other.shareToken == shareToken &&
    other.tagIds == tagIds;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (groupId == null ? 0 : groupId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemIds == null ? 0 : itemIds!.hashCode) +
    (locationId == null ? 0 : locationId!.hashCode) +
    (shareToken == null ? 0 : shareToken!.hashCode) +
    (tagIds == null ? 0 : tagIds!.hashCode);

  @override
  String toString() => 'RepoItemShareOut[createdAt=$createdAt, expiresAt=$expiresAt, groupId=$groupId, id=$id, itemIds=$itemIds, locationId=$locationId, shareToken=$shareToken, tagIds=$tagIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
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
    if (this.itemIds != null) {
      json[r'itemIds'] = this.itemIds;
    } else {
      json[r'itemIds'] = null;
    }
    if (this.locationId != null) {
      json[r'locationId'] = this.locationId;
    } else {
      json[r'locationId'] = null;
    }
    if (this.shareToken != null) {
      json[r'shareToken'] = this.shareToken;
    } else {
      json[r'shareToken'] = null;
    }
    if (this.tagIds != null) {
      json[r'tagIds'] = this.tagIds;
    } else {
      json[r'tagIds'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemShareOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemShareOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemShareOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemShareOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemShareOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        groupId: mapValueOfType<String>(json, r'groupId'),
        id: mapValueOfType<String>(json, r'id'),
        itemIds: mapValueOfType<String>(json, r'itemIds'),
        locationId: mapValueOfType<String>(json, r'locationId'),
        shareToken: mapValueOfType<String>(json, r'shareToken'),
        tagIds: mapValueOfType<String>(json, r'tagIds'),
      );
    }
    return null;
  }

  static List<RepoItemShareOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemShareOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemShareOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemShareOut> mapFromJson(dynamic json) {
    final map = <String, RepoItemShareOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemShareOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemShareOut-objects as value to a dart map
  static Map<String, List<RepoItemShareOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemShareOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemShareOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

