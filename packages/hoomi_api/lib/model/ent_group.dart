//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntGroup {
  /// Returns a new [EntGroup] instance.
  EntGroup({
    this.createdAt,
    this.currency,
    this.edges,
    this.id,
    this.name,
    this.ownerId,
    this.require2fa,
    this.status,
    this.storageLimitBytes,
    this.storageUsedBytes,
    this.timezone,
    this.updatedAt,
    this.warrantyAlertDays,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Currency holds the value of the \"currency\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the GroupQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroupEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// Billing owner — authoritative for all collection-scoped limit checks
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ownerId;

  /// Require2fa holds the value of the \"require_2fa\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? require2fa;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  GroupStatus? status;

  /// StorageLimitBytes holds the value of the \"storage_limit_bytes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? storageLimitBytes;

  /// StorageUsedBytes holds the value of the \"storage_used_bytes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? storageUsedBytes;

  /// Timezone holds the value of the \"timezone\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? timezone;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// WarrantyAlertDays holds the value of the \"warranty_alert_days\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? warrantyAlertDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntGroup &&
    other.createdAt == createdAt &&
    other.currency == currency &&
    other.edges == edges &&
    other.id == id &&
    other.name == name &&
    other.ownerId == ownerId &&
    other.require2fa == require2fa &&
    other.status == status &&
    other.storageLimitBytes == storageLimitBytes &&
    other.storageUsedBytes == storageUsedBytes &&
    other.timezone == timezone &&
    other.updatedAt == updatedAt &&
    other.warrantyAlertDays == warrantyAlertDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (ownerId == null ? 0 : ownerId!.hashCode) +
    (require2fa == null ? 0 : require2fa!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (storageLimitBytes == null ? 0 : storageLimitBytes!.hashCode) +
    (storageUsedBytes == null ? 0 : storageUsedBytes!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (warrantyAlertDays == null ? 0 : warrantyAlertDays!.hashCode);

  @override
  String toString() => 'EntGroup[createdAt=$createdAt, currency=$currency, edges=$edges, id=$id, name=$name, ownerId=$ownerId, require2fa=$require2fa, status=$status, storageLimitBytes=$storageLimitBytes, storageUsedBytes=$storageUsedBytes, timezone=$timezone, updatedAt=$updatedAt, warrantyAlertDays=$warrantyAlertDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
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
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.ownerId != null) {
      json[r'owner_id'] = this.ownerId;
    } else {
      json[r'owner_id'] = null;
    }
    if (this.require2fa != null) {
      json[r'require_2fa'] = this.require2fa;
    } else {
      json[r'require_2fa'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.storageLimitBytes != null) {
      json[r'storage_limit_bytes'] = this.storageLimitBytes;
    } else {
      json[r'storage_limit_bytes'] = null;
    }
    if (this.storageUsedBytes != null) {
      json[r'storage_used_bytes'] = this.storageUsedBytes;
    } else {
      json[r'storage_used_bytes'] = null;
    }
    if (this.timezone != null) {
      json[r'timezone'] = this.timezone;
    } else {
      json[r'timezone'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.warrantyAlertDays != null) {
      json[r'warranty_alert_days'] = this.warrantyAlertDays;
    } else {
      json[r'warranty_alert_days'] = null;
    }
    return json;
  }

  /// Returns a new [EntGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntGroup[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntGroup(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        currency: mapValueOfType<String>(json, r'currency'),
        edges: EntGroupEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        ownerId: mapValueOfType<String>(json, r'owner_id'),
        require2fa: mapValueOfType<bool>(json, r'require_2fa'),
        status: GroupStatus.fromJson(json[r'status']),
        storageLimitBytes: mapValueOfType<int>(json, r'storage_limit_bytes'),
        storageUsedBytes: mapValueOfType<int>(json, r'storage_used_bytes'),
        timezone: mapValueOfType<String>(json, r'timezone'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        warrantyAlertDays: mapValueOfType<int>(json, r'warranty_alert_days'),
      );
    }
    return null;
  }

  static List<EntGroup> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntGroup> mapFromJson(dynamic json) {
    final map = <String, EntGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntGroup-objects as value to a dart map
  static Map<String, List<EntGroup>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntGroup.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

