//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoShoppingListCreate {
  /// Returns a new [RepoShoppingListCreate] instance.
  RepoShoppingListCreate({
    this.budget,
    this.defaultCategory,
    this.description,
    this.isTemplate,
    this.name,
    this.sourceTemplateId,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? budget;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultCategory;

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
  bool? isTemplate;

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
  String? sourceTemplateId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoShoppingListCreate &&
    other.budget == budget &&
    other.defaultCategory == defaultCategory &&
    other.description == description &&
    other.isTemplate == isTemplate &&
    other.name == name &&
    other.sourceTemplateId == sourceTemplateId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (budget == null ? 0 : budget!.hashCode) +
    (defaultCategory == null ? 0 : defaultCategory!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (isTemplate == null ? 0 : isTemplate!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (sourceTemplateId == null ? 0 : sourceTemplateId!.hashCode);

  @override
  String toString() => 'RepoShoppingListCreate[budget=$budget, defaultCategory=$defaultCategory, description=$description, isTemplate=$isTemplate, name=$name, sourceTemplateId=$sourceTemplateId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.budget != null) {
      json[r'budget'] = this.budget;
    } else {
      json[r'budget'] = null;
    }
    if (this.defaultCategory != null) {
      json[r'defaultCategory'] = this.defaultCategory;
    } else {
      json[r'defaultCategory'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.isTemplate != null) {
      json[r'isTemplate'] = this.isTemplate;
    } else {
      json[r'isTemplate'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.sourceTemplateId != null) {
      json[r'sourceTemplateId'] = this.sourceTemplateId;
    } else {
      json[r'sourceTemplateId'] = null;
    }
    return json;
  }

  /// Returns a new [RepoShoppingListCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoShoppingListCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoShoppingListCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoShoppingListCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoShoppingListCreate(
        budget: mapValueOfType<int>(json, r'budget'),
        defaultCategory: mapValueOfType<String>(json, r'defaultCategory'),
        description: mapValueOfType<String>(json, r'description'),
        isTemplate: mapValueOfType<bool>(json, r'isTemplate'),
        name: mapValueOfType<String>(json, r'name'),
        sourceTemplateId: mapValueOfType<String>(json, r'sourceTemplateId'),
      );
    }
    return null;
  }

  static List<RepoShoppingListCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoShoppingListCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoShoppingListCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoShoppingListCreate> mapFromJson(dynamic json) {
    final map = <String, RepoShoppingListCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoShoppingListCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoShoppingListCreate-objects as value to a dart map
  static Map<String, List<RepoShoppingListCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoShoppingListCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoShoppingListCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

