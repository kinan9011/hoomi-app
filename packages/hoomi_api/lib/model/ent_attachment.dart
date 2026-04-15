//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntAttachment {
  /// Returns a new [EntAttachment] instance.
  EntAttachment({
    this.createdAt,
    this.edges,
    this.groupId,
    this.id,
    this.mimeType,
    this.path,
    this.primary,
    this.reapRetryCount,
    this.sizeBytes,
    this.status,
    this.storageKey,
    this.title,
    this.type,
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

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the AttachmentQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntAttachmentEdges? edges;

  /// GroupID holds the value of the \"group_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? groupId;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// MimeType holds the value of the \"mime_type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? mimeType;

  /// Path holds the value of the \"path\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? path;

  /// Primary holds the value of the \"primary\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? primary;

  /// ReapRetryCount holds the value of the \"reap_retry_count\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? reapRetryCount;

  /// SizeBytes holds the value of the \"size_bytes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sizeBytes;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AttachmentStatus? status;

  /// StorageKey holds the value of the \"storage_key\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? storageKey;

  /// Title holds the value of the \"title\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  /// Type holds the value of the \"type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AttachmentType? type;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntAttachment &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.groupId == groupId &&
    other.id == id &&
    other.mimeType == mimeType &&
    other.path == path &&
    other.primary == primary &&
    other.reapRetryCount == reapRetryCount &&
    other.sizeBytes == sizeBytes &&
    other.status == status &&
    other.storageKey == storageKey &&
    other.title == title &&
    other.type == type &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (groupId == null ? 0 : groupId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (mimeType == null ? 0 : mimeType!.hashCode) +
    (path == null ? 0 : path!.hashCode) +
    (primary == null ? 0 : primary!.hashCode) +
    (reapRetryCount == null ? 0 : reapRetryCount!.hashCode) +
    (sizeBytes == null ? 0 : sizeBytes!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (storageKey == null ? 0 : storageKey!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntAttachment[createdAt=$createdAt, edges=$edges, groupId=$groupId, id=$id, mimeType=$mimeType, path=$path, primary=$primary, reapRetryCount=$reapRetryCount, sizeBytes=$sizeBytes, status=$status, storageKey=$storageKey, title=$title, type=$type, updatedAt=$updatedAt]';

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
    if (this.groupId != null) {
      json[r'group_id'] = this.groupId;
    } else {
      json[r'group_id'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.mimeType != null) {
      json[r'mime_type'] = this.mimeType;
    } else {
      json[r'mime_type'] = null;
    }
    if (this.path != null) {
      json[r'path'] = this.path;
    } else {
      json[r'path'] = null;
    }
    if (this.primary != null) {
      json[r'primary'] = this.primary;
    } else {
      json[r'primary'] = null;
    }
    if (this.reapRetryCount != null) {
      json[r'reap_retry_count'] = this.reapRetryCount;
    } else {
      json[r'reap_retry_count'] = null;
    }
    if (this.sizeBytes != null) {
      json[r'size_bytes'] = this.sizeBytes;
    } else {
      json[r'size_bytes'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.storageKey != null) {
      json[r'storage_key'] = this.storageKey;
    } else {
      json[r'storage_key'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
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

  /// Returns a new [EntAttachment] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntAttachment? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntAttachment[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntAttachment[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntAttachment(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntAttachmentEdges.fromJson(json[r'edges']),
        groupId: mapValueOfType<String>(json, r'group_id'),
        id: mapValueOfType<String>(json, r'id'),
        mimeType: mapValueOfType<String>(json, r'mime_type'),
        path: mapValueOfType<String>(json, r'path'),
        primary: mapValueOfType<bool>(json, r'primary'),
        reapRetryCount: mapValueOfType<int>(json, r'reap_retry_count'),
        sizeBytes: mapValueOfType<int>(json, r'size_bytes'),
        status: AttachmentStatus.fromJson(json[r'status']),
        storageKey: mapValueOfType<String>(json, r'storage_key'),
        title: mapValueOfType<String>(json, r'title'),
        type: AttachmentType.fromJson(json[r'type']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntAttachment> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntAttachment>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntAttachment.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntAttachment> mapFromJson(dynamic json) {
    final map = <String, EntAttachment>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntAttachment.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntAttachment-objects as value to a dart map
  static Map<String, List<EntAttachment>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntAttachment>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntAttachment.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

