//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeTagOut {
  /// Returns a new [RepoRecipeTagOut] instance.
  RepoRecipeTagOut({
    this.createdAt,
    this.id,
    this.name,
    this.recipeCount,
  });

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
  String? id;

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
  int? recipeCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeTagOut &&
    other.createdAt == createdAt &&
    other.id == id &&
    other.name == name &&
    other.recipeCount == recipeCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (recipeCount == null ? 0 : recipeCount!.hashCode);

  @override
  String toString() => 'RepoRecipeTagOut[createdAt=$createdAt, id=$id, name=$name, recipeCount=$recipeCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.recipeCount != null) {
      json[r'recipeCount'] = this.recipeCount;
    } else {
      json[r'recipeCount'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipeTagOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeTagOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeTagOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeTagOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeTagOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        recipeCount: mapValueOfType<int>(json, r'recipeCount'),
      );
    }
    return null;
  }

  static List<RepoRecipeTagOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeTagOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeTagOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeTagOut> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeTagOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeTagOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeTagOut-objects as value to a dart map
  static Map<String, List<RepoRecipeTagOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeTagOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeTagOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

