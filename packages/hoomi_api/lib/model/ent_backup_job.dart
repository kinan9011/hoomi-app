//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntBackupJob {
  /// Returns a new [EntBackupJob] instance.
  EntBackupJob({
    this.cleanupRetries,
    this.completedAt,
    this.createdAt,
    this.destinationKeys = const {},
    this.edges,
    this.error,
    this.fileKey,
    this.fileSize,
    this.id,
    this.mode,
    this.modules = const [],
    this.progress = const {},
    this.scheduleId,
    this.source_,
    this.startedAt,
    this.status,
    this.strategy,
    this.type,
    this.updatedAt,
  });

  /// CleanupRetries holds the value of the \"cleanup_retries\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? cleanupRetries;

  /// CompletedAt holds the value of the \"completed_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? completedAt;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// DestinationKeys holds the value of the \"destination_keys\" field.
  Map<String, String> destinationKeys;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the BackupJobQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntBackupJobEdges? edges;

  /// Error holds the value of the \"error\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? error;

  /// FileKey holds the value of the \"file_key\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? fileKey;

  /// FileSize holds the value of the \"file_size\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? fileSize;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// Mode holds the value of the \"mode\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupjobMode? mode;

  /// Modules holds the value of the \"modules\" field.
  List<String> modules;

  /// Progress holds the value of the \"progress\" field.
  Map<String, Object> progress;

  /// ScheduleID holds the value of the \"schedule_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? scheduleId;

  /// Source holds the value of the \"source\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupjobSource? source_;

  /// StartedAt holds the value of the \"started_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? startedAt;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupjobStatus? status;

  /// Strategy holds the value of the \"strategy\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupjobStrategy? strategy;

  /// Type holds the value of the \"type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  BackupjobType? type;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntBackupJob &&
    other.cleanupRetries == cleanupRetries &&
    other.completedAt == completedAt &&
    other.createdAt == createdAt &&
    _deepEquality.equals(other.destinationKeys, destinationKeys) &&
    other.edges == edges &&
    other.error == error &&
    other.fileKey == fileKey &&
    other.fileSize == fileSize &&
    other.id == id &&
    other.mode == mode &&
    _deepEquality.equals(other.modules, modules) &&
    _deepEquality.equals(other.progress, progress) &&
    other.scheduleId == scheduleId &&
    other.source_ == source_ &&
    other.startedAt == startedAt &&
    other.status == status &&
    other.strategy == strategy &&
    other.type == type &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (cleanupRetries == null ? 0 : cleanupRetries!.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (destinationKeys.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (error == null ? 0 : error!.hashCode) +
    (fileKey == null ? 0 : fileKey!.hashCode) +
    (fileSize == null ? 0 : fileSize!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (mode == null ? 0 : mode!.hashCode) +
    (modules.hashCode) +
    (progress.hashCode) +
    (scheduleId == null ? 0 : scheduleId!.hashCode) +
    (source_ == null ? 0 : source_!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (strategy == null ? 0 : strategy!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntBackupJob[cleanupRetries=$cleanupRetries, completedAt=$completedAt, createdAt=$createdAt, destinationKeys=$destinationKeys, edges=$edges, error=$error, fileKey=$fileKey, fileSize=$fileSize, id=$id, mode=$mode, modules=$modules, progress=$progress, scheduleId=$scheduleId, source_=$source_, startedAt=$startedAt, status=$status, strategy=$strategy, type=$type, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.cleanupRetries != null) {
      json[r'cleanup_retries'] = this.cleanupRetries;
    } else {
      json[r'cleanup_retries'] = null;
    }
    if (this.completedAt != null) {
      json[r'completed_at'] = this.completedAt;
    } else {
      json[r'completed_at'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
      json[r'destination_keys'] = this.destinationKeys;
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    if (this.fileKey != null) {
      json[r'file_key'] = this.fileKey;
    } else {
      json[r'file_key'] = null;
    }
    if (this.fileSize != null) {
      json[r'file_size'] = this.fileSize;
    } else {
      json[r'file_size'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.mode != null) {
      json[r'mode'] = this.mode;
    } else {
      json[r'mode'] = null;
    }
      json[r'modules'] = this.modules;
      json[r'progress'] = this.progress;
    if (this.scheduleId != null) {
      json[r'schedule_id'] = this.scheduleId;
    } else {
      json[r'schedule_id'] = null;
    }
    if (this.source_ != null) {
      json[r'source'] = this.source_;
    } else {
      json[r'source'] = null;
    }
    if (this.startedAt != null) {
      json[r'started_at'] = this.startedAt;
    } else {
      json[r'started_at'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.strategy != null) {
      json[r'strategy'] = this.strategy;
    } else {
      json[r'strategy'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntBackupJob] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntBackupJob? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntBackupJob[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntBackupJob[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntBackupJob(
        cleanupRetries: mapValueOfType<int>(json, r'cleanup_retries'),
        completedAt: mapValueOfType<String>(json, r'completed_at'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        destinationKeys: mapCastOfType<String, String>(json, r'destination_keys') ?? const {},
        edges: EntBackupJobEdges.fromJson(json[r'edges']),
        error: mapValueOfType<String>(json, r'error'),
        fileKey: mapValueOfType<String>(json, r'file_key'),
        fileSize: mapValueOfType<int>(json, r'file_size'),
        id: mapValueOfType<String>(json, r'id'),
        mode: BackupjobMode.fromJson(json[r'mode']),
        modules: json[r'modules'] is Iterable
            ? (json[r'modules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        progress: mapCastOfType<String, Object>(json, r'progress') ?? const {},
        scheduleId: mapValueOfType<String>(json, r'schedule_id'),
        source_: BackupjobSource.fromJson(json[r'source']),
        startedAt: mapValueOfType<String>(json, r'started_at'),
        status: BackupjobStatus.fromJson(json[r'status']),
        strategy: BackupjobStrategy.fromJson(json[r'strategy']),
        type: BackupjobType.fromJson(json[r'type']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntBackupJob> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntBackupJob>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntBackupJob.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntBackupJob> mapFromJson(dynamic json) {
    final map = <String, EntBackupJob>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntBackupJob.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntBackupJob-objects as value to a dart map
  static Map<String, List<EntBackupJob>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntBackupJob>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntBackupJob.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

