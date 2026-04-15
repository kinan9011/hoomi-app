//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoShoppingItemCreate {
  /// Returns a new [RepoShoppingItemCreate] instance.
  RepoShoppingItemCreate({
    this.category,
    this.estimatedPrice,
    this.foodItemId,
    this.name,
    this.notes,
    this.quantity,
    this.shoppingListId,
    this.storeIds = const [],
    this.suppliesItemId,
    this.unit,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? category;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? estimatedPrice;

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
  String? notes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? shoppingListId;

  List<String> storeIds;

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
  bool operator ==(Object other) => identical(this, other) || other is RepoShoppingItemCreate &&
    other.category == category &&
    other.estimatedPrice == estimatedPrice &&
    other.foodItemId == foodItemId &&
    other.name == name &&
    other.notes == notes &&
    other.quantity == quantity &&
    other.shoppingListId == shoppingListId &&
    _deepEquality.equals(other.storeIds, storeIds) &&
    other.suppliesItemId == suppliesItemId &&
    other.unit == unit;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (category == null ? 0 : category!.hashCode) +
    (estimatedPrice == null ? 0 : estimatedPrice!.hashCode) +
    (foodItemId == null ? 0 : foodItemId!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (shoppingListId == null ? 0 : shoppingListId!.hashCode) +
    (storeIds.hashCode) +
    (suppliesItemId == null ? 0 : suppliesItemId!.hashCode) +
    (unit == null ? 0 : unit!.hashCode);

  @override
  String toString() => 'RepoShoppingItemCreate[category=$category, estimatedPrice=$estimatedPrice, foodItemId=$foodItemId, name=$name, notes=$notes, quantity=$quantity, shoppingListId=$shoppingListId, storeIds=$storeIds, suppliesItemId=$suppliesItemId, unit=$unit]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.estimatedPrice != null) {
      json[r'estimatedPrice'] = this.estimatedPrice;
    } else {
      json[r'estimatedPrice'] = null;
    }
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
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.shoppingListId != null) {
      json[r'shoppingListId'] = this.shoppingListId;
    } else {
      json[r'shoppingListId'] = null;
    }
      json[r'storeIds'] = this.storeIds;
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

  /// Returns a new [RepoShoppingItemCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoShoppingItemCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoShoppingItemCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoShoppingItemCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoShoppingItemCreate(
        category: mapValueOfType<String>(json, r'category'),
        estimatedPrice: mapValueOfType<int>(json, r'estimatedPrice'),
        foodItemId: mapValueOfType<String>(json, r'foodItemId'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        shoppingListId: mapValueOfType<String>(json, r'shoppingListId'),
        storeIds: json[r'storeIds'] is Iterable
            ? (json[r'storeIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        suppliesItemId: mapValueOfType<String>(json, r'suppliesItemId'),
        unit: mapValueOfType<String>(json, r'unit'),
      );
    }
    return null;
  }

  static List<RepoShoppingItemCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoShoppingItemCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoShoppingItemCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoShoppingItemCreate> mapFromJson(dynamic json) {
    final map = <String, RepoShoppingItemCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoShoppingItemCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoShoppingItemCreate-objects as value to a dart map
  static Map<String, List<RepoShoppingItemCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoShoppingItemCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoShoppingItemCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

