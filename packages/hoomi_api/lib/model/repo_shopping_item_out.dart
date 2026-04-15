//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoShoppingItemOut {
  /// Returns a new [RepoShoppingItemOut] instance.
  RepoShoppingItemOut({
    this.actualPrice,
    this.actualQuantity,
    this.category,
    this.checked,
    this.createdAt,
    this.estimatedPrice,
    this.foodItem,
    this.id,
    this.name,
    this.notes,
    this.origin,
    this.photoPath,
    this.quantity,
    this.sourceItemId,
    this.stores = const [],
    this.suppliesItem,
    this.unit,
    this.updatedAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? actualPrice;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? actualQuantity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? category;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? checked;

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
  int? estimatedPrice;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoFoodItemSummary? foodItem;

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
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? origin;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? photoPath;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceItemId;

  List<RepoStoreOut> stores;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoSuppliesItemSummary? suppliesItem;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? unit;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoShoppingItemOut &&
    other.actualPrice == actualPrice &&
    other.actualQuantity == actualQuantity &&
    other.category == category &&
    other.checked == checked &&
    other.createdAt == createdAt &&
    other.estimatedPrice == estimatedPrice &&
    other.foodItem == foodItem &&
    other.id == id &&
    other.name == name &&
    other.notes == notes &&
    other.origin == origin &&
    other.photoPath == photoPath &&
    other.quantity == quantity &&
    other.sourceItemId == sourceItemId &&
    _deepEquality.equals(other.stores, stores) &&
    other.suppliesItem == suppliesItem &&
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
    (estimatedPrice == null ? 0 : estimatedPrice!.hashCode) +
    (foodItem == null ? 0 : foodItem!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (origin == null ? 0 : origin!.hashCode) +
    (photoPath == null ? 0 : photoPath!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (sourceItemId == null ? 0 : sourceItemId!.hashCode) +
    (stores.hashCode) +
    (suppliesItem == null ? 0 : suppliesItem!.hashCode) +
    (unit == null ? 0 : unit!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoShoppingItemOut[actualPrice=$actualPrice, actualQuantity=$actualQuantity, category=$category, checked=$checked, createdAt=$createdAt, estimatedPrice=$estimatedPrice, foodItem=$foodItem, id=$id, name=$name, notes=$notes, origin=$origin, photoPath=$photoPath, quantity=$quantity, sourceItemId=$sourceItemId, stores=$stores, suppliesItem=$suppliesItem, unit=$unit, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.actualPrice != null) {
      json[r'actualPrice'] = this.actualPrice;
    } else {
      json[r'actualPrice'] = null;
    }
    if (this.actualQuantity != null) {
      json[r'actualQuantity'] = this.actualQuantity;
    } else {
      json[r'actualQuantity'] = null;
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
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.estimatedPrice != null) {
      json[r'estimatedPrice'] = this.estimatedPrice;
    } else {
      json[r'estimatedPrice'] = null;
    }
    if (this.foodItem != null) {
      json[r'foodItem'] = this.foodItem;
    } else {
      json[r'foodItem'] = null;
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
      json[r'photoPath'] = this.photoPath;
    } else {
      json[r'photoPath'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.sourceItemId != null) {
      json[r'sourceItemId'] = this.sourceItemId;
    } else {
      json[r'sourceItemId'] = null;
    }
      json[r'stores'] = this.stores;
    if (this.suppliesItem != null) {
      json[r'suppliesItem'] = this.suppliesItem;
    } else {
      json[r'suppliesItem'] = null;
    }
    if (this.unit != null) {
      json[r'unit'] = this.unit;
    } else {
      json[r'unit'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoShoppingItemOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoShoppingItemOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoShoppingItemOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoShoppingItemOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoShoppingItemOut(
        actualPrice: mapValueOfType<int>(json, r'actualPrice'),
        actualQuantity: mapValueOfType<int>(json, r'actualQuantity'),
        category: mapValueOfType<String>(json, r'category'),
        checked: mapValueOfType<bool>(json, r'checked'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        estimatedPrice: mapValueOfType<int>(json, r'estimatedPrice'),
        foodItem: RepoFoodItemSummary.fromJson(json[r'foodItem']),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        origin: mapValueOfType<String>(json, r'origin'),
        photoPath: mapValueOfType<String>(json, r'photoPath'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        sourceItemId: mapValueOfType<String>(json, r'sourceItemId'),
        stores: RepoStoreOut.listFromJson(json[r'stores']),
        suppliesItem: RepoSuppliesItemSummary.fromJson(json[r'suppliesItem']),
        unit: mapValueOfType<String>(json, r'unit'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoShoppingItemOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoShoppingItemOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoShoppingItemOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoShoppingItemOut> mapFromJson(dynamic json) {
    final map = <String, RepoShoppingItemOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoShoppingItemOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoShoppingItemOut-objects as value to a dart map
  static Map<String, List<RepoShoppingItemOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoShoppingItemOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoShoppingItemOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

