//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntFoodItemEdges {
  /// Returns a new [EntFoodItemEdges] instance.
  EntFoodItemEdges({
    this.auditLogs = const [],
    this.category,
    this.group,
    this.location,
    this.priceHistory = const [],
    this.recipeIngredients = const [],
    this.shoppingItems = const [],
    this.shoppingPriceHistory = const [],
  });

  /// AuditLogs holds the value of the audit_logs edge.
  List<EntFoodAuditLog> auditLogs;

  /// Category holds the value of the category edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntFoodCategory? category;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// Location holds the value of the location edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLocation? location;

  /// PriceHistory holds the value of the price_history edge.
  List<EntFoodPriceHistory> priceHistory;

  /// RecipeIngredients holds the value of the recipe_ingredients edge.
  List<EntRecipeIngredient> recipeIngredients;

  /// ShoppingItems holds the value of the shopping_items edge.
  List<EntShoppingItem> shoppingItems;

  /// ShoppingPriceHistory holds the value of the shopping_price_history edge.
  List<EntShoppingPriceHistory> shoppingPriceHistory;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntFoodItemEdges &&
    _deepEquality.equals(other.auditLogs, auditLogs) &&
    other.category == category &&
    other.group == group &&
    other.location == location &&
    _deepEquality.equals(other.priceHistory, priceHistory) &&
    _deepEquality.equals(other.recipeIngredients, recipeIngredients) &&
    _deepEquality.equals(other.shoppingItems, shoppingItems) &&
    _deepEquality.equals(other.shoppingPriceHistory, shoppingPriceHistory);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (auditLogs.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (priceHistory.hashCode) +
    (recipeIngredients.hashCode) +
    (shoppingItems.hashCode) +
    (shoppingPriceHistory.hashCode);

  @override
  String toString() => 'EntFoodItemEdges[auditLogs=$auditLogs, category=$category, group=$group, location=$location, priceHistory=$priceHistory, recipeIngredients=$recipeIngredients, shoppingItems=$shoppingItems, shoppingPriceHistory=$shoppingPriceHistory]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'audit_logs'] = this.auditLogs;
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
      json[r'price_history'] = this.priceHistory;
      json[r'recipe_ingredients'] = this.recipeIngredients;
      json[r'shopping_items'] = this.shoppingItems;
      json[r'shopping_price_history'] = this.shoppingPriceHistory;
    return json;
  }

  /// Returns a new [EntFoodItemEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntFoodItemEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntFoodItemEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntFoodItemEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntFoodItemEdges(
        auditLogs: EntFoodAuditLog.listFromJson(json[r'audit_logs']),
        category: EntFoodCategory.fromJson(json[r'category']),
        group: EntGroup.fromJson(json[r'group']),
        location: EntLocation.fromJson(json[r'location']),
        priceHistory: EntFoodPriceHistory.listFromJson(json[r'price_history']),
        recipeIngredients: EntRecipeIngredient.listFromJson(json[r'recipe_ingredients']),
        shoppingItems: EntShoppingItem.listFromJson(json[r'shopping_items']),
        shoppingPriceHistory: EntShoppingPriceHistory.listFromJson(json[r'shopping_price_history']),
      );
    }
    return null;
  }

  static List<EntFoodItemEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntFoodItemEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntFoodItemEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntFoodItemEdges> mapFromJson(dynamic json) {
    final map = <String, EntFoodItemEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntFoodItemEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntFoodItemEdges-objects as value to a dart map
  static Map<String, List<EntFoodItemEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntFoodItemEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntFoodItemEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

