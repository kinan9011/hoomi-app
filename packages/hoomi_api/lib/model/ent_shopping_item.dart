//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntShoppingItem {
  /// Returns a new [EntShoppingItem] instance.
  EntShoppingItem({
    this.actualPrice,
    this.actualQuantity,
    this.category,
    this.checked,
    this.createdAt,
    this.edges,
    this.estimatedPrice,
    this.id,
    this.name,
    this.notes,
    this.origin,
    this.photoPath,
    this.quantity,
    this.sourceItemId,
    this.unit,
    this.updatedAt,
  });

  /// ActualPrice holds the value of the \"actual_price\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? actualPrice;

  /// ActualQuantity holds the value of the \"actual_quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? actualQuantity;

  /// Category holds the value of the \"category\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ShoppingitemCategory? category;

  /// Checked holds the value of the \"checked\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? checked;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ShoppingItemQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntShoppingItemEdges? edges;

  /// EstimatedPrice holds the value of the \"estimated_price\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? estimatedPrice;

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

  /// Notes holds the value of the \"notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// Origin holds the value of the \"origin\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ShoppingitemOrigin? origin;

  /// PhotoPath holds the value of the \"photo_path\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? photoPath;

  /// Quantity holds the value of the \"quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// SourceItemID holds the value of the \"source_item_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceItemId;

  /// Unit holds the value of the \"unit\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ShoppingitemUnit? unit;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntShoppingItem &&
    other.actualPrice == actualPrice &&
    other.actualQuantity == actualQuantity &&
    other.category == category &&
    other.checked == checked &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.estimatedPrice == estimatedPrice &&
    other.id == id &&
    other.name == name &&
    other.notes == notes &&
    other.origin == origin &&
    other.photoPath == photoPath &&
    other.quantity == quantity &&
    other.sourceItemId == sourceItemId &&
    other.unit == unit &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (actualPrice == null ? 0 : actualPrice!.hashCode) +
    (actualQuantity == null ? 0 : actualQuantity!.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (checked == null ? 0 : checked!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (estimatedPrice == null ? 0 : estimatedPrice!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (origin == null ? 0 : origin!.hashCode) +
    (photoPath == null ? 0 : photoPath!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (sourceItemId == null ? 0 : sourceItemId!.hashCode) +
    (unit == null ? 0 : unit!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntShoppingItem[actualPrice=$actualPrice, actualQuantity=$actualQuantity, category=$category, checked=$checked, createdAt=$createdAt, edges=$edges, estimatedPrice=$estimatedPrice, id=$id, name=$name, notes=$notes, origin=$origin, photoPath=$photoPath, quantity=$quantity, sourceItemId=$sourceItemId, unit=$unit, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.actualPrice != null) {
      json[r'actual_price'] = this.actualPrice;
    } else {
      json[r'actual_price'] = null;
    }
    if (this.actualQuantity != null) {
      json[r'actual_quantity'] = this.actualQuantity;
    } else {
      json[r'actual_quantity'] = null;
    }
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.checked != null) {
      json[r'checked'] = this.checked;
    } else {
      json[r'checked'] = null;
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
    if (this.estimatedPrice != null) {
      json[r'estimated_price'] = this.estimatedPrice;
    } else {
      json[r'estimated_price'] = null;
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
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.origin != null) {
      json[r'origin'] = this.origin;
    } else {
      json[r'origin'] = null;
    }
    if (this.photoPath != null) {
      json[r'photo_path'] = this.photoPath;
    } else {
      json[r'photo_path'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.sourceItemId != null) {
      json[r'source_item_id'] = this.sourceItemId;
    } else {
      json[r'source_item_id'] = null;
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

  /// Returns a new [EntShoppingItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntShoppingItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntShoppingItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntShoppingItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntShoppingItem(
        actualPrice: mapValueOfType<int>(json, r'actual_price'),
        actualQuantity: mapValueOfType<int>(json, r'actual_quantity'),
        category: ShoppingitemCategory.fromJson(json[r'category']),
        checked: mapValueOfType<bool>(json, r'checked'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntShoppingItemEdges.fromJson(json[r'edges']),
        estimatedPrice: mapValueOfType<int>(json, r'estimated_price'),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        origin: ShoppingitemOrigin.fromJson(json[r'origin']),
        photoPath: mapValueOfType<String>(json, r'photo_path'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        sourceItemId: mapValueOfType<String>(json, r'source_item_id'),
        unit: ShoppingitemUnit.fromJson(json[r'unit']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntShoppingItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntShoppingItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntShoppingItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntShoppingItem> mapFromJson(dynamic json) {
    final map = <String, EntShoppingItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntShoppingItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntShoppingItem-objects as value to a dart map
  static Map<String, List<EntShoppingItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntShoppingItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntShoppingItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

