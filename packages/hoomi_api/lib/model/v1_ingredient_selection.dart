//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1IngredientSelection {
  /// Returns a new [V1IngredientSelection] instance.
  V1IngredientSelection({
    this.include,
    this.ingredientId,
    this.quantity,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? include;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ingredientId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? quantity;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1IngredientSelection &&
    other.include == include &&
    other.ingredientId == ingredientId &&
    other.quantity == quantity;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (include == null ? 0 : include!.hashCode) +
    (ingredientId == null ? 0 : ingredientId!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode);

  @override
  String toString() => 'V1IngredientSelection[include=$include, ingredientId=$ingredientId, quantity=$quantity]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.include != null) {
      json[r'include'] = this.include;
    } else {
      json[r'include'] = null;
    }
    if (this.ingredientId != null) {
      json[r'ingredientId'] = this.ingredientId;
    } else {
      json[r'ingredientId'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    return json;
  }

  /// Returns a new [V1IngredientSelection] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1IngredientSelection? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1IngredientSelection[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1IngredientSelection[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1IngredientSelection(
        include: mapValueOfType<bool>(json, r'include'),
        ingredientId: mapValueOfType<String>(json, r'ingredientId'),
        quantity: num.parse('${json[r'quantity']}'),
      );
    }
    return null;
  }

  static List<V1IngredientSelection> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1IngredientSelection>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1IngredientSelection.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1IngredientSelection> mapFromJson(dynamic json) {
    final map = <String, V1IngredientSelection>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1IngredientSelection.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1IngredientSelection-objects as value to a dart map
  static Map<String, List<V1IngredientSelection>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1IngredientSelection>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1IngredientSelection.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

