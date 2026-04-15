//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntFoodItem {
  /// Returns a new [EntFoodItem] instance.
  EntFoodItem({
    this.barcode,
    this.consumedAt,
    this.createdAt,
    this.description,
    this.edges,
    this.expiryDate,
    this.firedReminders = const [],
    this.icon,
    this.id,
    this.lowStockThreshold,
    this.name,
    this.notes,
    this.price,
    this.quantity,
    this.unit,
    this.updatedAt,
  });

  /// Barcode holds the value of the \"barcode\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? barcode;

  /// ConsumedAt holds the value of the \"consumed_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? consumedAt;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the FoodItemQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntFoodItemEdges? edges;

  /// ExpiryDate holds the value of the \"expiry_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiryDate;

  /// FiredReminders holds the value of the \"fired_reminders\" field.
  List<int> firedReminders;

  /// Icon holds the value of the \"icon\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? icon;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// LowStockThreshold holds the value of the \"low_stock_threshold\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? lowStockThreshold;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// Notes holds the value of the \"notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// Price holds the value of the \"price\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? price;

  /// Quantity holds the value of the \"quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// Unit holds the value of the \"unit\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  FooditemUnit? unit;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntFoodItem &&
    other.barcode == barcode &&
    other.consumedAt == consumedAt &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.edges == edges &&
    other.expiryDate == expiryDate &&
    _deepEquality.equals(other.firedReminders, firedReminders) &&
    other.icon == icon &&
    other.id == id &&
    other.lowStockThreshold == lowStockThreshold &&
    other.name == name &&
    other.notes == notes &&
    other.price == price &&
    other.quantity == quantity &&
    other.unit == unit &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (barcode == null ? 0 : barcode!.hashCode) +
    (consumedAt == null ? 0 : consumedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (expiryDate == null ? 0 : expiryDate!.hashCode) +
    (firedReminders.hashCode) +
    (icon == null ? 0 : icon!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (lowStockThreshold == null ? 0 : lowStockThreshold!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (unit == null ? 0 : unit!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntFoodItem[barcode=$barcode, consumedAt=$consumedAt, createdAt=$createdAt, description=$description, edges=$edges, expiryDate=$expiryDate, firedReminders=$firedReminders, icon=$icon, id=$id, lowStockThreshold=$lowStockThreshold, name=$name, notes=$notes, price=$price, quantity=$quantity, unit=$unit, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.barcode != null) {
      json[r'barcode'] = this.barcode;
    } else {
      json[r'barcode'] = null;
    }
    if (this.consumedAt != null) {
      json[r'consumed_at'] = this.consumedAt;
    } else {
      json[r'consumed_at'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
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
    if (this.expiryDate != null) {
      json[r'expiry_date'] = this.expiryDate;
    } else {
      json[r'expiry_date'] = null;
    }
      json[r'fired_reminders'] = this.firedReminders;
    if (this.icon != null) {
      json[r'icon'] = this.icon;
    } else {
      json[r'icon'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.lowStockThreshold != null) {
      json[r'low_stock_threshold'] = this.lowStockThreshold;
    } else {
      json[r'low_stock_threshold'] = null;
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
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.unit != null) {
      json[r'unit'] = this.unit;
    } else {
      json[r'unit'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntFoodItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntFoodItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntFoodItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntFoodItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntFoodItem(
        barcode: mapValueOfType<String>(json, r'barcode'),
        consumedAt: mapValueOfType<String>(json, r'consumed_at'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntFoodItemEdges.fromJson(json[r'edges']),
        expiryDate: mapValueOfType<String>(json, r'expiry_date'),
        firedReminders: json[r'fired_reminders'] is Iterable
            ? (json[r'fired_reminders'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        icon: mapValueOfType<String>(json, r'icon'),
        id: mapValueOfType<String>(json, r'id'),
        lowStockThreshold: mapValueOfType<int>(json, r'low_stock_threshold'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        price: mapValueOfType<int>(json, r'price'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        unit: FooditemUnit.fromJson(json[r'unit']),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntFoodItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntFoodItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntFoodItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntFoodItem> mapFromJson(dynamic json) {
    final map = <String, EntFoodItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntFoodItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntFoodItem-objects as value to a dart map
  static Map<String, List<EntFoodItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntFoodItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntFoodItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

