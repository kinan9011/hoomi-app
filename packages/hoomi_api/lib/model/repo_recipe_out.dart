//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeOut {
  /// Returns a new [RepoRecipeOut] instance.
  RepoRecipeOut({
    this.category,
    this.cookTime,
    this.coverUrl,
    this.createdAt,
    this.description,
    this.id,
    this.imagePath,
    this.importedAt,
    this.ingredientCount,
    this.ingredients = const [],
    this.instructions,
    this.isFavorite,
    this.name,
    this.photos = const [],
    this.prepTime,
    this.readiness,
    this.relatedRecipes = const [],
    this.servings,
    this.sourceName,
    this.sourceType,
    this.sourceUrl,
    this.steps = const [],
    this.tags = const [],
    this.totalStepTime,
    this.updatedAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoFoodCategoryOut? category;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? cookTime;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? coverUrl;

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
  String? description;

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
  String? imagePath;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? importedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? ingredientCount;

  List<RepoRecipeIngredientOut> ingredients;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? instructions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isFavorite;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  List<RepoRecipePhotoOut> photos;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? prepTime;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoRecipeReadiness? readiness;

  List<RepoRecipeOutSummary> relatedRecipes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? servings;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceUrl;

  List<RepoRecipeStepOut> steps;

  List<RepoRecipeTagOut> tags;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalStepTime;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeOut &&
    other.category == category &&
    other.cookTime == cookTime &&
    other.coverUrl == coverUrl &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.id == id &&
    other.imagePath == imagePath &&
    other.importedAt == importedAt &&
    other.ingredientCount == ingredientCount &&
    _deepEquality.equals(other.ingredients, ingredients) &&
    other.instructions == instructions &&
    other.isFavorite == isFavorite &&
    other.name == name &&
    _deepEquality.equals(other.photos, photos) &&
    other.prepTime == prepTime &&
    other.readiness == readiness &&
    _deepEquality.equals(other.relatedRecipes, relatedRecipes) &&
    other.servings == servings &&
    other.sourceName == sourceName &&
    other.sourceType == sourceType &&
    other.sourceUrl == sourceUrl &&
    _deepEquality.equals(other.steps, steps) &&
    _deepEquality.equals(other.tags, tags) &&
    other.totalStepTime == totalStepTime &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (category == null ? 0 : category!.hashCode) +
    (cookTime == null ? 0 : cookTime!.hashCode) +
    (coverUrl == null ? 0 : coverUrl!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (imagePath == null ? 0 : imagePath!.hashCode) +
    (importedAt == null ? 0 : importedAt!.hashCode) +
    (ingredientCount == null ? 0 : ingredientCount!.hashCode) +
    (ingredients.hashCode) +
    (instructions == null ? 0 : instructions!.hashCode) +
    (isFavorite == null ? 0 : isFavorite!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (photos.hashCode) +
    (prepTime == null ? 0 : prepTime!.hashCode) +
    (readiness == null ? 0 : readiness!.hashCode) +
    (relatedRecipes.hashCode) +
    (servings == null ? 0 : servings!.hashCode) +
    (sourceName == null ? 0 : sourceName!.hashCode) +
    (sourceType == null ? 0 : sourceType!.hashCode) +
    (sourceUrl == null ? 0 : sourceUrl!.hashCode) +
    (steps.hashCode) +
    (tags.hashCode) +
    (totalStepTime == null ? 0 : totalStepTime!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoRecipeOut[category=$category, cookTime=$cookTime, coverUrl=$coverUrl, createdAt=$createdAt, description=$description, id=$id, imagePath=$imagePath, importedAt=$importedAt, ingredientCount=$ingredientCount, ingredients=$ingredients, instructions=$instructions, isFavorite=$isFavorite, name=$name, photos=$photos, prepTime=$prepTime, readiness=$readiness, relatedRecipes=$relatedRecipes, servings=$servings, sourceName=$sourceName, sourceType=$sourceType, sourceUrl=$sourceUrl, steps=$steps, tags=$tags, totalStepTime=$totalStepTime, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.cookTime != null) {
      json[r'cookTime'] = this.cookTime;
    } else {
      json[r'cookTime'] = null;
    }
    if (this.coverUrl != null) {
      json[r'coverUrl'] = this.coverUrl;
    } else {
      json[r'coverUrl'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.imagePath != null) {
      json[r'imagePath'] = this.imagePath;
    } else {
      json[r'imagePath'] = null;
    }
    if (this.importedAt != null) {
      json[r'importedAt'] = this.importedAt;
    } else {
      json[r'importedAt'] = null;
    }
    if (this.ingredientCount != null) {
      json[r'ingredientCount'] = this.ingredientCount;
    } else {
      json[r'ingredientCount'] = null;
    }
      json[r'ingredients'] = this.ingredients;
    if (this.instructions != null) {
      json[r'instructions'] = this.instructions;
    } else {
      json[r'instructions'] = null;
    }
    if (this.isFavorite != null) {
      json[r'isFavorite'] = this.isFavorite;
    } else {
      json[r'isFavorite'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
      json[r'photos'] = this.photos;
    if (this.prepTime != null) {
      json[r'prepTime'] = this.prepTime;
    } else {
      json[r'prepTime'] = null;
    }
    if (this.readiness != null) {
      json[r'readiness'] = this.readiness;
    } else {
      json[r'readiness'] = null;
    }
      json[r'relatedRecipes'] = this.relatedRecipes;
    if (this.servings != null) {
      json[r'servings'] = this.servings;
    } else {
      json[r'servings'] = null;
    }
    if (this.sourceName != null) {
      json[r'sourceName'] = this.sourceName;
    } else {
      json[r'sourceName'] = null;
    }
    if (this.sourceType != null) {
      json[r'sourceType'] = this.sourceType;
    } else {
      json[r'sourceType'] = null;
    }
    if (this.sourceUrl != null) {
      json[r'sourceUrl'] = this.sourceUrl;
    } else {
      json[r'sourceUrl'] = null;
    }
      json[r'steps'] = this.steps;
      json[r'tags'] = this.tags;
    if (this.totalStepTime != null) {
      json[r'totalStepTime'] = this.totalStepTime;
    } else {
      json[r'totalStepTime'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipeOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeOut(
        category: RepoFoodCategoryOut.fromJson(json[r'category']),
        cookTime: mapValueOfType<int>(json, r'cookTime'),
        coverUrl: mapValueOfType<String>(json, r'coverUrl'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id'),
        imagePath: mapValueOfType<String>(json, r'imagePath'),
        importedAt: mapValueOfType<String>(json, r'importedAt'),
        ingredientCount: mapValueOfType<int>(json, r'ingredientCount'),
        ingredients: RepoRecipeIngredientOut.listFromJson(json[r'ingredients']),
        instructions: mapValueOfType<String>(json, r'instructions'),
        isFavorite: mapValueOfType<bool>(json, r'isFavorite'),
        name: mapValueOfType<String>(json, r'name'),
        photos: RepoRecipePhotoOut.listFromJson(json[r'photos']),
        prepTime: mapValueOfType<int>(json, r'prepTime'),
        readiness: RepoRecipeReadiness.fromJson(json[r'readiness']),
        relatedRecipes: RepoRecipeOutSummary.listFromJson(json[r'relatedRecipes']),
        servings: mapValueOfType<int>(json, r'servings'),
        sourceName: mapValueOfType<String>(json, r'sourceName'),
        sourceType: mapValueOfType<String>(json, r'sourceType'),
        sourceUrl: mapValueOfType<String>(json, r'sourceUrl'),
        steps: RepoRecipeStepOut.listFromJson(json[r'steps']),
        tags: RepoRecipeTagOut.listFromJson(json[r'tags']),
        totalStepTime: mapValueOfType<int>(json, r'totalStepTime'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoRecipeOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeOut> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeOut-objects as value to a dart map
  static Map<String, List<RepoRecipeOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

