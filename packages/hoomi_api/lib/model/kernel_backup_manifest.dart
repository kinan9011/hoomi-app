//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class KernelBackupManifest {
  /// Returns a new [KernelBackupManifest] instance.
  KernelBackupManifest({
    this.appVersion,
    this.createdAt,
    this.groupId,
    this.groupName,
    this.modulesIncluded = const [],
    this.totalAttachments,
    this.totalItems,
    this.totalSizeBytes,
    this.version,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? appVersion;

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
  String? groupId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? groupName;

  List<String> modulesIncluded;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalAttachments;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalItems;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalSizeBytes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is KernelBackupManifest &&
    other.appVersion == appVersion &&
    other.createdAt == createdAt &&
    other.groupId == groupId &&
    other.groupName == groupName &&
    _deepEquality.equals(other.modulesIncluded, modulesIncluded) &&
    other.totalAttachments == totalAttachments &&
    other.totalItems == totalItems &&
    other.totalSizeBytes == totalSizeBytes &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (appVersion == null ? 0 : appVersion!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (groupId == null ? 0 : groupId!.hashCode) +
    (groupName == null ? 0 : groupName!.hashCode) +
    (modulesIncluded.hashCode) +
    (totalAttachments == null ? 0 : totalAttachments!.hashCode) +
    (totalItems == null ? 0 : totalItems!.hashCode) +
    (totalSizeBytes == null ? 0 : totalSizeBytes!.hashCode) +
    (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'KernelBackupManifest[appVersion=$appVersion, createdAt=$createdAt, groupId=$groupId, groupName=$groupName, modulesIncluded=$modulesIncluded, totalAttachments=$totalAttachments, totalItems=$totalItems, totalSizeBytes=$totalSizeBytes, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.appVersion != null) {
      json[r'app_version'] = this.appVersion;
    } else {
      json[r'app_version'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.groupId != null) {
      json[r'group_id'] = this.groupId;
    } else {
      json[r'group_id'] = null;
    }
    if (this.groupName != null) {
      json[r'group_name'] = this.groupName;
    } else {
      json[r'group_name'] = null;
    }
      json[r'modules_included'] = this.modulesIncluded;
    if (this.totalAttachments != null) {
      json[r'total_attachments'] = this.totalAttachments;
    } else {
      json[r'total_attachments'] = null;
    }
    if (this.totalItems != null) {
      json[r'total_items'] = this.totalItems;
    } else {
      json[r'total_items'] = null;
    }
    if (this.totalSizeBytes != null) {
      json[r'total_size_bytes'] = this.totalSizeBytes;
    } else {
      json[r'total_size_bytes'] = null;
    }
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [KernelBackupManifest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static KernelBackupManifest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "KernelBackupManifest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "KernelBackupManifest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return KernelBackupManifest(
        appVersion: mapValueOfType<String>(json, r'app_version'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        groupId: mapValueOfType<String>(json, r'group_id'),
        groupName: mapValueOfType<String>(json, r'group_name'),
        modulesIncluded: json[r'modules_included'] is Iterable
            ? (json[r'modules_included'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        totalAttachments: mapValueOfType<int>(json, r'total_attachments'),
        totalItems: mapValueOfType<int>(json, r'total_items'),
        totalSizeBytes: mapValueOfType<int>(json, r'total_size_bytes'),
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<KernelBackupManifest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <KernelBackupManifest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = KernelBackupManifest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, KernelBackupManifest> mapFromJson(dynamic json) {
    final map = <String, KernelBackupManifest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = KernelBackupManifest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of KernelBackupManifest-objects as value to a dart map
  static Map<String, List<KernelBackupManifest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<KernelBackupManifest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = KernelBackupManifest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

