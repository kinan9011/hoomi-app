//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntActivityLog {
  /// Returns a new [EntActivityLog] instance.
  EntActivityLog({
    this.createdAt,
    this.edges,
    this.eventType,
    this.fieldName,
    this.id,
    this.itemId,
    this.newValue,
    this.oldValue,
    this.updatedAt,
    this.userId,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ActivityLogQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntActivityLogEdges? edges;

  /// EventType holds the value of the \"event_type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ActivitylogEventType? eventType;

  /// FieldName holds the value of the \"field_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? fieldName;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ItemID holds the value of the \"item_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemId;

  /// NewValue holds the value of the \"new_value\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? newValue;

  /// OldValue holds the value of the \"old_value\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? oldValue;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// UserID holds the value of the \"user_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntActivityLog &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.eventType == eventType &&
    other.fieldName == fieldName &&
    other.id == id &&
    other.itemId == itemId &&
    other.newValue == newValue &&
    other.oldValue == oldValue &&
    other.updatedAt == updatedAt &&
    other.userId == userId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (fieldName == null ? 0 : fieldName!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (newValue == null ? 0 : newValue!.hashCode) +
    (oldValue == null ? 0 : oldValue!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (userId == null ? 0 : userId!.hashCode);

  @override
  String toString() => 'EntActivityLog[createdAt=$createdAt, edges=$edges, eventType=$eventType, fieldName=$fieldName, id=$id, itemId=$itemId, newValue=$newValue, oldValue=$oldValue, updatedAt=$updatedAt, userId=$userId]';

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
    if (this.eventType != null) {
      json[r'event_type'] = this.eventType;
    } else {
      json[r'event_type'] = null;
    }
    if (this.fieldName != null) {
      json[r'field_name'] = this.fieldName;
    } else {
      json[r'field_name'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.itemId != null) {
      json[r'item_id'] = this.itemId;
    } else {
      json[r'item_id'] = null;
    }
    if (this.newValue != null) {
      json[r'new_value'] = this.newValue;
    } else {
      json[r'new_value'] = null;
    }
    if (this.oldValue != null) {
      json[r'old_value'] = this.oldValue;
    } else {
      json[r'old_value'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.userId != null) {
      json[r'user_id'] = this.userId;
    } else {
      json[r'user_id'] = null;
    }
    return json;
  }

  /// Returns a new [EntActivityLog] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntActivityLog? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntActivityLog[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntActivityLog[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntActivityLog(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntActivityLogEdges.fromJson(json[r'edges']),
        eventType: ActivitylogEventType.fromJson(json[r'event_type']),
        fieldName: mapValueOfType<String>(json, r'field_name'),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'item_id'),
        newValue: mapValueOfType<String>(json, r'new_value'),
        oldValue: mapValueOfType<String>(json, r'old_value'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        userId: mapValueOfType<String>(json, r'user_id'),
      );
    }
    return null;
  }

  static List<EntActivityLog> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntActivityLog>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntActivityLog.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntActivityLog> mapFromJson(dynamic json) {
    final map = <String, EntActivityLog>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntActivityLog.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntActivityLog-objects as value to a dart map
  static Map<String, List<EntActivityLog>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntActivityLog>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntActivityLog.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

