//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntShoppingList {
  /// Returns a new [EntShoppingList] instance.
  EntShoppingList({
    this.budget,
    this.completedAt,
    this.createdAt,
    this.defaultCategory,
    this.description,
    this.edges,
    this.id,
    this.isTemplate,
    this.name,
    this.sourceTemplateId,
    this.status,
    this.updatedAt,
  });

  /// Budget holds the value of the \"budget\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? budget;

  /// CompletedAt holds the value of the \"completed_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? completedAt;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// DefaultCategory holds the value of the \"default_category\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ShoppinglistDefaultCategory? defaultCategory;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ShoppingListQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntShoppingListEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// IsTemplate holds the value of the \"is_template\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isTemplate;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// SourceTemplateID holds the value of the \"source_template_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceTemplateId;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ShoppinglistStatus? status;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntShoppingList &&
    other.budget == budget &&
    other.completedAt == completedAt &&
    other.createdAt == createdAt &&
    other.defaultCategory == defaultCategory &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.isTemplate == isTemplate &&
    other.name == name &&
    other.sourceTemplateId == sourceTemplateId &&
    other.status == status &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (budget == null ? 0 : budget!.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (defaultCategory == null ? 0 : defaultCategory!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isTemplate == null ? 0 : isTemplate!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (sourceTemplateId == null ? 0 : sourceTemplateId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntShoppingList[budget=$budget, completedAt=$completedAt, createdAt=$createdAt, defaultCategory=$defaultCategory, description=$description, edges=$edges, id=$id, isTemplate=$isTemplate, name=$name, sourceTemplateId=$sourceTemplateId, status=$status, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.budget != null) {
      json[r'budget'] = this.budget;
    } else {
      json[r'budget'] = null;
    }
    if (this.completedAt != null) {
      json[r'completed_at'] = this.completedAt;
    } else {
      json[r'completed_at'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.defaultCategory != null) {
      json[r'default_category'] = this.defaultCategory;
    } else {
      json[r'default_category'] = null;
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
    if (this.isTemplate != null) {
      json[r'is_template'] = this.isTemplate;
    } else {
      json[r'is_template'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.sourceTemplateId != null) {
      json[r'source_template_id'] = this.sourceTemplateId;
    } else {
      json[r'source_template_id'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntShoppingList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntShoppingList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntShoppingList[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntShoppingList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntShoppingList(
        budget: mapValueOfType<int>(json, r'budget'),
        completedAt: mapValueOfType<String>(json, r'completed_at'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        defaultCategory: ShoppinglistDefaultCategory.fromJson(json[r'default_category']),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntShoppingListEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        isTemplate: mapValueOfType<bool>(json, r'is_template'),
        name: mapValueOfType<String>(json, r'name'),
        sourceTemplateId: mapValueOfType<String>(json, r'source_template_id'),
        status: ShoppinglistStatus.fromJson(json[r'status']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntShoppingList> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntShoppingList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntShoppingList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntShoppingList> mapFromJson(dynamic json) {
    final map = <String, EntShoppingList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntShoppingList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntShoppingList-objects as value to a dart map
  static Map<String, List<EntShoppingList>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntShoppingList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntShoppingList.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

