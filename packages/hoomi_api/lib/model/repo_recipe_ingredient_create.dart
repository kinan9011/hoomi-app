//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeIngredientCreate {
  /// Returns a new [RepoRecipeIngredientCreate] instance.
  RepoRecipeIngredientCreate({
    this.foodItemId,
    this.name,
    this.optional,
    this.quantity,
    this.recipeId,
    this.suppliesItemId,
    this.unit,
  });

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
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? optional;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? quantity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? recipeId;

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
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeIngredientCreate &&
    other.foodItemId == foodItemId &&
    other.name == name &&
    other.optional == optional &&
    other.quantity == quantity &&
    other.recipeId == recipeId &&
    other.suppliesItemId == suppliesItemId &&
    other.unit == unit;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (foodItemId == null ? 0 : foodItemId!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (optional == null ? 0 : optional!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (recipeId == null ? 0 : recipeId!.hashCode) +
    (suppliesItemId == null ? 0 : suppliesItemId!.hashCode) +
    (unit == null ? 0 : unit!.hashCode);

  @override
  String toString() => 'RepoRecipeIngredientCreate[foodItemId=$foodItemId, name=$name, optional=$optional, quantity=$quantity, recipeId=$recipeId, suppliesItemId=$suppliesItemId, unit=$unit]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.foodItemId != null) {
      json[r'foodItemId'] = this.foodItemId;
    } else {
      json[r'foodItemId'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.optional != null) {
      json[r'optional'] = this.optional;
    } else {
      json[r'optional'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.recipeId != null) {
      json[r'recipeId'] = this.recipeId;
    } else {
      json[r'recipeId'] = null;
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

  /// Returns a new [RepoRecipeIngredientCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeIngredientCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeIngredientCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeIngredientCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeIngredientCreate(
        foodItemId: mapValueOfType<String>(json, r'foodItemId'),
        name: mapValueOfType<String>(json, r'name'),
        optional: mapValueOfType<bool>(json, r'optional'),
        quantity: num.parse('${json[r'quantity']}'),
        recipeId: mapValueOfType<String>(json, r'recipeId'),
        suppliesItemId: mapValueOfType<String>(json, r'suppliesItemId'),
        unit: mapValueOfType<String>(json, r'unit'),
      );
    }
    return null;
  }

  static List<RepoRecipeIngredientCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeIngredientCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeIngredientCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeIngredientCreate> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeIngredientCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeIngredientCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeIngredientCreate-objects as value to a dart map
  static Map<String, List<RepoRecipeIngredientCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeIngredientCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeIngredientCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

