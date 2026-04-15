//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntItemTemplate {
  /// Returns a new [EntItemTemplate] instance.
  EntItemTemplate({
    this.createdAt,
    this.defaultDescription,
    this.defaultInsured,
    this.defaultLifetimeWarranty,
    this.defaultManufacturer,
    this.defaultModelNumber,
    this.defaultName,
    this.defaultQuantity,
    this.defaultTagIds = const [],
    this.defaultWarrantyDetails,
    this.description,
    this.edges,
    this.id,
    this.includePurchaseFields,
    this.includeSoldFields,
    this.includeWarrantyFields,
    this.name,
    this.notes,
    this.updatedAt,
  });

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Default description for items created from this template
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultDescription;

  /// DefaultInsured holds the value of the \"default_insured\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? defaultInsured;

  /// DefaultLifetimeWarranty holds the value of the \"default_lifetime_warranty\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? defaultLifetimeWarranty;

  /// DefaultManufacturer holds the value of the \"default_manufacturer\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultManufacturer;

  /// Default model number for items created from this template
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultModelNumber;

  /// Default name template for items (can use placeholders)
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultName;

  /// DefaultQuantity holds the value of the \"default_quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? defaultQuantity;

  /// Default tag IDs for items created from this template
  List<String> defaultTagIds;

  /// DefaultWarrantyDetails holds the value of the \"default_warranty_details\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultWarrantyDetails;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ItemTemplateQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntItemTemplateEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// Whether to include purchase fields in items created from this template
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includePurchaseFields;

  /// Whether to include sold fields in items created from this template
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includeSoldFields;

  /// Whether to include warranty fields in items created from this template
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includeWarrantyFields;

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

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntItemTemplate &&
    other.createdAt == createdAt &&
    other.defaultDescription == defaultDescription &&
    other.defaultInsured == defaultInsured &&
    other.defaultLifetimeWarranty == defaultLifetimeWarranty &&
    other.defaultManufacturer == defaultManufacturer &&
    other.defaultModelNumber == defaultModelNumber &&
    other.defaultName == defaultName &&
    other.defaultQuantity == defaultQuantity &&
    _deepEquality.equals(other.defaultTagIds, defaultTagIds) &&
    other.defaultWarrantyDetails == defaultWarrantyDetails &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.includePurchaseFields == includePurchaseFields &&
    other.includeSoldFields == includeSoldFields &&
    other.includeWarrantyFields == includeWarrantyFields &&
    other.name == name &&
    other.notes == notes &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (defaultDescription == null ? 0 : defaultDescription!.hashCode) +
    (defaultInsured == null ? 0 : defaultInsured!.hashCode) +
    (defaultLifetimeWarranty == null ? 0 : defaultLifetimeWarranty!.hashCode) +
    (defaultManufacturer == null ? 0 : defaultManufacturer!.hashCode) +
    (defaultModelNumber == null ? 0 : defaultModelNumber!.hashCode) +
    (defaultName == null ? 0 : defaultName!.hashCode) +
    (defaultQuantity == null ? 0 : defaultQuantity!.hashCode) +
    (defaultTagIds.hashCode) +
    (defaultWarrantyDetails == null ? 0 : defaultWarrantyDetails!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (includePurchaseFields == null ? 0 : includePurchaseFields!.hashCode) +
    (includeSoldFields == null ? 0 : includeSoldFields!.hashCode) +
    (includeWarrantyFields == null ? 0 : includeWarrantyFields!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntItemTemplate[createdAt=$createdAt, defaultDescription=$defaultDescription, defaultInsured=$defaultInsured, defaultLifetimeWarranty=$defaultLifetimeWarranty, defaultManufacturer=$defaultManufacturer, defaultModelNumber=$defaultModelNumber, defaultName=$defaultName, defaultQuantity=$defaultQuantity, defaultTagIds=$defaultTagIds, defaultWarrantyDetails=$defaultWarrantyDetails, description=$description, edges=$edges, id=$id, includePurchaseFields=$includePurchaseFields, includeSoldFields=$includeSoldFields, includeWarrantyFields=$includeWarrantyFields, name=$name, notes=$notes, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.defaultDescription != null) {
      json[r'default_description'] = this.defaultDescription;
    } else {
      json[r'default_description'] = null;
    }
    if (this.defaultInsured != null) {
      json[r'default_insured'] = this.defaultInsured;
    } else {
      json[r'default_insured'] = null;
    }
    if (this.defaultLifetimeWarranty != null) {
      json[r'default_lifetime_warranty'] = this.defaultLifetimeWarranty;
    } else {
      json[r'default_lifetime_warranty'] = null;
    }
    if (this.defaultManufacturer != null) {
      json[r'default_manufacturer'] = this.defaultManufacturer;
    } else {
      json[r'default_manufacturer'] = null;
    }
    if (this.defaultModelNumber != null) {
      json[r'default_model_number'] = this.defaultModelNumber;
    } else {
      json[r'default_model_number'] = null;
    }
    if (this.defaultName != null) {
      json[r'default_name'] = this.defaultName;
    } else {
      json[r'default_name'] = null;
    }
    if (this.defaultQuantity != null) {
      json[r'default_quantity'] = this.defaultQuantity;
    } else {
      json[r'default_quantity'] = null;
    }
      json[r'default_tag_ids'] = this.defaultTagIds;
    if (this.defaultWarrantyDetails != null) {
      json[r'default_warranty_details'] = this.defaultWarrantyDetails;
    } else {
      json[r'default_warranty_details'] = null;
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
    if (this.includePurchaseFields != null) {
      json[r'include_purchase_fields'] = this.includePurchaseFields;
    } else {
      json[r'include_purchase_fields'] = null;
    }
    if (this.includeSoldFields != null) {
      json[r'include_sold_fields'] = this.includeSoldFields;
    } else {
      json[r'include_sold_fields'] = null;
    }
    if (this.includeWarrantyFields != null) {
      json[r'include_warranty_fields'] = this.includeWarrantyFields;
    } else {
      json[r'include_warranty_fields'] = null;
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
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntItemTemplate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntItemTemplate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntItemTemplate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntItemTemplate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntItemTemplate(
        createdAt: mapValueOfType<String>(json, r'created_at'),
        defaultDescription: mapValueOfType<String>(json, r'default_description'),
        defaultInsured: mapValueOfType<bool>(json, r'default_insured'),
        defaultLifetimeWarranty: mapValueOfType<bool>(json, r'default_lifetime_warranty'),
        defaultManufacturer: mapValueOfType<String>(json, r'default_manufacturer'),
        defaultModelNumber: mapValueOfType<String>(json, r'default_model_number'),
        defaultName: mapValueOfType<String>(json, r'default_name'),
        defaultQuantity: mapValueOfType<int>(json, r'default_quantity'),
        defaultTagIds: json[r'default_tag_ids'] is Iterable
            ? (json[r'default_tag_ids'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        defaultWarrantyDetails: mapValueOfType<String>(json, r'default_warranty_details'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntItemTemplateEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        includePurchaseFields: mapValueOfType<bool>(json, r'include_purchase_fields'),
        includeSoldFields: mapValueOfType<bool>(json, r'include_sold_fields'),
        includeWarrantyFields: mapValueOfType<bool>(json, r'include_warranty_fields'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntItemTemplate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntItemTemplate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntItemTemplate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntItemTemplate> mapFromJson(dynamic json) {
    final map = <String, EntItemTemplate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntItemTemplate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntItemTemplate-objects as value to a dart map
  static Map<String, List<EntItemTemplate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntItemTemplate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntItemTemplate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

