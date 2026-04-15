//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoActivityLogOut {
  /// Returns a new [RepoActivityLogOut] instance.
  RepoActivityLogOut({
    this.createdAt,
    this.eventType,
    this.fieldName,
    this.id,
    this.itemId,
    this.newValue,
    this.oldValue,
    this.userId,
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
  String? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? fieldName;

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
  String? itemId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? newValue;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oldValue;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoActivityLogOut &&
    other.createdAt == createdAt &&
    other.eventType == eventType &&
    other.fieldName == fieldName &&
    other.id == id &&
    other.itemId == itemId &&
    other.newValue == newValue &&
    other.oldValue == oldValue &&
    other.userId == userId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (fieldName == null ? 0 : fieldName!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (newValue == null ? 0 : newValue!.hashCode) +
    (oldValue == null ? 0 : oldValue!.hashCode) +
    (userId == null ? 0 : userId!.hashCode);

  @override
  String toString() => 'RepoActivityLogOut[createdAt=$createdAt, eventType=$eventType, fieldName=$fieldName, id=$id, itemId=$itemId, newValue=$newValue, oldValue=$oldValue, userId=$userId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.eventType != null) {
      json[r'eventType'] = this.eventType;
    } else {
      json[r'eventType'] = null;
    }
    if (this.fieldName != null) {
      json[r'fieldName'] = this.fieldName;
    } else {
      json[r'fieldName'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.itemId != null) {
      json[r'itemId'] = this.itemId;
    } else {
      json[r'itemId'] = null;
    }
    if (this.newValue != null) {
      json[r'newValue'] = this.newValue;
    } else {
      json[r'newValue'] = null;
    }
    if (this.oldValue != null) {
      json[r'oldValue'] = this.oldValue;
    } else {
      json[r'oldValue'] = null;
    }
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    return json;
  }

  /// Returns a new [RepoActivityLogOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoActivityLogOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoActivityLogOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoActivityLogOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoActivityLogOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        eventType: mapValueOfType<String>(json, r'eventType'),
        fieldName: mapValueOfType<String>(json, r'fieldName'),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'itemId'),
        newValue: mapValueOfType<String>(json, r'newValue'),
        oldValue: mapValueOfType<String>(json, r'oldValue'),
        userId: mapValueOfType<String>(json, r'userId'),
      );
    }
    return null;
  }

  static List<RepoActivityLogOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoActivityLogOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoActivityLogOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoActivityLogOut> mapFromJson(dynamic json) {
    final map = <String, RepoActivityLogOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoActivityLogOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoActivityLogOut-objects as value to a dart map
  static Map<String, List<RepoActivityLogOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoActivityLogOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoActivityLogOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

