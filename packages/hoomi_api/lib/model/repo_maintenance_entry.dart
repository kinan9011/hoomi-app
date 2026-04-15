//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoMaintenanceEntry {
  /// Returns a new [RepoMaintenanceEntry] instance.
  RepoMaintenanceEntry({
    this.completedDate,
    this.cost,
    this.description,
    this.id,
    this.itemId,
    this.name,
    this.recurringIntervalDays,
    this.scheduledDate,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? completedDate;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? cost;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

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
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? recurringIntervalDays;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? scheduledDate;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoMaintenanceEntry &&
    other.completedDate == completedDate &&
    other.cost == cost &&
    other.description == description &&
    other.id == id &&
    other.itemId == itemId &&
    other.name == name &&
    other.recurringIntervalDays == recurringIntervalDays &&
    other.scheduledDate == scheduledDate;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (completedDate == null ? 0 : completedDate!.hashCode) +
    (cost == null ? 0 : cost!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (recurringIntervalDays == null ? 0 : recurringIntervalDays!.hashCode) +
    (scheduledDate == null ? 0 : scheduledDate!.hashCode);

  @override
  String toString() => 'RepoMaintenanceEntry[completedDate=$completedDate, cost=$cost, description=$description, id=$id, itemId=$itemId, name=$name, recurringIntervalDays=$recurringIntervalDays, scheduledDate=$scheduledDate]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.completedDate != null) {
      json[r'completedDate'] = this.completedDate;
    } else {
      json[r'completedDate'] = null;
    }
    if (this.cost != null) {
      json[r'cost'] = this.cost;
    } else {
      json[r'cost'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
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
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.recurringIntervalDays != null) {
      json[r'recurringIntervalDays'] = this.recurringIntervalDays;
    } else {
      json[r'recurringIntervalDays'] = null;
    }
    if (this.scheduledDate != null) {
      json[r'scheduledDate'] = this.scheduledDate;
    } else {
      json[r'scheduledDate'] = null;
    }
    return json;
  }

  /// Returns a new [RepoMaintenanceEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoMaintenanceEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoMaintenanceEntry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoMaintenanceEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoMaintenanceEntry(
        completedDate: mapValueOfType<String>(json, r'completedDate'),
        cost: mapValueOfType<String>(json, r'cost'),
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'itemId'),
        name: mapValueOfType<String>(json, r'name'),
        recurringIntervalDays: mapValueOfType<int>(json, r'recurringIntervalDays'),
        scheduledDate: mapValueOfType<String>(json, r'scheduledDate'),
      );
    }
    return null;
  }

  static List<RepoMaintenanceEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoMaintenanceEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoMaintenanceEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoMaintenanceEntry> mapFromJson(dynamic json) {
    final map = <String, RepoMaintenanceEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoMaintenanceEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoMaintenanceEntry-objects as value to a dart map
  static Map<String, List<RepoMaintenanceEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoMaintenanceEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoMaintenanceEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

