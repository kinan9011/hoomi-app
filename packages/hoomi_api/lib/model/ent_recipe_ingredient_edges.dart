//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntRecipeIngredientEdges {
  /// Returns a new [EntRecipeIngredientEdges] instance.
  EntRecipeIngredientEdges({
    this.foodItem,
    this.group,
    this.recipe,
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

  /// Recipe holds the value of the recipe edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntRecipe? recipe;

  /// SuppliesItem holds the value of the supplies_item edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntSuppliesItem? suppliesItem;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntRecipeIngredientEdges &&
    other.foodItem == foodItem &&
    other.group == group &&
    other.recipe == recipe &&
    other.suppliesItem == suppliesItem;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (foodItem == null ? 0 : foodItem!.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (recipe == null ? 0 : recipe!.hashCode) +
    (suppliesItem == null ? 0 : suppliesItem!.hashCode);

  @override
  String toString() => 'EntRecipeIngredientEdges[foodItem=$foodItem, group=$group, recipe=$recipe, suppliesItem=$suppliesItem]';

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
    if (this.recipe != null) {
      json[r'recipe'] = this.recipe;
    } else {
      json[r'recipe'] = null;
    }
    if (this.suppliesItem != null) {
      json[r'supplies_item'] = this.suppliesItem;
    } else {
      json[r'supplies_item'] = null;
    }
    return json;
  }

  /// Returns a new [EntRecipeIngredientEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntRecipeIngredientEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntRecipeIngredientEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntRecipeIngredientEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntRecipeIngredientEdges(
        foodItem: EntFoodItem.fromJson(json[r'food_item']),
        group: EntGroup.fromJson(json[r'group']),
        recipe: EntRecipe.fromJson(json[r'recipe']),
        suppliesItem: EntSuppliesItem.fromJson(json[r'supplies_item']),
      );
    }
    return null;
  }

  static List<EntRecipeIngredientEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntRecipeIngredientEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntRecipeIngredientEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntRecipeIngredientEdges> mapFromJson(dynamic json) {
    final map = <String, EntRecipeIngredientEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntRecipeIngredientEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntRecipeIngredientEdges-objects as value to a dart map
  static Map<String, List<EntRecipeIngredientEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntRecipeIngredientEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntRecipeIngredientEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

