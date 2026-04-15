//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntSuppliesAuditLog {
  /// Returns a new [EntSuppliesAuditLog] instance.
  EntSuppliesAuditLog({
    this.action,
    this.categoryName,
    this.createdAt,
    this.edges,
    this.id,
    this.itemName,
    this.locationName,
    this.quantity,
    this.suppliesItemId,
    this.unit,
    this.updatedAt,
  });

  /// Action holds the value of the \"action\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SuppliesauditlogAction? action;

  /// CategoryName holds the value of the \"category_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? categoryName;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the SuppliesAuditLogQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntSuppliesAuditLogEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ItemName holds the value of the \"item_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemName;

  /// LocationName holds the value of the \"location_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? locationName;

  /// Quantity holds the value of the \"quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// SuppliesItemID holds the value of the \"supplies_item_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? suppliesItemId;

  /// Unit holds the value of the \"unit\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? unit;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntSuppliesAuditLog &&
    other.action == action &&
    other.categoryName == categoryName &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.id == id &&
    other.itemName == itemName &&
    other.locationName == locationName &&
    other.quantity == quantity &&
    other.suppliesItemId == suppliesItemId &&
    other.unit == unit &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (action == null ? 0 : action!.hashCode) +
    (categoryName == null ? 0 : categoryName!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemName == null ? 0 : itemName!.hashCode) +
    (locationName == null ? 0 : locationName!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (suppliesItemId == null ? 0 : suppliesItemId!.hashCode) +
    (unit == null ? 0 : unit!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntSuppliesAuditLog[action=$action, categoryName=$categoryName, createdAt=$createdAt, edges=$edges, id=$id, itemName=$itemName, locationName=$locationName, quantity=$quantity, suppliesItemId=$suppliesItemId, unit=$unit, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.action != null) {
      json[r'action'] = this.action;
    } else {
      json[r'action'] = null;
    }
    if (this.categoryName != null) {
      json[r'category_name'] = this.categoryName;
    } else {
      json[r'category_name'] = null;
    }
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
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.itemName != null) {
      json[r'item_name'] = this.itemName;
    } else {
      json[r'item_name'] = null;
    }
    if (this.locationName != null) {
      json[r'location_name'] = this.locationName;
    } else {
      json[r'location_name'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.suppliesItemId != null) {
      json[r'supplies_item_id'] = this.suppliesItemId;
    } else {
      json[r'supplies_item_id'] = null;
    }
    if (this.unit != null) {
      json[r'unit'] = this.unit;
    } else {
      json[r'unit'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntSuppliesAuditLog] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntSuppliesAuditLog? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntSuppliesAuditLog[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntSuppliesAuditLog[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntSuppliesAuditLog(
        action: SuppliesauditlogAction.fromJson(json[r'action']),
        categoryName: mapValueOfType<String>(json, r'category_name'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntSuppliesAuditLogEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        itemName: mapValueOfType<String>(json, r'item_name'),
        locationName: mapValueOfType<String>(json, r'location_name'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        suppliesItemId: mapValueOfType<String>(json, r'supplies_item_id'),
        unit: mapValueOfType<String>(json, r'unit'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntSuppliesAuditLog> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntSuppliesAuditLog>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntSuppliesAuditLog.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntSuppliesAuditLog> mapFromJson(dynamic json) {
    final map = <String, EntSuppliesAuditLog>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntSuppliesAuditLog.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntSuppliesAuditLog-objects as value to a dart map
  static Map<String, List<EntSuppliesAuditLog>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntSuppliesAuditLog>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntSuppliesAuditLog.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

