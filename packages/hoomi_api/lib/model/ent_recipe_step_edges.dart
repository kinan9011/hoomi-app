//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntRecipeStepEdges {
  /// Returns a new [EntRecipeStepEdges] instance.
  EntRecipeStepEdges({
    this.group,
    this.recipe,
  });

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntRecipeStepEdges &&
    other.group == group &&
    other.recipe == recipe;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (group == null ? 0 : group!.hashCode) +
    (recipe == null ? 0 : recipe!.hashCode);

  @override
  String toString() => 'EntRecipeStepEdges[group=$group, recipe=$recipe]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    return json;
  }

  /// Returns a new [EntRecipeStepEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntRecipeStepEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntRecipeStepEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntRecipeStepEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntRecipeStepEdges(
        group: EntGroup.fromJson(json[r'group']),
        recipe: EntRecipe.fromJson(json[r'recipe']),
      );
    }
    return null;
  }

  static List<EntRecipeStepEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntRecipeStepEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntRecipeStepEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntRecipeStepEdges> mapFromJson(dynamic json) {
    final map = <String, EntRecipeStepEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntRecipeStepEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntRecipeStepEdges-objects as value to a dart map
  static Map<String, List<EntRecipeStepEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntRecipeStepEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntRecipeStepEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

