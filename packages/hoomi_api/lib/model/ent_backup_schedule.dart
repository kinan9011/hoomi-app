//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntBackupSchedule {
  /// Returns a new [EntBackupSchedule] instance.
  EntBackupSchedule({
    this.createdAt,
    this.dayOfMonth,
    this.dayOfWeek,
    this.destinations = const [],
    this.edges,
    this.enabled,
    this.frequency,
    this.id,
    this.includeAttachments,
    this.modules = const [],
    this.name,
    this.retentionCount,
    this.timeOfDay,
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

  /// DayOfMonth holds the value of the \"day_of_month\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? dayOfMonth;

  /// DayOfWeek holds the value of the \"day_of_week\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? dayOfWeek;

  /// Destinations holds the value of the \"destinations\" field.
  List<int> destinations;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the BackupScheduleQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntBackupScheduleEdges? edges;

  /// Enabled holds the value of the \"enabled\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  /// Frequency holds the value of the \"frequency\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupscheduleFrequency? frequency;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// IncludeAttachments holds the value of the \"include_attachments\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includeAttachments;

  /// Modules holds the value of the \"modules\" field.
  List<String> modules;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// RetentionCount holds the value of the \"retention_count\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? retentionCount;

  /// TimeOfDay holds the value of the \"time_of_day\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? timeOfDay;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntBackupSchedule &&
    other.createdAt == createdAt &&
    other.dayOfMonth == dayOfMonth &&
    other.dayOfWeek == dayOfWeek &&
    _deepEquality.equals(other.destinations, destinations) &&
    other.edges == edges &&
    other.enabled == enabled &&
    other.frequency == frequency &&
    other.id == id &&
    other.includeAttachments == includeAttachments &&
    _deepEquality.equals(other.modules, modules) &&
    other.name == name &&
    other.retentionCount == retentionCount &&
    other.timeOfDay == timeOfDay &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (dayOfMonth == null ? 0 : dayOfMonth!.hashCode) +
    (dayOfWeek == null ? 0 : dayOfWeek!.hashCode) +
    (destinations.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (frequency == null ? 0 : frequency!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (includeAttachments == null ? 0 : includeAttachments!.hashCode) +
    (modules.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (retentionCount == null ? 0 : retentionCount!.hashCode) +
    (timeOfDay == null ? 0 : timeOfDay!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntBackupSchedule[createdAt=$createdAt, dayOfMonth=$dayOfMonth, dayOfWeek=$dayOfWeek, destinations=$destinations, edges=$edges, enabled=$enabled, frequency=$frequency, id=$id, includeAttachments=$includeAttachments, modules=$modules, name=$name, retentionCount=$retentionCount, timeOfDay=$timeOfDay, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.dayOfMonth != null) {
      json[r'day_of_month'] = this.dayOfMonth;
    } else {
      json[r'day_of_month'] = null;
    }
    if (this.dayOfWeek != null) {
      json[r'day_of_week'] = this.dayOfWeek;
    } else {
      json[r'day_of_week'] = null;
    }
      json[r'destinations'] = this.destinations;
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.frequency != null) {
      json[r'frequency'] = this.frequency;
    } else {
      json[r'frequency'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.includeAttachments != null) {
      json[r'include_attachments'] = this.includeAttachments;
    } else {
      json[r'include_attachments'] = null;
    }
      json[r'modules'] = this.modules;
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.retentionCount != null) {
      json[r'retention_count'] = this.retentionCount;
    } else {
      json[r'retention_count'] = null;
    }
    if (this.timeOfDay != null) {
      json[r'time_of_day'] = this.timeOfDay;
    } else {
      json[r'time_of_day'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntBackupSchedule] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntBackupSchedule? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntBackupSchedule[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntBackupSchedule[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntBackupSchedule(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        dayOfMonth: mapValueOfType<int>(json, r'day_of_month'),
        dayOfWeek: mapValueOfType<int>(json, r'day_of_week'),
        destinations: json[r'destinations'] is Iterable
            ? (json[r'destinations'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        edges: EntBackupScheduleEdges.fromJson(json[r'edges']),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        frequency: BackupscheduleFrequency.fromJson(json[r'frequency']),
        id: mapValueOfType<String>(json, r'id'),
        includeAttachments: mapValueOfType<bool>(json, r'include_attachments'),
        modules: json[r'modules'] is Iterable
            ? (json[r'modules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        name: mapValueOfType<String>(json, r'name'),
        retentionCount: mapValueOfType<int>(json, r'retention_count'),
        timeOfDay: mapValueOfType<String>(json, r'time_of_day'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntBackupSchedule> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntBackupSchedule>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntBackupSchedule.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntBackupSchedule> mapFromJson(dynamic json) {
    final map = <String, EntBackupSchedule>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntBackupSchedule.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntBackupSchedule-objects as value to a dart map
  static Map<String, List<EntBackupSchedule>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntBackupSchedule>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntBackupSchedule.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

