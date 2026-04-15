//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1AddToListRequest {
  /// Returns a new [V1AddToListRequest] instance.
  V1AddToListRequest({
    this.ingredientSelections = const [],
    this.mode,
    this.servings,
    this.shoppingListId,
  });

  List<V1IngredientSelection> ingredientSelections;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? mode;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? servings;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? shoppingListId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1AddToListRequest &&
    _deepEquality.equals(other.ingredientSelections, ingredientSelections) &&
    other.mode == mode &&
    other.servings == servings &&
    other.shoppingListId == shoppingListId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ingredientSelections.hashCode) +
    (mode == null ? 0 : mode!.hashCode) +
    (servings == null ? 0 : servings!.hashCode) +
    (shoppingListId == null ? 0 : shoppingListId!.hashCode);

  @override
  String toString() => 'V1AddToListRequest[ingredientSelections=$ingredientSelections, mode=$mode, servings=$servings, shoppingListId=$shoppingListId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ingredientSelections'] = this.ingredientSelections;
    if (this.mode != null) {
      json[r'mode'] = this.mode;
    } else {
      json[r'mode'] = null;
    }
    if (this.servings != null) {
      json[r'servings'] = this.servings;
    } else {
      json[r'servings'] = null;
    }
    if (this.shoppingListId != null) {
      json[r'shoppingListId'] = this.shoppingListId;
    } else {
      json[r'shoppingListId'] = null;
    }
    return json;
  }

  /// Returns a new [V1AddToListRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1AddToListRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1AddToListRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1AddToListRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1AddToListRequest(
        ingredientSelections: V1IngredientSelection.listFromJson(json[r'ingredientSelections']),
        mode: mapValueOfType<String>(json, r'mode'),
        servings: mapValueOfType<int>(json, r'servings'),
        shoppingListId: mapValueOfType<String>(json, r'shoppingListId'),
      );
    }
    return null;
  }

  static List<V1AddToListRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1AddToListRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1AddToListRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1AddToListRequest> mapFromJson(dynamic json) {
    final map = <String, V1AddToListRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1AddToListRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1AddToListRequest-objects as value to a dart map
  static Map<String, List<V1AddToListRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1AddToListRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1AddToListRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

