//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeIngredientOut {
  /// Returns a new [RepoRecipeIngredientOut] instance.
  RepoRecipeIngredientOut({
    this.availabilityStatus,
    this.availableQuantity,
    this.createdAt,
    this.foodItem,
    this.id,
    this.linkType,
    this.name,
    this.optional,
    this.quantity,
    this.requiredQuantity,
    this.suppliesItem,
    this.unit,
    this.updatedAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? availabilityStatus;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? availableQuantity;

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
  RepoFoodItemSummary? foodItem;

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
  String? linkType;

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
  num? requiredQuantity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoSuppliesItemSummary? suppliesItem;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? unit;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeIngredientOut &&
    other.availabilityStatus == availabilityStatus &&
    other.availableQuantity == availableQuantity &&
    other.createdAt == createdAt &&
    other.foodItem == foodItem &&
    other.id == id &&
    other.linkType == linkType &&
    other.name == name &&
    other.optional == optional &&
    other.quantity == quantity &&
    other.requiredQuantity == requiredQuantity &&
    other.suppliesItem == suppliesItem &&
    other.unit == unit &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (availabilityStatus == null ? 0 : availabilityStatus!.hashCode) +
    (availableQuantity == null ? 0 : availableQuantity!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (foodItem == null ? 0 : foodItem!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (linkType == null ? 0 : linkType!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (optional == null ? 0 : optional!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (requiredQuantity == null ? 0 : requiredQuantity!.hashCode) +
    (suppliesItem == null ? 0 : suppliesItem!.hashCode) +
    (unit == null ? 0 : unit!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoRecipeIngredientOut[availabilityStatus=$availabilityStatus, availableQuantity=$availableQuantity, createdAt=$createdAt, foodItem=$foodItem, id=$id, linkType=$linkType, name=$name, optional=$optional, quantity=$quantity, requiredQuantity=$requiredQuantity, suppliesItem=$suppliesItem, unit=$unit, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.availabilityStatus != null) {
      json[r'availabilityStatus'] = this.availabilityStatus;
    } else {
      json[r'availabilityStatus'] = null;
    }
    if (this.availableQuantity != null) {
      json[r'availableQuantity'] = this.availableQuantity;
    } else {
      json[r'availableQuantity'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.foodItem != null) {
      json[r'foodItem'] = this.foodItem;
    } else {
      json[r'foodItem'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.linkType != null) {
      json[r'linkType'] = this.linkType;
    } else {
      json[r'linkType'] = null;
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
    if (this.requiredQuantity != null) {
      json[r'requiredQuantity'] = this.requiredQuantity;
    } else {
      json[r'requiredQuantity'] = null;
    }
    if (this.suppliesItem != null) {
      json[r'suppliesItem'] = this.suppliesItem;
    } else {
      json[r'suppliesItem'] = null;
    }
    if (this.unit != null) {
      json[r'unit'] = this.unit;
    } else {
      json[r'unit'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipeIngredientOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeIngredientOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeIngredientOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeIngredientOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeIngredientOut(
        availabilityStatus: mapValueOfType<String>(json, r'availabilityStatus'),
        availableQuantity: num.parse('${json[r'availableQuantity']}'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        foodItem: RepoFoodItemSummary.fromJson(json[r'foodItem']),
        id: mapValueOfType<String>(json, r'id'),
        linkType: mapValueOfType<String>(json, r'linkType'),
        name: mapValueOfType<String>(json, r'name'),
        optional: mapValueOfType<bool>(json, r'optional'),
        quantity: num.parse('${json[r'quantity']}'),
        requiredQuantity: num.parse('${json[r'requiredQuantity']}'),
        suppliesItem: RepoSuppliesItemSummary.fromJson(json[r'suppliesItem']),
        unit: mapValueOfType<String>(json, r'unit'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoRecipeIngredientOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeIngredientOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeIngredientOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeIngredientOut> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeIngredientOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeIngredientOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeIngredientOut-objects as value to a dart map
  static Map<String, List<RepoRecipeIngredientOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeIngredientOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeIngredientOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

