//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntItemEdges {
  /// Returns a new [EntItemEdges] instance.
  EntItemEdges({
    this.activityLog = const [],
    this.attachments = const [],
    this.children = const [],
    this.conditionEntries = const [],
    this.fields = const [],
    this.group,
    this.lendingRecords = const [],
    this.location,
    this.maintenanceEntries = const [],
    this.parent,
    this.tag = const [],
  });

  /// ActivityLog holds the value of the activity_log edge.
  List<EntActivityLog> activityLog;

  /// Attachments holds the value of the attachments edge.
  List<EntAttachment> attachments;

  /// Children holds the value of the children edge.
  List<EntItem> children;

  /// ConditionEntries holds the value of the condition_entries edge.
  List<EntConditionEntry> conditionEntries;

  /// Fields holds the value of the fields edge.
  List<EntItemField> fields;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// LendingRecords holds the value of the lending_records edge.
  List<EntLendingRecord> lendingRecords;

  /// Location holds the value of the location edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLocation? location;

  /// MaintenanceEntries holds the value of the maintenance_entries edge.
  List<EntMaintenanceEntry> maintenanceEntries;

  /// Parent holds the value of the parent edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntItem? parent;

  /// Tag holds the value of the tag edge.
  List<EntTag> tag;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntItemEdges &&
    _deepEquality.equals(other.activityLog, activityLog) &&
    _deepEquality.equals(other.attachments, attachments) &&
    _deepEquality.equals(other.children, children) &&
    _deepEquality.equals(other.conditionEntries, conditionEntries) &&
    _deepEquality.equals(other.fields, fields) &&
    other.group == group &&
    _deepEquality.equals(other.lendingRecords, lendingRecords) &&
    other.location == location &&
    _deepEquality.equals(other.maintenanceEntries, maintenanceEntries) &&
    other.parent == parent &&
    _deepEquality.equals(other.tag, tag);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (activityLog.hashCode) +
    (attachments.hashCode) +
    (children.hashCode) +
    (conditionEntries.hashCode) +
    (fields.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (lendingRecords.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (maintenanceEntries.hashCode) +
    (parent == null ? 0 : parent!.hashCode) +
    (tag.hashCode);

  @override
  String toString() => 'EntItemEdges[activityLog=$activityLog, attachments=$attachments, children=$children, conditionEntries=$conditionEntries, fields=$fields, group=$group, lendingRecords=$lendingRecords, location=$location, maintenanceEntries=$maintenanceEntries, parent=$parent, tag=$tag]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'activity_log'] = this.activityLog;
      json[r'attachments'] = this.attachments;
      json[r'children'] = this.children;
      json[r'condition_entries'] = this.conditionEntries;
      json[r'fields'] = this.fields;
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
      json[r'lending_records'] = this.lendingRecords;
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
      json[r'maintenance_entries'] = this.maintenanceEntries;
    if (this.parent != null) {
      json[r'parent'] = this.parent;
    } else {
      json[r'parent'] = null;
    }
      json[r'tag'] = this.tag;
    return json;
  }

  /// Returns a new [EntItemEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntItemEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntItemEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntItemEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntItemEdges(
        activityLog: EntActivityLog.listFromJson(json[r'activity_log']),
        attachments: EntAttachment.listFromJson(json[r'attachments']),
        children: EntItem.listFromJson(json[r'children']),
        conditionEntries: EntConditionEntry.listFromJson(json[r'condition_entries']),
        fields: EntItemField.listFromJson(json[r'fields']),
        group: EntGroup.fromJson(json[r'group']),
        lendingRecords: EntLendingRecord.listFromJson(json[r'lending_records']),
        location: EntLocation.fromJson(json[r'location']),
        maintenanceEntries: EntMaintenanceEntry.listFromJson(json[r'maintenance_entries']),
        parent: EntItem.fromJson(json[r'parent']),
        tag: EntTag.listFromJson(json[r'tag']),
      );
    }
    return null;
  }

  static List<EntItemEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntItemEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntItemEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntItemEdges> mapFromJson(dynamic json) {
    final map = <String, EntItemEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntItemEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntItemEdges-objects as value to a dart map
  static Map<String, List<EntItemEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntItemEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntItemEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

