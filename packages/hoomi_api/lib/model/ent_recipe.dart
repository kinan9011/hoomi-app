//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntRecipe {
  /// Returns a new [EntRecipe] instance.
  EntRecipe({
    this.cookTime,
    this.createdAt,
    this.description,
    this.edges,
    this.id,
    this.imagePath,
    this.importedAt,
    this.instructions,
    this.isFavorite,
    this.name,
    this.prepTime,
    this.servings,
    this.sourceName,
    this.sourceType,
    this.sourceUrl,
    this.updatedAt,
  });

  /// CookTime holds the value of the \"cook_time\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? cookTime;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the RecipeQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntRecipeEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ImagePath holds the value of the \"image_path\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? imagePath;

  /// ImportedAt holds the value of the \"imported_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? importedAt;

  /// Instructions holds the value of the \"instructions\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? instructions;

  /// IsFavorite holds the value of the \"is_favorite\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isFavorite;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// PrepTime holds the value of the \"prep_time\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? prepTime;

  /// Servings holds the value of the \"servings\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? servings;

  /// SourceName holds the value of the \"source_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceName;

  /// SourceType holds the value of the \"source_type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceType;

  /// SourceURL holds the value of the \"source_url\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceUrl;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntRecipe &&
    other.cookTime == cookTime &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.imagePath == imagePath &&
    other.importedAt == importedAt &&
    other.instructions == instructions &&
    other.isFavorite == isFavorite &&
    other.name == name &&
    other.prepTime == prepTime &&
    other.servings == servings &&
    other.sourceName == sourceName &&
    other.sourceType == sourceType &&
    other.sourceUrl == sourceUrl &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (cookTime == null ? 0 : cookTime!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (imagePath == null ? 0 : imagePath!.hashCode) +
    (importedAt == null ? 0 : importedAt!.hashCode) +
    (instructions == null ? 0 : instructions!.hashCode) +
    (isFavorite == null ? 0 : isFavorite!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (prepTime == null ? 0 : prepTime!.hashCode) +
    (servings == null ? 0 : servings!.hashCode) +
    (sourceName == null ? 0 : sourceName!.hashCode) +
    (sourceType == null ? 0 : sourceType!.hashCode) +
    (sourceUrl == null ? 0 : sourceUrl!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntRecipe[cookTime=$cookTime, createdAt=$createdAt, description=$description, edges=$edges, id=$id, imagePath=$imagePath, importedAt=$importedAt, instructions=$instructions, isFavorite=$isFavorite, name=$name, prepTime=$prepTime, servings=$servings, sourceName=$sourceName, sourceType=$sourceType, sourceUrl=$sourceUrl, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.cookTime != null) {
      json[r'cook_time'] = this.cookTime;
    } else {
      json[r'cook_time'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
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
    if (this.imagePath != null) {
      json[r'image_path'] = this.imagePath;
    } else {
      json[r'image_path'] = null;
    }
    if (this.importedAt != null) {
      json[r'imported_at'] = this.importedAt;
    } else {
      json[r'imported_at'] = null;
    }
    if (this.instructions != null) {
      json[r'instructions'] = this.instructions;
    } else {
      json[r'instructions'] = null;
    }
    if (this.isFavorite != null) {
      json[r'is_favorite'] = this.isFavorite;
    } else {
      json[r'is_favorite'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.prepTime != null) {
      json[r'prep_time'] = this.prepTime;
    } else {
      json[r'prep_time'] = null;
    }
    if (this.servings != null) {
      json[r'servings'] = this.servings;
    } else {
      json[r'servings'] = null;
    }
    if (this.sourceName != null) {
      json[r'source_name'] = this.sourceName;
    } else {
      json[r'source_name'] = null;
    }
    if (this.sourceType != null) {
      json[r'source_type'] = this.sourceType;
    } else {
      json[r'source_type'] = null;
    }
    if (this.sourceUrl != null) {
      json[r'source_url'] = this.sourceUrl;
    } else {
      json[r'source_url'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntRecipe] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntRecipe? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntRecipe[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntRecipe[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntRecipe(
        cookTime: mapValueOfType<int>(json, r'cook_time'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntRecipeEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        imagePath: mapValueOfType<String>(json, r'image_path'),
        importedAt: mapValueOfType<String>(json, r'imported_at'),
        instructions: mapValueOfType<String>(json, r'instructions'),
        isFavorite: mapValueOfType<bool>(json, r'is_favorite'),
        name: mapValueOfType<String>(json, r'name'),
        prepTime: mapValueOfType<int>(json, r'prep_time'),
        servings: mapValueOfType<int>(json, r'servings'),
        sourceName: mapValueOfType<String>(json, r'source_name'),
        sourceType: mapValueOfType<String>(json, r'source_type'),
        sourceUrl: mapValueOfType<String>(json, r'source_url'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntRecipe> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntRecipe>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntRecipe.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntRecipe> mapFromJson(dynamic json) {
    final map = <String, EntRecipe>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntRecipe.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntRecipe-objects as value to a dart map
  static Map<String, List<EntRecipe>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntRecipe>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntRecipe.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

