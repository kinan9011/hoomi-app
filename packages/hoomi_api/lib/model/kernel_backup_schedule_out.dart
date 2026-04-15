//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class KernelBackupScheduleOut {
  /// Returns a new [KernelBackupScheduleOut] instance.
  KernelBackupScheduleOut({
    this.createdAt,
    this.dayOfMonth,
    this.dayOfWeek,
    this.destinations = const [],
    this.enabled,
    this.frequency,
    this.id,
    this.includeAttachments,
    this.lastRunAt,
    this.lastRunStatus,
    this.modules = const [],
    this.name,
    this.retentionCount,
    this.timeOfDay,
    this.updatedAt,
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
  int? dayOfMonth;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? dayOfWeek;

  List<Object> destinations;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? frequency;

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
  bool? includeAttachments;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastRunAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastRunStatus;

  List<String> modules;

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
  int? retentionCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? timeOfDay;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is KernelBackupScheduleOut &&
    other.createdAt == createdAt &&
    other.dayOfMonth == dayOfMonth &&
    other.dayOfWeek == dayOfWeek &&
    _deepEquality.equals(other.destinations, destinations) &&
    other.enabled == enabled &&
    other.frequency == frequency &&
    other.id == id &&
    other.includeAttachments == includeAttachments &&
    other.lastRunAt == lastRunAt &&
    other.lastRunStatus == lastRunStatus &&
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
    (enabled == null ? 0 : enabled!.hashCode) +
    (frequency == null ? 0 : frequency!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (includeAttachments == null ? 0 : includeAttachments!.hashCode) +
    (lastRunAt == null ? 0 : lastRunAt!.hashCode) +
    (lastRunStatus == null ? 0 : lastRunStatus!.hashCode) +
    (modules.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (retentionCount == null ? 0 : retentionCount!.hashCode) +
    (timeOfDay == null ? 0 : timeOfDay!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'KernelBackupScheduleOut[createdAt=$createdAt, dayOfMonth=$dayOfMonth, dayOfWeek=$dayOfWeek, destinations=$destinations, enabled=$enabled, frequency=$frequency, id=$id, includeAttachments=$includeAttachments, lastRunAt=$lastRunAt, lastRunStatus=$lastRunStatus, modules=$modules, name=$name, retentionCount=$retentionCount, timeOfDay=$timeOfDay, updatedAt=$updatedAt]';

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
    if (this.lastRunAt != null) {
      json[r'last_run_at'] = this.lastRunAt;
    } else {
      json[r'last_run_at'] = null;
    }
    if (this.lastRunStatus != null) {
      json[r'last_run_status'] = this.lastRunStatus;
    } else {
      json[r'last_run_status'] = null;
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

  /// Returns a new [KernelBackupScheduleOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static KernelBackupScheduleOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "KernelBackupScheduleOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "KernelBackupScheduleOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return KernelBackupScheduleOut(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        dayOfMonth: mapValueOfType<int>(json, r'day_of_month'),
        dayOfWeek: mapValueOfType<int>(json, r'day_of_week'),
        destinations: json[r'destinations'] == null ? const [] : (json[r'destinations'] as List).cast<Object>(),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        frequency: mapValueOfType<String>(json, r'frequency'),
        id: mapValueOfType<String>(json, r'id'),
        includeAttachments: mapValueOfType<bool>(json, r'include_attachments'),
        lastRunAt: mapValueOfType<String>(json, r'last_run_at'),
        lastRunStatus: mapValueOfType<String>(json, r'last_run_status'),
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

  static List<KernelBackupScheduleOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <KernelBackupScheduleOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = KernelBackupScheduleOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, KernelBackupScheduleOut> mapFromJson(dynamic json) {
    final map = <String, KernelBackupScheduleOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = KernelBackupScheduleOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of KernelBackupScheduleOut-objects as value to a dart map
  static Map<String, List<KernelBackupScheduleOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<KernelBackupScheduleOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = KernelBackupScheduleOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

