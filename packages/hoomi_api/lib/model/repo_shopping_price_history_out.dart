//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoShoppingPriceHistoryOut {
  /// Returns a new [RepoShoppingPriceHistoryOut] instance.
  RepoShoppingPriceHistoryOut({
    this.createdAt,
    this.foodItemId,
    this.id,
    this.name,
    this.price,
    this.purchasedAt,
    this.quantity,
    this.shoppingListId,
    this.storeId,
    this.storeName,
    this.suppliesItemId,
    this.unit,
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
  String? foodItemId;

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
  int? price;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchasedAt;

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
  String? shoppingListId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? storeId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? storeName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? suppliesItemId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? unit;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoShoppingPriceHistoryOut &&
    other.createdAt == createdAt &&
    other.foodItemId == foodItemId &&
    other.id == id &&
    other.name == name &&
    other.price == price &&
    other.purchasedAt == purchasedAt &&
    other.quantity == quantity &&
    other.shoppingListId == shoppingListId &&
    other.storeId == storeId &&
    other.storeName == storeName &&
    other.suppliesItemId == suppliesItemId &&
    other.unit == unit;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (foodItemId == null ? 0 : foodItemId!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (purchasedAt == null ? 0 : purchasedAt!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (shoppingListId == null ? 0 : shoppingListId!.hashCode) +
    (storeId == null ? 0 : storeId!.hashCode) +
    (storeName == null ? 0 : storeName!.hashCode) +
    (suppliesItemId == null ? 0 : suppliesItemId!.hashCode) +
    (unit == null ? 0 : unit!.hashCode);

  @override
  String toString() => 'RepoShoppingPriceHistoryOut[createdAt=$createdAt, foodItemId=$foodItemId, id=$id, name=$name, price=$price, purchasedAt=$purchasedAt, quantity=$quantity, shoppingListId=$shoppingListId, storeId=$storeId, storeName=$storeName, suppliesItemId=$suppliesItemId, unit=$unit]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.foodItemId != null) {
      json[r'foodItemId'] = this.foodItemId;
    } else {
      json[r'foodItemId'] = null;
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
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.purchasedAt != null) {
      json[r'purchasedAt'] = this.purchasedAt;
    } else {
      json[r'purchasedAt'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.shoppingListId != null) {
      json[r'shoppingListId'] = this.shoppingListId;
    } else {
      json[r'shoppingListId'] = null;
    }
    if (this.storeId != null) {
      json[r'storeId'] = this.storeId;
    } else {
      json[r'storeId'] = null;
    }
    if (this.storeName != null) {
      json[r'storeName'] = this.storeName;
    } else {
      json[r'storeName'] = null;
    }
    if (this.suppliesItemId != null) {
      json[r'suppliesItemId'] = this.suppliesItemId;
    } else {
      json[r'suppliesItemId'] = null;
    }
    if (this.unit != null) {
      json[r'unit'] = this.unit;
    } else {
      json[r'unit'] = null;
    }
    return json;
  }

  /// Returns a new [RepoShoppingPriceHistoryOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoShoppingPriceHistoryOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoShoppingPriceHistoryOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoShoppingPriceHistoryOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoShoppingPriceHistoryOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        foodItemId: mapValueOfType<String>(json, r'foodItemId'),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        price: mapValueOfType<int>(json, r'price'),
        purchasedAt: mapValueOfType<String>(json, r'purchasedAt'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        shoppingListId: mapValueOfType<String>(json, r'shoppingListId'),
        storeId: mapValueOfType<String>(json, r'storeId'),
        storeName: mapValueOfType<String>(json, r'storeName'),
        suppliesItemId: mapValueOfType<String>(json, r'suppliesItemId'),
        unit: mapValueOfType<String>(json, r'unit'),
      );
    }
    return null;
  }

  static List<RepoShoppingPriceHistoryOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoShoppingPriceHistoryOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoShoppingPriceHistoryOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoShoppingPriceHistoryOut> mapFromJson(dynamic json) {
    final map = <String, RepoShoppingPriceHistoryOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoShoppingPriceHistoryOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoShoppingPriceHistoryOut-objects as value to a dart map
  static Map<String, List<RepoShoppingPriceHistoryOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoShoppingPriceHistoryOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoShoppingPriceHistoryOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

