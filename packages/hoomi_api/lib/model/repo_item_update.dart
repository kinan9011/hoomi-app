//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemUpdate {
  /// Returns a new [RepoItemUpdate] instance.
  RepoItemUpdate({
    this.archived,
    this.assetId,
    this.condition,
    this.description,
    this.fields = const [],
    this.id,
    this.insuranceEndDate,
    this.insuranceNotes,
    this.insurancePolicyNumber,
    this.insuranceProvider,
    this.insuranceStartDate,
    this.insuranceValue,
    this.insured,
    this.itemType,
    this.lifetimeWarranty,
    this.locationId,
    this.lowStockThreshold,
    this.manufacturer,
    this.modelNumber,
    required this.name,
    this.notes,
    this.parentId,
    this.purchaseFrom,
    this.purchasePrice,
    this.purchaseTime,
    this.quantity,
    this.serialNumber,
    this.soldNotes,
    this.soldPrice,
    this.soldTime,
    this.soldTo,
    this.syncChildItemsLocations,
    this.tagIds = const [],
    this.warrantyDetails,
    this.warrantyExpires,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? archived;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? assetId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? condition;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  List<RepoItemField> fields;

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
  String? insuranceEndDate;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceNotes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insurancePolicyNumber;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceProvider;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceStartDate;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? insuranceValue;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? insured;

  /// Classification
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemType;

  /// Warranty
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? lifetimeWarranty;

  /// Edges
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? locationId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? lowStockThreshold;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? manufacturer;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? modelNumber;

  String name;

  /// Extras
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  String? parentId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchaseFrom;

  num? purchasePrice;

  /// Purchase
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchaseTime;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// Identifications
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? serialNumber;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldNotes;

  num? soldPrice;

  /// Sold
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldTime;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldTo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? syncChildItemsLocations;

  List<String> tagIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? warrantyDetails;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? warrantyExpires;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemUpdate &&
    other.archived == archived &&
    other.assetId == assetId &&
    other.condition == condition &&
    other.description == description &&
    _deepEquality.equals(other.fields, fields) &&
    other.id == id &&
    other.insuranceEndDate == insuranceEndDate &&
    other.insuranceNotes == insuranceNotes &&
    other.insurancePolicyNumber == insurancePolicyNumber &&
    other.insuranceProvider == insuranceProvider &&
    other.insuranceStartDate == insuranceStartDate &&
    other.insuranceValue == insuranceValue &&
    other.insured == insured &&
    other.itemType == itemType &&
    other.lifetimeWarranty == lifetimeWarranty &&
    other.locationId == locationId &&
    other.lowStockThreshold == lowStockThreshold &&
    other.manufacturer == manufacturer &&
    other.modelNumber == modelNumber &&
    other.name == name &&
    other.notes == notes &&
    other.parentId == parentId &&
    other.purchaseFrom == purchaseFrom &&
    other.purchasePrice == purchasePrice &&
    other.purchaseTime == purchaseTime &&
    other.quantity == quantity &&
    other.serialNumber == serialNumber &&
    other.soldNotes == soldNotes &&
    other.soldPrice == soldPrice &&
    other.soldTime == soldTime &&
    other.soldTo == soldTo &&
    other.syncChildItemsLocations == syncChildItemsLocations &&
    _deepEquality.equals(other.tagIds, tagIds) &&
    other.warrantyDetails == warrantyDetails &&
    other.warrantyExpires == warrantyExpires;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archived == null ? 0 : archived!.hashCode) +
    (assetId == null ? 0 : assetId!.hashCode) +
    (condition == null ? 0 : condition!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (fields.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (insuranceEndDate == null ? 0 : insuranceEndDate!.hashCode) +
    (insuranceNotes == null ? 0 : insuranceNotes!.hashCode) +
    (insurancePolicyNumber == null ? 0 : insurancePolicyNumber!.hashCode) +
    (insuranceProvider == null ? 0 : insuranceProvider!.hashCode) +
    (insuranceStartDate == null ? 0 : insuranceStartDate!.hashCode) +
    (insuranceValue == null ? 0 : insuranceValue!.hashCode) +
    (insured == null ? 0 : insured!.hashCode) +
    (itemType == null ? 0 : itemType!.hashCode) +
    (lifetimeWarranty == null ? 0 : lifetimeWarranty!.hashCode) +
    (locationId == null ? 0 : locationId!.hashCode) +
    (lowStockThreshold == null ? 0 : lowStockThreshold!.hashCode) +
    (manufacturer == null ? 0 : manufacturer!.hashCode) +
    (modelNumber == null ? 0 : modelNumber!.hashCode) +
    (name.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (parentId == null ? 0 : parentId!.hashCode) +
    (purchaseFrom == null ? 0 : purchaseFrom!.hashCode) +
    (purchasePrice == null ? 0 : purchasePrice!.hashCode) +
    (purchaseTime == null ? 0 : purchaseTime!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (serialNumber == null ? 0 : serialNumber!.hashCode) +
    (soldNotes == null ? 0 : soldNotes!.hashCode) +
    (soldPrice == null ? 0 : soldPrice!.hashCode) +
    (soldTime == null ? 0 : soldTime!.hashCode) +
    (soldTo == null ? 0 : soldTo!.hashCode) +
    (syncChildItemsLocations == null ? 0 : syncChildItemsLocations!.hashCode) +
    (tagIds.hashCode) +
    (warrantyDetails == null ? 0 : warrantyDetails!.hashCode) +
    (warrantyExpires == null ? 0 : warrantyExpires!.hashCode);

  @override
  String toString() => 'RepoItemUpdate[archived=$archived, assetId=$assetId, condition=$condition, description=$description, fields=$fields, id=$id, insuranceEndDate=$insuranceEndDate, insuranceNotes=$insuranceNotes, insurancePolicyNumber=$insurancePolicyNumber, insuranceProvider=$insuranceProvider, insuranceStartDate=$insuranceStartDate, insuranceValue=$insuranceValue, insured=$insured, itemType=$itemType, lifetimeWarranty=$lifetimeWarranty, locationId=$locationId, lowStockThreshold=$lowStockThreshold, manufacturer=$manufacturer, modelNumber=$modelNumber, name=$name, notes=$notes, parentId=$parentId, purchaseFrom=$purchaseFrom, purchasePrice=$purchasePrice, purchaseTime=$purchaseTime, quantity=$quantity, serialNumber=$serialNumber, soldNotes=$soldNotes, soldPrice=$soldPrice, soldTime=$soldTime, soldTo=$soldTo, syncChildItemsLocations=$syncChildItemsLocations, tagIds=$tagIds, warrantyDetails=$warrantyDetails, warrantyExpires=$warrantyExpires]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.archived != null) {
      json[r'archived'] = this.archived;
    } else {
      json[r'archived'] = null;
    }
    if (this.assetId != null) {
      json[r'assetId'] = this.assetId;
    } else {
      json[r'assetId'] = null;
    }
    if (this.condition != null) {
      json[r'condition'] = this.condition;
    } else {
      json[r'condition'] = null;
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
    if (this.insuranceEndDate != null) {
      json[r'insuranceEndDate'] = this.insuranceEndDate;
    } else {
      json[r'insuranceEndDate'] = null;
    }
    if (this.insuranceNotes != null) {
      json[r'insuranceNotes'] = this.insuranceNotes;
    } else {
      json[r'insuranceNotes'] = null;
    }
    if (this.insurancePolicyNumber != null) {
      json[r'insurancePolicyNumber'] = this.insurancePolicyNumber;
    } else {
      json[r'insurancePolicyNumber'] = null;
    }
    if (this.insuranceProvider != null) {
      json[r'insuranceProvider'] = this.insuranceProvider;
    } else {
      json[r'insuranceProvider'] = null;
    }
    if (this.insuranceStartDate != null) {
      json[r'insuranceStartDate'] = this.insuranceStartDate;
    } else {
      json[r'insuranceStartDate'] = null;
    }
    if (this.insuranceValue != null) {
      json[r'insuranceValue'] = this.insuranceValue;
    } else {
      json[r'insuranceValue'] = null;
    }
    if (this.insured != null) {
      json[r'insured'] = this.insured;
    } else {
      json[r'insured'] = null;
    }
    if (this.itemType != null) {
      json[r'itemType'] = this.itemType;
    } else {
      json[r'itemType'] = null;
    }
    if (this.lifetimeWarranty != null) {
      json[r'lifetimeWarranty'] = this.lifetimeWarranty;
    } else {
      json[r'lifetimeWarranty'] = null;
    }
    if (this.locationId != null) {
      json[r'locationId'] = this.locationId;
    } else {
      json[r'locationId'] = null;
    }
    if (this.lowStockThreshold != null) {
      json[r'lowStockThreshold'] = this.lowStockThreshold;
    } else {
      json[r'lowStockThreshold'] = null;
    }
    if (this.manufacturer != null) {
      json[r'manufacturer'] = this.manufacturer;
    } else {
      json[r'manufacturer'] = null;
    }
    if (this.modelNumber != null) {
      json[r'modelNumber'] = this.modelNumber;
    } else {
      json[r'modelNumber'] = null;
    }
      json[r'name'] = this.name;
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.parentId != null) {
      json[r'parentId'] = this.parentId;
    } else {
      json[r'parentId'] = null;
    }
    if (this.purchaseFrom != null) {
      json[r'purchaseFrom'] = this.purchaseFrom;
    } else {
      json[r'purchaseFrom'] = null;
    }
    if (this.purchasePrice != null) {
      json[r'purchasePrice'] = this.purchasePrice;
    } else {
      json[r'purchasePrice'] = null;
    }
    if (this.purchaseTime != null) {
      json[r'purchaseTime'] = this.purchaseTime;
    } else {
      json[r'purchaseTime'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.serialNumber != null) {
      json[r'serialNumber'] = this.serialNumber;
    } else {
      json[r'serialNumber'] = null;
    }
    if (this.soldNotes != null) {
      json[r'soldNotes'] = this.soldNotes;
    } else {
      json[r'soldNotes'] = null;
    }
    if (this.soldPrice != null) {
      json[r'soldPrice'] = this.soldPrice;
    } else {
      json[r'soldPrice'] = null;
    }
    if (this.soldTime != null) {
      json[r'soldTime'] = this.soldTime;
    } else {
      json[r'soldTime'] = null;
    }
    if (this.soldTo != null) {
      json[r'soldTo'] = this.soldTo;
    } else {
      json[r'soldTo'] = null;
    }
    if (this.syncChildItemsLocations != null) {
      json[r'syncChildItemsLocations'] = this.syncChildItemsLocations;
    } else {
      json[r'syncChildItemsLocations'] = null;
    }
      json[r'tagIds'] = this.tagIds;
    if (this.warrantyDetails != null) {
      json[r'warrantyDetails'] = this.warrantyDetails;
    } else {
      json[r'warrantyDetails'] = null;
    }
    if (this.warrantyExpires != null) {
      json[r'warrantyExpires'] = this.warrantyExpires;
    } else {
      json[r'warrantyExpires'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemUpdate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemUpdate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemUpdate(
        archived: mapValueOfType<bool>(json, r'archived'),
        assetId: mapValueOfType<String>(json, r'assetId'),
        condition: mapValueOfType<String>(json, r'condition'),
        description: mapValueOfType<String>(json, r'description'),
        fields: RepoItemField.listFromJson(json[r'fields']),
        id: mapValueOfType<String>(json, r'id'),
        insuranceEndDate: mapValueOfType<String>(json, r'insuranceEndDate'),
        insuranceNotes: mapValueOfType<String>(json, r'insuranceNotes'),
        insurancePolicyNumber: mapValueOfType<String>(json, r'insurancePolicyNumber'),
        insuranceProvider: mapValueOfType<String>(json, r'insuranceProvider'),
        insuranceStartDate: mapValueOfType<String>(json, r'insuranceStartDate'),
        insuranceValue: num.parse('${json[r'insuranceValue']}'),
        insured: mapValueOfType<bool>(json, r'insured'),
        itemType: mapValueOfType<String>(json, r'itemType'),
        lifetimeWarranty: mapValueOfType<bool>(json, r'lifetimeWarranty'),
        locationId: mapValueOfType<String>(json, r'locationId'),
        lowStockThreshold: mapValueOfType<int>(json, r'lowStockThreshold'),
        manufacturer: mapValueOfType<String>(json, r'manufacturer'),
        modelNumber: mapValueOfType<String>(json, r'modelNumber'),
        name: mapValueOfType<String>(json, r'name')!,
        notes: mapValueOfType<String>(json, r'notes'),
        parentId: mapValueOfType<String>(json, r'parentId'),
        purchaseFrom: mapValueOfType<String>(json, r'purchaseFrom'),
        purchasePrice: json[r'purchasePrice'] == null
            ? null
            : num.parse('${json[r'purchasePrice']}'),
        purchaseTime: mapValueOfType<String>(json, r'purchaseTime'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        serialNumber: mapValueOfType<String>(json, r'serialNumber'),
        soldNotes: mapValueOfType<String>(json, r'soldNotes'),
        soldPrice: json[r'soldPrice'] == null
            ? null
            : num.parse('${json[r'soldPrice']}'),
        soldTime: mapValueOfType<String>(json, r'soldTime'),
        soldTo: mapValueOfType<String>(json, r'soldTo'),
        syncChildItemsLocations: mapValueOfType<bool>(json, r'syncChildItemsLocations'),
        tagIds: json[r'tagIds'] is Iterable
            ? (json[r'tagIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        warrantyDetails: mapValueOfType<String>(json, r'warrantyDetails'),
        warrantyExpires: mapValueOfType<String>(json, r'warrantyExpires'),
      );
    }
    return null;
  }

  static List<RepoItemUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemUpdate> mapFromJson(dynamic json) {
    final map = <String, RepoItemUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemUpdate-objects as value to a dart map
  static Map<String, List<RepoItemUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

