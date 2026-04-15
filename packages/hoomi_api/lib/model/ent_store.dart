//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntStore {
  /// Returns a new [EntStore] instance.
  EntStore({
    this.address,
    this.aisleCategoryMap = const {},
    this.aisles = const [],
    this.color,
    this.createdAt,
    this.description,
    this.edges,
    this.id,
    this.logoPath,
    this.name,
    this.updatedAt,
  });

  /// Address holds the value of the \"address\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? address;

  /// AisleCategoryMap holds the value of the \"aisle_category_map\" field.
  Map<String, List<String>> aisleCategoryMap;

  /// Aisles holds the value of the \"aisles\" field.
  List<Map<String, Object>> aisles;

  /// Color holds the value of the \"color\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? color;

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

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the StoreQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntStoreEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// LogoPath holds the value of the \"logo_path\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? logoPath;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntStore &&
    other.address == address &&
    _deepEquality.equals(other.aisleCategoryMap, aisleCategoryMap) &&
    _deepEquality.equals(other.aisles, aisles) &&
    other.color == color &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.logoPath == logoPath &&
    other.name == name &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (address == null ? 0 : address!.hashCode) +
    (aisleCategoryMap.hashCode) +
    (aisles.hashCode) +
    (color == null ? 0 : color!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (logoPath == null ? 0 : logoPath!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntStore[address=$address, aisleCategoryMap=$aisleCategoryMap, aisles=$aisles, color=$color, createdAt=$createdAt, description=$description, edges=$edges, id=$id, logoPath=$logoPath, name=$name, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.address != null) {
      json[r'address'] = this.address;
    } else {
      json[r'address'] = null;
    }
      json[r'aisle_category_map'] = this.aisleCategoryMap;
      json[r'aisles'] = this.aisles;
    if (this.color != null) {
      json[r'color'] = this.color;
    } else {
      json[r'color'] = null;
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
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.logoPath != null) {
      json[r'logo_path'] = this.logoPath;
    } else {
      json[r'logo_path'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntStore] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntStore? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntStore[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntStore[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntStore(
        address: mapValueOfType<String>(json, r'address'),
        aisleCategoryMap: json[r'aisle_category_map'] == null
          ? const {}
            : (json[r'aisle_category_map'] as Map?)?.cast<String, dynamic>().map((k, v) => MapEntry(k, (v as List).cast<String>())) ?? const {},
        aisles: json[r'aisles'] == null ? const [] : List<Map<String, Object>>.from((json[r'aisles'] as List).map((e) => Map<String, Object>.from(e as Map))),
        color: mapValueOfType<String>(json, r'color'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntStoreEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        logoPath: mapValueOfType<String>(json, r'logo_path'),
        name: mapValueOfType<String>(json, r'name'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntStore> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntStore>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntStore.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntStore> mapFromJson(dynamic json) {
    final map = <String, EntStore>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntStore.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntStore-objects as value to a dart map
  static Map<String, List<EntStore>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntStore>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntStore.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

