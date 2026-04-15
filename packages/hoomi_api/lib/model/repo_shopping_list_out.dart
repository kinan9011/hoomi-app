//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoShoppingListOut {
  /// Returns a new [RepoShoppingListOut] instance.
  RepoShoppingListOut({
    this.actualTotal,
    this.budget,
    this.checkedCount,
    this.completedAt,
    this.createdAt,
    this.defaultCategory,
    this.description,
    this.estimatedTotal,
    this.id,
    this.isTemplate,
    this.itemCount,
    this.name,
    this.sourceTemplateId,
    this.status,
    this.updatedAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? actualTotal;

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
  int? checkedCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? completedAt;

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
  int? estimatedTotal;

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
  bool? isTemplate;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? itemCount;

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoShoppingListOut &&
    other.actualTotal == actualTotal &&
    other.budget == budget &&
    other.checkedCount == checkedCount &&
    other.completedAt == completedAt &&
    other.createdAt == createdAt &&
    other.defaultCategory == defaultCategory &&
    other.description == description &&
    other.estimatedTotal == estimatedTotal &&
    other.id == id &&
    other.isTemplate == isTemplate &&
    other.itemCount == itemCount &&
    other.name == name &&
    other.sourceTemplateId == sourceTemplateId &&
    other.status == status &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (actualTotal == null ? 0 : actualTotal!.hashCode) +
    (budget == null ? 0 : budget!.hashCode) +
    (checkedCount == null ? 0 : checkedCount!.hashCode) +
    (completedAt == null ? 0 : completedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (defaultCategory == null ? 0 : defaultCategory!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (estimatedTotal == null ? 0 : estimatedTotal!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isTemplate == null ? 0 : isTemplate!.hashCode) +
    (itemCount == null ? 0 : itemCount!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (sourceTemplateId == null ? 0 : sourceTemplateId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoShoppingListOut[actualTotal=$actualTotal, budget=$budget, checkedCount=$checkedCount, completedAt=$completedAt, createdAt=$createdAt, defaultCategory=$defaultCategory, description=$description, estimatedTotal=$estimatedTotal, id=$id, isTemplate=$isTemplate, itemCount=$itemCount, name=$name, sourceTemplateId=$sourceTemplateId, status=$status, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.actualTotal != null) {
      json[r'actualTotal'] = this.actualTotal;
    } else {
      json[r'actualTotal'] = null;
    }
    if (this.budget != null) {
      json[r'budget'] = this.budget;
    } else {
      json[r'budget'] = null;
    }
    if (this.checkedCount != null) {
      json[r'checkedCount'] = this.checkedCount;
    } else {
      json[r'checkedCount'] = null;
    }
    if (this.completedAt != null) {
      json[r'completedAt'] = this.completedAt;
    } else {
      json[r'completedAt'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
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
    if (this.estimatedTotal != null) {
      json[r'estimatedTotal'] = this.estimatedTotal;
    } else {
      json[r'estimatedTotal'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isTemplate != null) {
      json[r'isTemplate'] = this.isTemplate;
    } else {
      json[r'isTemplate'] = null;
    }
    if (this.itemCount != null) {
      json[r'itemCount'] = this.itemCount;
    } else {
      json[r'itemCount'] = null;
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
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoShoppingListOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoShoppingListOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoShoppingListOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoShoppingListOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoShoppingListOut(
        actualTotal: mapValueOfType<int>(json, r'actualTotal'),
        budget: mapValueOfType<int>(json, r'budget'),
        checkedCount: mapValueOfType<int>(json, r'checkedCount'),
        completedAt: mapValueOfType<String>(json, r'completedAt'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        defaultCategory: mapValueOfType<String>(json, r'defaultCategory'),
        description: mapValueOfType<String>(json, r'description'),
        estimatedTotal: mapValueOfType<int>(json, r'estimatedTotal'),
        id: mapValueOfType<String>(json, r'id'),
        isTemplate: mapValueOfType<bool>(json, r'isTemplate'),
        itemCount: mapValueOfType<int>(json, r'itemCount'),
        name: mapValueOfType<String>(json, r'name'),
        sourceTemplateId: mapValueOfType<String>(json, r'sourceTemplateId'),
        status: mapValueOfType<String>(json, r'status'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoShoppingListOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoShoppingListOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoShoppingListOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoShoppingListOut> mapFromJson(dynamic json) {
    final map = <String, RepoShoppingListOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoShoppingListOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoShoppingListOut-objects as value to a dart map
  static Map<String, List<RepoShoppingListOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoShoppingListOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoShoppingListOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

