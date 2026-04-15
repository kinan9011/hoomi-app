//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntFoodPriceHistoryEdges {
  /// Returns a new [EntFoodPriceHistoryEdges] instance.
  EntFoodPriceHistoryEdges({
    this.foodItem,
    this.group,
  });

  /// FoodItem holds the value of the food_item edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntFoodItem? foodItem;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntFoodPriceHistoryEdges &&
    other.foodItem == foodItem &&
    other.group == group;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (foodItem == null ? 0 : foodItem!.hashCode) +
    (group == null ? 0 : group!.hashCode);

  @override
  String toString() => 'EntFoodPriceHistoryEdges[foodItem=$foodItem, group=$group]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.foodItem != null) {
      json[r'food_item'] = this.foodItem;
    } else {
      json[r'food_item'] = null;
    }
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
    return json;
  }

  /// Returns a new [EntFoodPriceHistoryEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntFoodPriceHistoryEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntFoodPriceHistoryEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntFoodPriceHistoryEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntFoodPriceHistoryEdges(
        foodItem: EntFoodItem.fromJson(json[r'food_item']),
        group: EntGroup.fromJson(json[r'group']),
      );
    }
    return null;
  }

  static List<EntFoodPriceHistoryEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntFoodPriceHistoryEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntFoodPriceHistoryEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntFoodPriceHistoryEdges> mapFromJson(dynamic json) {
    final map = <String, EntFoodPriceHistoryEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntFoodPriceHistoryEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntFoodPriceHistoryEdges-objects as value to a dart map
  static Map<String, List<EntFoodPriceHistoryEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntFoodPriceHistoryEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntFoodPriceHistoryEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

