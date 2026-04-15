//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemTemplateOut {
  /// Returns a new [RepoItemTemplateOut] instance.
  RepoItemTemplateOut({
    this.createdAt,
    this.defaultDescription,
    this.defaultInsured,
    this.defaultLifetimeWarranty,
    this.defaultLocation,
    this.defaultManufacturer,
    this.defaultModelNumber,
    this.defaultName,
    this.defaultQuantity,
    this.defaultTags = const [],
    this.defaultWarrantyDetails,
    this.description,
    this.fields = const [],
    this.id,
    this.includePurchaseFields,
    this.includeSoldFields,
    this.includeWarrantyFields,
    this.name,
    this.notes,
    this.updatedAt,
  });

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
  String? defaultDescription;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? defaultInsured;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? defaultLifetimeWarranty;

  /// Default location and tags
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoTemplateLocationSummary? defaultLocation;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultManufacturer;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultModelNumber;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultName;

  /// Default values for items
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? defaultQuantity;

  List<RepoTemplateTagSummary> defaultTags;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultWarrantyDetails;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Custom fields
  List<RepoTemplateField> fields;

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
  bool? includePurchaseFields;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includeSoldFields;

  /// Metadata flags
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? includeWarrantyFields;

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
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemTemplateOut &&
    other.createdAt == createdAt &&
    other.defaultDescription == defaultDescription &&
    other.defaultInsured == defaultInsured &&
    other.defaultLifetimeWarranty == defaultLifetimeWarranty &&
    other.defaultLocation == defaultLocation &&
    other.defaultManufacturer == defaultManufacturer &&
    other.defaultModelNumber == defaultModelNumber &&
    other.defaultName == defaultName &&
    other.defaultQuantity == defaultQuantity &&
    _deepEquality.equals(other.defaultTags, defaultTags) &&
    other.defaultWarrantyDetails == defaultWarrantyDetails &&
    other.description == description &&
    _deepEquality.equals(other.fields, fields) &&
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
    (defaultLocation == null ? 0 : defaultLocation!.hashCode) +
    (defaultManufacturer == null ? 0 : defaultManufacturer!.hashCode) +
    (defaultModelNumber == null ? 0 : defaultModelNumber!.hashCode) +
    (defaultName == null ? 0 : defaultName!.hashCode) +
    (defaultQuantity == null ? 0 : defaultQuantity!.hashCode) +
    (defaultTags.hashCode) +
    (defaultWarrantyDetails == null ? 0 : defaultWarrantyDetails!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (fields.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (includePurchaseFields == null ? 0 : includePurchaseFields!.hashCode) +
    (includeSoldFields == null ? 0 : includeSoldFields!.hashCode) +
    (includeWarrantyFields == null ? 0 : includeWarrantyFields!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoItemTemplateOut[createdAt=$createdAt, defaultDescription=$defaultDescription, defaultInsured=$defaultInsured, defaultLifetimeWarranty=$defaultLifetimeWarranty, defaultLocation=$defaultLocation, defaultManufacturer=$defaultManufacturer, defaultModelNumber=$defaultModelNumber, defaultName=$defaultName, defaultQuantity=$defaultQuantity, defaultTags=$defaultTags, defaultWarrantyDetails=$defaultWarrantyDetails, description=$description, fields=$fields, id=$id, includePurchaseFields=$includePurchaseFields, includeSoldFields=$includeSoldFields, includeWarrantyFields=$includeWarrantyFields, name=$name, notes=$notes, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.defaultDescription != null) {
      json[r'defaultDescription'] = this.defaultDescription;
    } else {
      json[r'defaultDescription'] = null;
    }
    if (this.defaultInsured != null) {
      json[r'defaultInsured'] = this.defaultInsured;
    } else {
      json[r'defaultInsured'] = null;
    }
    if (this.defaultLifetimeWarranty != null) {
      json[r'defaultLifetimeWarranty'] = this.defaultLifetimeWarranty;
    } else {
      json[r'defaultLifetimeWarranty'] = null;
    }
    if (this.defaultLocation != null) {
      json[r'defaultLocation'] = this.defaultLocation;
    } else {
      json[r'defaultLocation'] = null;
    }
    if (this.defaultManufacturer != null) {
      json[r'defaultManufacturer'] = this.defaultManufacturer;
    } else {
      json[r'defaultManufacturer'] = null;
    }
    if (this.defaultModelNumber != null) {
      json[r'defaultModelNumber'] = this.defaultModelNumber;
    } else {
      json[r'defaultModelNumber'] = null;
    }
    if (this.defaultName != null) {
      json[r'defaultName'] = this.defaultName;
    } else {
      json[r'defaultName'] = null;
    }
    if (this.defaultQuantity != null) {
      json[r'defaultQuantity'] = this.defaultQuantity;
    } else {
      json[r'defaultQuantity'] = null;
    }
      json[r'defaultTags'] = this.defaultTags;
    if (this.defaultWarrantyDetails != null) {
      json[r'defaultWarrantyDetails'] = this.defaultWarrantyDetails;
    } else {
      json[r'defaultWarrantyDetails'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'fields'] = this.fields;
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.includePurchaseFields != null) {
      json[r'includePurchaseFields'] = this.includePurchaseFields;
    } else {
      json[r'includePurchaseFields'] = null;
    }
    if (this.includeSoldFields != null) {
      json[r'includeSoldFields'] = this.includeSoldFields;
    } else {
      json[r'includeSoldFields'] = null;
    }
    if (this.includeWarrantyFields != null) {
      json[r'includeWarrantyFields'] = this.includeWarrantyFields;
    } else {
      json[r'includeWarrantyFields'] = null;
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
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemTemplateOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemTemplateOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemTemplateOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemTemplateOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemTemplateOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        defaultDescription: mapValueOfType<String>(json, r'defaultDescription'),
        defaultInsured: mapValueOfType<bool>(json, r'defaultInsured'),
        defaultLifetimeWarranty: mapValueOfType<bool>(json, r'defaultLifetimeWarranty'),
        defaultLocation: RepoTemplateLocationSummary.fromJson(json[r'defaultLocation']),
        defaultManufacturer: mapValueOfType<String>(json, r'defaultManufacturer'),
        defaultModelNumber: mapValueOfType<String>(json, r'defaultModelNumber'),
        defaultName: mapValueOfType<String>(json, r'defaultName'),
        defaultQuantity: mapValueOfType<int>(json, r'defaultQuantity'),
        defaultTags: RepoTemplateTagSummary.listFromJson(json[r'defaultTags']),
        defaultWarrantyDetails: mapValueOfType<String>(json, r'defaultWarrantyDetails'),
        description: mapValueOfType<String>(json, r'description'),
        fields: RepoTemplateField.listFromJson(json[r'fields']),
        id: mapValueOfType<String>(json, r'id'),
        includePurchaseFields: mapValueOfType<bool>(json, r'includePurchaseFields'),
        includeSoldFields: mapValueOfType<bool>(json, r'includeSoldFields'),
        includeWarrantyFields: mapValueOfType<bool>(json, r'includeWarrantyFields'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoItemTemplateOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemTemplateOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemTemplateOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemTemplateOut> mapFromJson(dynamic json) {
    final map = <String, RepoItemTemplateOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemTemplateOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemTemplateOut-objects as value to a dart map
  static Map<String, List<RepoItemTemplateOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemTemplateOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemTemplateOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

