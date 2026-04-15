//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemTemplateCreate {
  /// Returns a new [RepoItemTemplateCreate] instance.
  RepoItemTemplateCreate({
    this.defaultDescription,
    this.defaultInsured,
    this.defaultLifetimeWarranty,
    this.defaultLocationId,
    this.defaultManufacturer,
    this.defaultModelNumber,
    this.defaultName,
    this.defaultQuantity,
    this.defaultTagIds = const [],
    this.defaultWarrantyDetails,
    this.description,
    this.fields = const [],
    this.includePurchaseFields,
    this.includeSoldFields,
    this.includeWarrantyFields,
    required this.name,
    this.notes,
  });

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
  String? defaultLocationId;

  String? defaultManufacturer;

  String? defaultModelNumber;

  String? defaultName;

  /// Default values for items
  int? defaultQuantity;

  List<String>? defaultTagIds;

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

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemTemplateCreate &&
    other.defaultDescription == defaultDescription &&
    other.defaultInsured == defaultInsured &&
    other.defaultLifetimeWarranty == defaultLifetimeWarranty &&
    other.defaultLocationId == defaultLocationId &&
    other.defaultManufacturer == defaultManufacturer &&
    other.defaultModelNumber == defaultModelNumber &&
    other.defaultName == defaultName &&
    other.defaultQuantity == defaultQuantity &&
    _deepEquality.equals(other.defaultTagIds, defaultTagIds) &&
    other.defaultWarrantyDetails == defaultWarrantyDetails &&
    other.description == description &&
    _deepEquality.equals(other.fields, fields) &&
    other.includePurchaseFields == includePurchaseFields &&
    other.includeSoldFields == includeSoldFields &&
    other.includeWarrantyFields == includeWarrantyFields &&
    other.name == name &&
    other.notes == notes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (defaultDescription == null ? 0 : defaultDescription!.hashCode) +
    (defaultInsured == null ? 0 : defaultInsured!.hashCode) +
    (defaultLifetimeWarranty == null ? 0 : defaultLifetimeWarranty!.hashCode) +
    (defaultLocationId == null ? 0 : defaultLocationId!.hashCode) +
    (defaultManufacturer == null ? 0 : defaultManufacturer!.hashCode) +
    (defaultModelNumber == null ? 0 : defaultModelNumber!.hashCode) +
    (defaultName == null ? 0 : defaultName!.hashCode) +
    (defaultQuantity == null ? 0 : defaultQuantity!.hashCode) +
    (defaultTagIds == null ? 0 : defaultTagIds!.hashCode) +
    (defaultWarrantyDetails == null ? 0 : defaultWarrantyDetails!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (fields.hashCode) +
    (includePurchaseFields == null ? 0 : includePurchaseFields!.hashCode) +
    (includeSoldFields == null ? 0 : includeSoldFields!.hashCode) +
    (includeWarrantyFields == null ? 0 : includeWarrantyFields!.hashCode) +
    (name.hashCode) +
    (notes == null ? 0 : notes!.hashCode);

  @override
  String toString() => 'RepoItemTemplateCreate[defaultDescription=$defaultDescription, defaultInsured=$defaultInsured, defaultLifetimeWarranty=$defaultLifetimeWarranty, defaultLocationId=$defaultLocationId, defaultManufacturer=$defaultManufacturer, defaultModelNumber=$defaultModelNumber, defaultName=$defaultName, defaultQuantity=$defaultQuantity, defaultTagIds=$defaultTagIds, defaultWarrantyDetails=$defaultWarrantyDetails, description=$description, fields=$fields, includePurchaseFields=$includePurchaseFields, includeSoldFields=$includeSoldFields, includeWarrantyFields=$includeWarrantyFields, name=$name, notes=$notes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    if (this.defaultLocationId != null) {
      json[r'defaultLocationId'] = this.defaultLocationId;
    } else {
      json[r'defaultLocationId'] = null;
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
    if (this.defaultTagIds != null) {
      json[r'defaultTagIds'] = this.defaultTagIds;
    } else {
      json[r'defaultTagIds'] = null;
    }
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
      json[r'name'] = this.name;
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemTemplateCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemTemplateCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemTemplateCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemTemplateCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemTemplateCreate(
        defaultDescription: mapValueOfType<String>(json, r'defaultDescription'),
        defaultInsured: mapValueOfType<bool>(json, r'defaultInsured'),
        defaultLifetimeWarranty: mapValueOfType<bool>(json, r'defaultLifetimeWarranty'),
        defaultLocationId: mapValueOfType<String>(json, r'defaultLocationId'),
        defaultManufacturer: mapValueOfType<String>(json, r'defaultManufacturer'),
        defaultModelNumber: mapValueOfType<String>(json, r'defaultModelNumber'),
        defaultName: mapValueOfType<String>(json, r'defaultName'),
        defaultQuantity: mapValueOfType<int>(json, r'defaultQuantity'),
        defaultTagIds: json[r'defaultTagIds'] is Iterable
            ? (json[r'defaultTagIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        defaultWarrantyDetails: mapValueOfType<String>(json, r'defaultWarrantyDetails'),
        description: mapValueOfType<String>(json, r'description'),
        fields: RepoTemplateField.listFromJson(json[r'fields']),
        includePurchaseFields: mapValueOfType<bool>(json, r'includePurchaseFields'),
        includeSoldFields: mapValueOfType<bool>(json, r'includeSoldFields'),
        includeWarrantyFields: mapValueOfType<bool>(json, r'includeWarrantyFields'),
        name: mapValueOfType<String>(json, r'name')!,
        notes: mapValueOfType<String>(json, r'notes'),
      );
    }
    return null;
  }

  static List<RepoItemTemplateCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemTemplateCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemTemplateCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemTemplateCreate> mapFromJson(dynamic json) {
    final map = <String, RepoItemTemplateCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemTemplateCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemTemplateCreate-objects as value to a dart map
  static Map<String, List<RepoItemTemplateCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemTemplateCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemTemplateCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

