//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntShoppingListEdges {
  /// Returns a new [EntShoppingListEdges] instance.
  EntShoppingListEdges({
    this.group,
    this.shoppingItems = const [],
    this.shoppingPriceHistory = const [],
  });

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// ShoppingItems holds the value of the shopping_items edge.
  List<EntShoppingItem> shoppingItems;

  /// ShoppingPriceHistory holds the value of the shopping_price_history edge.
  List<EntShoppingPriceHistory> shoppingPriceHistory;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntShoppingListEdges &&
    other.group == group &&
    _deepEquality.equals(other.shoppingItems, shoppingItems) &&
    _deepEquality.equals(other.shoppingPriceHistory, shoppingPriceHistory);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (group == null ? 0 : group!.hashCode) +
    (shoppingItems.hashCode) +
    (shoppingPriceHistory.hashCode);

  @override
  String toString() => 'EntShoppingListEdges[group=$group, shoppingItems=$shoppingItems, shoppingPriceHistory=$shoppingPriceHistory]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
      json[r'shopping_items'] = this.shoppingItems;
      json[r'shopping_price_history'] = this.shoppingPriceHistory;
    return json;
  }

  /// Returns a new [EntShoppingListEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntShoppingListEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntShoppingListEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntShoppingListEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntShoppingListEdges(
        group: EntGroup.fromJson(json[r'group']),
        shoppingItems: EntShoppingItem.listFromJson(json[r'shopping_items']),
        shoppingPriceHistory: EntShoppingPriceHistory.listFromJson(json[r'shopping_price_history']),
      );
    }
    return null;
  }

  static List<EntShoppingListEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntShoppingListEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntShoppingListEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntShoppingListEdges> mapFromJson(dynamic json) {
    final map = <String, EntShoppingListEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntShoppingListEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntShoppingListEdges-objects as value to a dart map
  static Map<String, List<EntShoppingListEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntShoppingListEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntShoppingListEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

