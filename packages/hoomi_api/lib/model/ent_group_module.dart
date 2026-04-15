//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntGroupModule {
  /// Returns a new [EntGroupModule] instance.
  EntGroupModule({
    this.createdAt,
    this.edges,
    this.enabled,
    this.enabledAt,
    this.groupId,
    this.id,
    this.moduleId,
    this.previousStatus,
    this.settings = const {},
    this.status,
    this.updatedAt,
    this.version,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the GroupModuleQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroupModuleEdges? edges;

  /// Enabled holds the value of the \"enabled\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  /// EnabledAt holds the value of the \"enabled_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? enabledAt;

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

  /// ModuleID holds the value of the \"module_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? moduleId;

  /// PreviousStatus holds the value of the \"previous_status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? previousStatus;

  /// Settings holds the value of the \"settings\" field.
  Map<String, Object> settings;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  GroupmoduleStatus? status;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// Version holds the value of the \"version\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? version;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntGroupModule &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.enabled == enabled &&
    other.enabledAt == enabledAt &&
    other.groupId == groupId &&
    other.id == id &&
    other.moduleId == moduleId &&
    other.previousStatus == previousStatus &&
    _deepEquality.equals(other.settings, settings) &&
    other.status == status &&
    other.updatedAt == updatedAt &&
    other.version == version;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (enabledAt == null ? 0 : enabledAt!.hashCode) +
    (groupId == null ? 0 : groupId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (moduleId == null ? 0 : moduleId!.hashCode) +
    (previousStatus == null ? 0 : previousStatus!.hashCode) +
    (settings.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'EntGroupModule[createdAt=$createdAt, edges=$edges, enabled=$enabled, enabledAt=$enabledAt, groupId=$groupId, id=$id, moduleId=$moduleId, previousStatus=$previousStatus, settings=$settings, status=$status, updatedAt=$updatedAt, version=$version]';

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
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.enabledAt != null) {
      json[r'enabled_at'] = this.enabledAt;
    } else {
      json[r'enabled_at'] = null;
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
    if (this.moduleId != null) {
      json[r'module_id'] = this.moduleId;
    } else {
      json[r'module_id'] = null;
    }
    if (this.previousStatus != null) {
      json[r'previous_status'] = this.previousStatus;
    } else {
      json[r'previous_status'] = null;
    }
      json[r'settings'] = this.settings;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [EntGroupModule] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntGroupModule? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntGroupModule[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntGroupModule[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntGroupModule(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntGroupModuleEdges.fromJson(json[r'edges']),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        enabledAt: mapValueOfType<String>(json, r'enabled_at'),
        groupId: mapValueOfType<String>(json, r'group_id'),
        id: mapValueOfType<String>(json, r'id'),
        moduleId: mapValueOfType<String>(json, r'module_id'),
        previousStatus: mapValueOfType<String>(json, r'previous_status'),
        settings: mapCastOfType<String, Object>(json, r'settings') ?? const {},
        status: GroupmoduleStatus.fromJson(json[r'status']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<EntGroupModule> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntGroupModule>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntGroupModule.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntGroupModule> mapFromJson(dynamic json) {
    final map = <String, EntGroupModule>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntGroupModule.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntGroupModule-objects as value to a dart map
  static Map<String, List<EntGroupModule>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntGroupModule>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntGroupModule.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

