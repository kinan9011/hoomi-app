//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntMaintenanceEntry {
  /// Returns a new [EntMaintenanceEntry] instance.
  EntMaintenanceEntry({
    this.cost,
    this.createdAt,
    this.date,
    this.description,
    this.edges,
    this.id,
    this.itemId,
    this.name,
    this.recurringIntervalDays,
    this.scheduledDate,
    this.updatedAt,
  });

  /// Cost holds the value of the \"cost\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? cost;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Date holds the value of the \"date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? date;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the MaintenanceEntryQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntMaintenanceEntryEdges? edges;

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

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// RecurringIntervalDays holds the value of the \"recurring_interval_days\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? recurringIntervalDays;

  /// ScheduledDate holds the value of the \"scheduled_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? scheduledDate;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntMaintenanceEntry &&
    other.cost == cost &&
    other.createdAt == createdAt &&
    other.date == date &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.itemId == itemId &&
    other.name == name &&
    other.recurringIntervalDays == recurringIntervalDays &&
    other.scheduledDate == scheduledDate &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (cost == null ? 0 : cost!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (date == null ? 0 : date!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (recurringIntervalDays == null ? 0 : recurringIntervalDays!.hashCode) +
    (scheduledDate == null ? 0 : scheduledDate!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntMaintenanceEntry[cost=$cost, createdAt=$createdAt, date=$date, description=$description, edges=$edges, id=$id, itemId=$itemId, name=$name, recurringIntervalDays=$recurringIntervalDays, scheduledDate=$scheduledDate, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.cost != null) {
      json[r'cost'] = this.cost;
    } else {
      json[r'cost'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.date != null) {
      json[r'date'] = this.date;
    } else {
      json[r'date'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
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
    if (this.itemId != null) {
      json[r'item_id'] = this.itemId;
    } else {
      json[r'item_id'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.recurringIntervalDays != null) {
      json[r'recurring_interval_days'] = this.recurringIntervalDays;
    } else {
      json[r'recurring_interval_days'] = null;
    }
    if (this.scheduledDate != null) {
      json[r'scheduled_date'] = this.scheduledDate;
    } else {
      json[r'scheduled_date'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntMaintenanceEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntMaintenanceEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntMaintenanceEntry[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntMaintenanceEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntMaintenanceEntry(
        cost: num.parse('${json[r'cost']}'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        date: mapValueOfType<String>(json, r'date'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntMaintenanceEntryEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'item_id'),
        name: mapValueOfType<String>(json, r'name'),
        recurringIntervalDays: mapValueOfType<int>(json, r'recurring_interval_days'),
        scheduledDate: mapValueOfType<String>(json, r'scheduled_date'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntMaintenanceEntry> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntMaintenanceEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntMaintenanceEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntMaintenanceEntry> mapFromJson(dynamic json) {
    final map = <String, EntMaintenanceEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntMaintenanceEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntMaintenanceEntry-objects as value to a dart map
  static Map<String, List<EntMaintenanceEntry>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntMaintenanceEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntMaintenanceEntry.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

