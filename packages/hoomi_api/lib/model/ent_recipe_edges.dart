//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntRecipeEdges {
  /// Returns a new [EntRecipeEdges] instance.
  EntRecipeEdges({
    this.category,
    this.group,
    this.ingredients = const [],
    this.photos = const [],
    this.relatedRecipes = const [],
    this.steps = const [],
    this.tags = const [],
  });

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

  /// Ingredients holds the value of the ingredients edge.
  List<EntRecipeIngredient> ingredients;

  /// Photos holds the value of the photos edge.
  List<EntRecipePhoto> photos;

  /// RelatedRecipes holds the value of the related_recipes edge.
  List<EntRecipe> relatedRecipes;

  /// Steps holds the value of the steps edge.
  List<EntRecipeStep> steps;

  /// Tags holds the value of the tags edge.
  List<EntPantryTag> tags;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntRecipeEdges &&
    other.category == category &&
    other.group == group &&
    _deepEquality.equals(other.ingredients, ingredients) &&
    _deepEquality.equals(other.photos, photos) &&
    _deepEquality.equals(other.relatedRecipes, relatedRecipes) &&
    _deepEquality.equals(other.steps, steps) &&
    _deepEquality.equals(other.tags, tags);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (category == null ? 0 : category!.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (ingredients.hashCode) +
    (photos.hashCode) +
    (relatedRecipes.hashCode) +
    (steps.hashCode) +
    (tags.hashCode);

  @override
  String toString() => 'EntRecipeEdges[category=$category, group=$group, ingredients=$ingredients, photos=$photos, relatedRecipes=$relatedRecipes, steps=$steps, tags=$tags]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
      json[r'ingredients'] = this.ingredients;
      json[r'photos'] = this.photos;
      json[r'related_recipes'] = this.relatedRecipes;
      json[r'steps'] = this.steps;
      json[r'tags'] = this.tags;
    return json;
  }

  /// Returns a new [EntRecipeEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntRecipeEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntRecipeEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntRecipeEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntRecipeEdges(
        category: EntFoodCategory.fromJson(json[r'category']),
        group: EntGroup.fromJson(json[r'group']),
        ingredients: EntRecipeIngredient.listFromJson(json[r'ingredients']),
        photos: EntRecipePhoto.listFromJson(json[r'photos']),
        relatedRecipes: EntRecipe.listFromJson(json[r'related_recipes']),
        steps: EntRecipeStep.listFromJson(json[r'steps']),
        tags: EntPantryTag.listFromJson(json[r'tags']),
      );
    }
    return null;
  }

  static List<EntRecipeEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntRecipeEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntRecipeEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntRecipeEdges> mapFromJson(dynamic json) {
    final map = <String, EntRecipeEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntRecipeEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntRecipeEdges-objects as value to a dart map
  static Map<String, List<EntRecipeEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntRecipeEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntRecipeEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

