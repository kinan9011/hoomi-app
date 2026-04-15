//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntFoodCategoryEdges {
  /// Returns a new [EntFoodCategoryEdges] instance.
  EntFoodCategoryEdges({
    this.foodItems = const [],
    this.group,
    this.recipes = const [],
    this.suppliesItems = const [],
  });

  /// FoodItems holds the value of the food_items edge.
  List<EntFoodItem> foodItems;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// Recipes holds the value of the recipes edge.
  List<EntRecipe> recipes;

  /// SuppliesItems holds the value of the supplies_items edge.
  List<EntSuppliesItem> suppliesItems;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntFoodCategoryEdges &&
    _deepEquality.equals(other.foodItems, foodItems) &&
    other.group == group &&
    _deepEquality.equals(other.recipes, recipes) &&
    _deepEquality.equals(other.suppliesItems, suppliesItems);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (foodItems.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (recipes.hashCode) +
    (suppliesItems.hashCode);

  @override
  String toString() => 'EntFoodCategoryEdges[foodItems=$foodItems, group=$group, recipes=$recipes, suppliesItems=$suppliesItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'food_items'] = this.foodItems;
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
      json[r'recipes'] = this.recipes;
      json[r'supplies_items'] = this.suppliesItems;
    return json;
  }

  /// Returns a new [EntFoodCategoryEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntFoodCategoryEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntFoodCategoryEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntFoodCategoryEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntFoodCategoryEdges(
        foodItems: EntFoodItem.listFromJson(json[r'food_items']),
        group: EntGroup.fromJson(json[r'group']),
        recipes: EntRecipe.listFromJson(json[r'recipes']),
        suppliesItems: EntSuppliesItem.listFromJson(json[r'supplies_items']),
      );
    }
    return null;
  }

  static List<EntFoodCategoryEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntFoodCategoryEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntFoodCategoryEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntFoodCategoryEdges> mapFromJson(dynamic json) {
    final map = <String, EntFoodCategoryEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntFoodCategoryEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntFoodCategoryEdges-objects as value to a dart map
  static Map<String, List<EntFoodCategoryEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntFoodCategoryEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntFoodCategoryEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

