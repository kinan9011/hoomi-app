//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemOut {
  /// Returns a new [RepoItemOut] instance.
  RepoItemOut({
    this.archived,
    this.assetId,
    this.attachments = const [],
    this.condition,
    this.createdAt,
    this.description,
    this.fields = const [],
    this.id,
    this.imageId,
    this.insuranceEndDate,
    this.insuranceNotes,
    this.insurancePolicyNumber,
    this.insuranceProvider,
    this.insuranceStartDate,
    this.insuranceValue,
    this.insured,
    this.itemType,
    this.lifetimeWarranty,
    this.location,
    this.lowStockThreshold,
    this.manufacturer,
    this.modelNumber,
    this.name,
    this.notes,
    this.parent,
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
    this.tags = const [],
    this.thumbnailId,
    this.updatedAt,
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

  List<RepoItemAttachment> attachments;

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
  String? createdAt;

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

  String? imageId;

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

  /// Insurance (detail fields beyond what's in ItemSummary)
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

  RepoItemOutLocation? location;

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// Extras
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  RepoItemOutParent? parent;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchaseFrom;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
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

  List<RepoTagSummary> tags;

  String? thumbnailId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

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
  bool operator ==(Object other) => identical(this, other) || other is RepoItemOut &&
    other.archived == archived &&
    other.assetId == assetId &&
    _deepEquality.equals(other.attachments, attachments) &&
    other.condition == condition &&
    other.createdAt == createdAt &&
    other.description == description &&
    _deepEquality.equals(other.fields, fields) &&
    other.id == id &&
    other.imageId == imageId &&
    other.insuranceEndDate == insuranceEndDate &&
    other.insuranceNotes == insuranceNotes &&
    other.insurancePolicyNumber == insurancePolicyNumber &&
    other.insuranceProvider == insuranceProvider &&
    other.insuranceStartDate == insuranceStartDate &&
    other.insuranceValue == insuranceValue &&
    other.insured == insured &&
    other.itemType == itemType &&
    other.lifetimeWarranty == lifetimeWarranty &&
    other.location == location &&
    other.lowStockThreshold == lowStockThreshold &&
    other.manufacturer == manufacturer &&
    other.modelNumber == modelNumber &&
    other.name == name &&
    other.notes == notes &&
    other.parent == parent &&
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
    _deepEquality.equals(other.tags, tags) &&
    other.thumbnailId == thumbnailId &&
    other.updatedAt == updatedAt &&
    other.warrantyDetails == warrantyDetails &&
    other.warrantyExpires == warrantyExpires;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archived == null ? 0 : archived!.hashCode) +
    (assetId == null ? 0 : assetId!.hashCode) +
    (attachments.hashCode) +
    (condition == null ? 0 : condition!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (fields.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (imageId == null ? 0 : imageId!.hashCode) +
    (insuranceEndDate == null ? 0 : insuranceEndDate!.hashCode) +
    (insuranceNotes == null ? 0 : insuranceNotes!.hashCode) +
    (insurancePolicyNumber == null ? 0 : insurancePolicyNumber!.hashCode) +
    (insuranceProvider == null ? 0 : insuranceProvider!.hashCode) +
    (insuranceStartDate == null ? 0 : insuranceStartDate!.hashCode) +
    (insuranceValue == null ? 0 : insuranceValue!.hashCode) +
    (insured == null ? 0 : insured!.hashCode) +
    (itemType == null ? 0 : itemType!.hashCode) +
    (lifetimeWarranty == null ? 0 : lifetimeWarranty!.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (lowStockThreshold == null ? 0 : lowStockThreshold!.hashCode) +
    (manufacturer == null ? 0 : manufacturer!.hashCode) +
    (modelNumber == null ? 0 : modelNumber!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (parent == null ? 0 : parent!.hashCode) +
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
    (tags.hashCode) +
    (thumbnailId == null ? 0 : thumbnailId!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (warrantyDetails == null ? 0 : warrantyDetails!.hashCode) +
    (warrantyExpires == null ? 0 : warrantyExpires!.hashCode);

  @override
  String toString() => 'RepoItemOut[archived=$archived, assetId=$assetId, attachments=$attachments, condition=$condition, createdAt=$createdAt, description=$description, fields=$fields, id=$id, imageId=$imageId, insuranceEndDate=$insuranceEndDate, insuranceNotes=$insuranceNotes, insurancePolicyNumber=$insurancePolicyNumber, insuranceProvider=$insuranceProvider, insuranceStartDate=$insuranceStartDate, insuranceValue=$insuranceValue, insured=$insured, itemType=$itemType, lifetimeWarranty=$lifetimeWarranty, location=$location, lowStockThreshold=$lowStockThreshold, manufacturer=$manufacturer, modelNumber=$modelNumber, name=$name, notes=$notes, parent=$parent, purchaseFrom=$purchaseFrom, purchasePrice=$purchasePrice, purchaseTime=$purchaseTime, quantity=$quantity, serialNumber=$serialNumber, soldNotes=$soldNotes, soldPrice=$soldPrice, soldTime=$soldTime, soldTo=$soldTo, syncChildItemsLocations=$syncChildItemsLocations, tags=$tags, thumbnailId=$thumbnailId, updatedAt=$updatedAt, warrantyDetails=$warrantyDetails, warrantyExpires=$warrantyExpires]';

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
      json[r'attachments'] = this.attachments;
    if (this.condition != null) {
      json[r'condition'] = this.condition;
    } else {
      json[r'condition'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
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
    if (this.imageId != null) {
      json[r'imageId'] = this.imageId;
    } else {
      json[r'imageId'] = null;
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
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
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
    if (this.parent != null) {
      json[r'parent'] = this.parent;
    } else {
      json[r'parent'] = null;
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
      json[r'tags'] = this.tags;
    if (this.thumbnailId != null) {
      json[r'thumbnailId'] = this.thumbnailId;
    } else {
      json[r'thumbnailId'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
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

  /// Returns a new [RepoItemOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemOut(
        archived: mapValueOfType<bool>(json, r'archived'),
        assetId: mapValueOfType<String>(json, r'assetId'),
        attachments: RepoItemAttachment.listFromJson(json[r'attachments']),
        condition: mapValueOfType<String>(json, r'condition'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        description: mapValueOfType<String>(json, r'description'),
        fields: RepoItemField.listFromJson(json[r'fields']),
        id: mapValueOfType<String>(json, r'id'),
        imageId: mapValueOfType<String>(json, r'imageId'),
        insuranceEndDate: mapValueOfType<String>(json, r'insuranceEndDate'),
        insuranceNotes: mapValueOfType<String>(json, r'insuranceNotes'),
        insurancePolicyNumber: mapValueOfType<String>(json, r'insurancePolicyNumber'),
        insuranceProvider: mapValueOfType<String>(json, r'insuranceProvider'),
        insuranceStartDate: mapValueOfType<String>(json, r'insuranceStartDate'),
        insuranceValue: num.parse('${json[r'insuranceValue']}'),
        insured: mapValueOfType<bool>(json, r'insured'),
        itemType: mapValueOfType<String>(json, r'itemType'),
        lifetimeWarranty: mapValueOfType<bool>(json, r'lifetimeWarranty'),
        location: RepoItemOutLocation.fromJson(json[r'location']),
        lowStockThreshold: mapValueOfType<int>(json, r'lowStockThreshold'),
        manufacturer: mapValueOfType<String>(json, r'manufacturer'),
        modelNumber: mapValueOfType<String>(json, r'modelNumber'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        parent: RepoItemOutParent.fromJson(json[r'parent']),
        purchaseFrom: mapValueOfType<String>(json, r'purchaseFrom'),
        purchasePrice: num.parse('${json[r'purchasePrice']}'),
        purchaseTime: mapValueOfType<String>(json, r'purchaseTime'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        serialNumber: mapValueOfType<String>(json, r'serialNumber'),
        soldNotes: mapValueOfType<String>(json, r'soldNotes'),
        soldPrice: num.parse('${json[r'soldPrice']}'),
        soldTime: mapValueOfType<String>(json, r'soldTime'),
        soldTo: mapValueOfType<String>(json, r'soldTo'),
        syncChildItemsLocations: mapValueOfType<bool>(json, r'syncChildItemsLocations'),
        tags: RepoTagSummary.listFromJson(json[r'tags']),
        thumbnailId: mapValueOfType<String>(json, r'thumbnailId'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
        warrantyDetails: mapValueOfType<String>(json, r'warrantyDetails'),
        warrantyExpires: mapValueOfType<String>(json, r'warrantyExpires'),
      );
    }
    return null;
  }

  static List<RepoItemOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemOut> mapFromJson(dynamic json) {
    final map = <String, RepoItemOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemOut-objects as value to a dart map
  static Map<String, List<RepoItemOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

