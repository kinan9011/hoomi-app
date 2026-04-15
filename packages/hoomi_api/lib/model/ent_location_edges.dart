//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntLocationEdges {
  /// Returns a new [EntLocationEdges] instance.
  EntLocationEdges({
    this.children = const [],
    this.floorPlan,
    this.foodItems = const [],
    this.group,
    this.items = const [],
    this.parent,
    this.suppliesItems = const [],
  });

  /// Children holds the value of the children edge.
  List<EntLocation> children;

  /// FloorPlan holds the value of the floor_plan edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntFloorPlan? floorPlan;

  /// FoodItems holds the value of the food_items edge.
  List<EntFoodItem> foodItems;

  /// Group holds the value of the group edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntGroup? group;

  /// Items holds the value of the items edge.
  List<EntItem> items;

  /// Parent holds the value of the parent edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLocation? parent;

  /// SuppliesItems holds the value of the supplies_items edge.
  List<EntSuppliesItem> suppliesItems;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntLocationEdges &&
    _deepEquality.equals(other.children, children) &&
    other.floorPlan == floorPlan &&
    _deepEquality.equals(other.foodItems, foodItems) &&
    other.group == group &&
    _deepEquality.equals(other.items, items) &&
    other.parent == parent &&
    _deepEquality.equals(other.suppliesItems, suppliesItems);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (children.hashCode) +
    (floorPlan == null ? 0 : floorPlan!.hashCode) +
    (foodItems.hashCode) +
    (group == null ? 0 : group!.hashCode) +
    (items.hashCode) +
    (parent == null ? 0 : parent!.hashCode) +
    (suppliesItems.hashCode);

  @override
  String toString() => 'EntLocationEdges[children=$children, floorPlan=$floorPlan, foodItems=$foodItems, group=$group, items=$items, parent=$parent, suppliesItems=$suppliesItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'children'] = this.children;
    if (this.floorPlan != null) {
      json[r'floor_plan'] = this.floorPlan;
    } else {
      json[r'floor_plan'] = null;
    }
      json[r'food_items'] = this.foodItems;
    if (this.group != null) {
      json[r'group'] = this.group;
    } else {
      json[r'group'] = null;
    }
      json[r'items'] = this.items;
    if (this.parent != null) {
      json[r'parent'] = this.parent;
    } else {
      json[r'parent'] = null;
    }
      json[r'supplies_items'] = this.suppliesItems;
    return json;
  }

  /// Returns a new [EntLocationEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntLocationEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntLocationEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntLocationEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntLocationEdges(
        children: EntLocation.listFromJson(json[r'children']),
        floorPlan: EntFloorPlan.fromJson(json[r'floor_plan']),
        foodItems: EntFoodItem.listFromJson(json[r'food_items']),
        group: EntGroup.fromJson(json[r'group']),
        items: EntItem.listFromJson(json[r'items']),
        parent: EntLocation.fromJson(json[r'parent']),
        suppliesItems: EntSuppliesItem.listFromJson(json[r'supplies_items']),
      );
    }
    return null;
  }

  static List<EntLocationEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntLocationEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntLocationEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntLocationEdges> mapFromJson(dynamic json) {
    final map = <String, EntLocationEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntLocationEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntLocationEdges-objects as value to a dart map
  static Map<String, List<EntLocationEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntLocationEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntLocationEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

