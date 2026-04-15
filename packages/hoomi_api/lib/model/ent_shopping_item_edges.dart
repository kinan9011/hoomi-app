//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntShoppingItemEdges {
  /// Returns a new [EntShoppingItemEdges] instance.
  EntShoppingItemEdges({
    this.foodItem,
    this.group,
    this.shoppingList,
    this.stores = const [],
    this.suppliesItem,
  });

  /// FoodItem holds the value of the food_item edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntFoodItem? foodItem;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// ShoppingList holds the value of the shopping_list edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntShoppingList? shoppingList;

  /// Stores holds the value of the stores edge.
  List<EntStore> stores;

  /// SuppliesItem holds the value of the supplies_item edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntSuppliesItem? suppliesItem;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntShoppingItemEdges &&
    other.foodItem == foodItem &&
    other.group == group &&
    other.shoppingList == shoppingList &&
    _deepEquality.equals(other.stores, stores) &&
    other.suppliesItem == suppliesItem;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (foodItem == null ? 0 : foodItem!.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (shoppingList == null ? 0 : shoppingList!.hashCode) +
    (stores.hashCode) +
    (suppliesItem == null ? 0 : suppliesItem!.hashCode);

  @override
  String toString() => 'EntShoppingItemEdges[foodItem=$foodItem, group=$group, shoppingList=$shoppingList, stores=$stores, suppliesItem=$suppliesItem]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.foodItem != null) {
      json[r'food_item'] = this.foodItem;
    } else {
      json[r'food_item'] = null;
    }
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    if (this.shoppingList != null) {
      json[r'shopping_list'] = this.shoppingList;
    } else {
      json[r'shopping_list'] = null;
    }
      json[r'stores'] = this.stores;
    if (this.suppliesItem != null) {
      json[r'supplies_item'] = this.suppliesItem;
    } else {
      json[r'supplies_item'] = null;
    }
    return json;
  }

  /// Returns a new [EntShoppingItemEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntShoppingItemEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntShoppingItemEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntShoppingItemEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntShoppingItemEdges(
        foodItem: EntFoodItem.fromJson(json[r'food_item']),
        group: EntGroup.fromJson(json[r'group']),
        shoppingList: EntShoppingList.fromJson(json[r'shopping_list']),
        stores: EntStore.listFromJson(json[r'stores']),
        suppliesItem: EntSuppliesItem.fromJson(json[r'supplies_item']),
      );
    }
    return null;
  }

  static List<EntShoppingItemEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntShoppingItemEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntShoppingItemEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntShoppingItemEdges> mapFromJson(dynamic json) {
    final map = <String, EntShoppingItemEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntShoppingItemEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntShoppingItemEdges-objects as value to a dart map
  static Map<String, List<EntShoppingItemEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntShoppingItemEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntShoppingItemEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

