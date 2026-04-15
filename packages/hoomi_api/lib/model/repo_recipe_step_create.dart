//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeStepCreate {
  /// Returns a new [RepoRecipeStepCreate] instance.
  RepoRecipeStepCreate({
    this.body,
    this.durationMinutes,
    this.recipeId,
    this.subSteps = const [],
    this.title,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? body;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? durationMinutes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? recipeId;

  List<RepoSubStepData> subSteps;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeStepCreate &&
    other.body == body &&
    other.durationMinutes == durationMinutes &&
    other.recipeId == recipeId &&
    _deepEquality.equals(other.subSteps, subSteps) &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (body == null ? 0 : body!.hashCode) +
    (durationMinutes == null ? 0 : durationMinutes!.hashCode) +
    (recipeId == null ? 0 : recipeId!.hashCode) +
    (subSteps.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'RepoRecipeStepCreate[body=$body, durationMinutes=$durationMinutes, recipeId=$recipeId, subSteps=$subSteps, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.body != null) {
      json[r'body'] = this.body;
    } else {
      json[r'body'] = null;
    }
    if (this.durationMinutes != null) {
      json[r'durationMinutes'] = this.durationMinutes;
    } else {
      json[r'durationMinutes'] = null;
    }
    if (this.recipeId != null) {
      json[r'recipeId'] = this.recipeId;
    } else {
      json[r'recipeId'] = null;
    }
      json[r'subSteps'] = this.subSteps;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipeStepCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeStepCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeStepCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeStepCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeStepCreate(
        body: mapValueOfType<String>(json, r'body'),
        durationMinutes: mapValueOfType<int>(json, r'durationMinutes'),
        recipeId: mapValueOfType<String>(json, r'recipeId'),
        subSteps: RepoSubStepData.listFromJson(json[r'subSteps']),
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<RepoRecipeStepCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeStepCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeStepCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeStepCreate> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeStepCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeStepCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeStepCreate-objects as value to a dart map
  static Map<String, List<RepoRecipeStepCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeStepCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeStepCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

