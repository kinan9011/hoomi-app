//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeCreate {
  /// Returns a new [RepoRecipeCreate] instance.
  RepoRecipeCreate({
    this.categoryId,
    this.cookTime,
    this.description,
    this.importedAt,
    this.instructions,
    this.name,
    this.prepTime,
    this.servings,
    this.sourceName,
    this.sourceType,
    this.sourceUrl,
    this.tags = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? categoryId;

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
  String? description;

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
  String? instructions;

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
  int? prepTime;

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

  /// Source metadata (used by import feature)
  List<String> tags;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeCreate &&
    other.categoryId == categoryId &&
    other.cookTime == cookTime &&
    other.description == description &&
    other.importedAt == importedAt &&
    other.instructions == instructions &&
    other.name == name &&
    other.prepTime == prepTime &&
    other.servings == servings &&
    other.sourceName == sourceName &&
    other.sourceType == sourceType &&
    other.sourceUrl == sourceUrl &&
    _deepEquality.equals(other.tags, tags);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (categoryId == null ? 0 : categoryId!.hashCode) +
    (cookTime == null ? 0 : cookTime!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (importedAt == null ? 0 : importedAt!.hashCode) +
    (instructions == null ? 0 : instructions!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (prepTime == null ? 0 : prepTime!.hashCode) +
    (servings == null ? 0 : servings!.hashCode) +
    (sourceName == null ? 0 : sourceName!.hashCode) +
    (sourceType == null ? 0 : sourceType!.hashCode) +
    (sourceUrl == null ? 0 : sourceUrl!.hashCode) +
    (tags.hashCode);

  @override
  String toString() => 'RepoRecipeCreate[categoryId=$categoryId, cookTime=$cookTime, description=$description, importedAt=$importedAt, instructions=$instructions, name=$name, prepTime=$prepTime, servings=$servings, sourceName=$sourceName, sourceType=$sourceType, sourceUrl=$sourceUrl, tags=$tags]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.categoryId != null) {
      json[r'categoryId'] = this.categoryId;
    } else {
      json[r'categoryId'] = null;
    }
    if (this.cookTime != null) {
      json[r'cookTime'] = this.cookTime;
    } else {
      json[r'cookTime'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.importedAt != null) {
      json[r'importedAt'] = this.importedAt;
    } else {
      json[r'importedAt'] = null;
    }
    if (this.instructions != null) {
      json[r'instructions'] = this.instructions;
    } else {
      json[r'instructions'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.prepTime != null) {
      json[r'prepTime'] = this.prepTime;
    } else {
      json[r'prepTime'] = null;
    }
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
      json[r'tags'] = this.tags;
    return json;
  }

  /// Returns a new [RepoRecipeCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeCreate(
        categoryId: mapValueOfType<String>(json, r'categoryId'),
        cookTime: mapValueOfType<int>(json, r'cookTime'),
        description: mapValueOfType<String>(json, r'description'),
        importedAt: mapValueOfType<String>(json, r'importedAt'),
        instructions: mapValueOfType<String>(json, r'instructions'),
        name: mapValueOfType<String>(json, r'name'),
        prepTime: mapValueOfType<int>(json, r'prepTime'),
        servings: mapValueOfType<int>(json, r'servings'),
        sourceName: mapValueOfType<String>(json, r'sourceName'),
        sourceType: mapValueOfType<String>(json, r'sourceType'),
        sourceUrl: mapValueOfType<String>(json, r'sourceUrl'),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<RepoRecipeCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeCreate> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeCreate-objects as value to a dart map
  static Map<String, List<RepoRecipeCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

