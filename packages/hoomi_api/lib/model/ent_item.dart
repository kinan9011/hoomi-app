//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntItem {
  /// Returns a new [EntItem] instance.
  EntItem({
    this.archived,
    this.assetId,
    this.condition,
    this.createdAt,
    this.description,
    this.edges,
    this.id,
    this.importRef,
    this.insuranceEndDate,
    this.insuranceNotes,
    this.insurancePolicyNumber,
    this.insuranceProvider,
    this.insuranceStartDate,
    this.insuranceValue,
    this.insured,
    this.itemType,
    this.lifetimeWarranty,
    this.lowStockThreshold,
    this.manufacturer,
    this.modelNumber,
    this.name,
    this.notes,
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
    this.updatedAt,
    this.warrantyDetails,
    this.warrantyExpires,
  });

  /// Archived holds the value of the \"archived\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? archived;

  /// AssetID holds the value of the \"asset_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? assetId;

  /// Condition holds the value of the \"condition\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ItemCondition? condition;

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

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ItemQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntItemEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ImportRef holds the value of the \"import_ref\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? importRef;

  /// InsuranceEndDate holds the value of the \"insurance_end_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceEndDate;

  /// InsuranceNotes holds the value of the \"insurance_notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceNotes;

  /// InsurancePolicyNumber holds the value of the \"insurance_policy_number\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insurancePolicyNumber;

  /// InsuranceProvider holds the value of the \"insurance_provider\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceProvider;

  /// InsuranceStartDate holds the value of the \"insurance_start_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insuranceStartDate;

  /// InsuranceValue holds the value of the \"insurance_value\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? insuranceValue;

  /// Insured holds the value of the \"insured\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? insured;

  /// ItemType holds the value of the \"item_type\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ItemItemType? itemType;

  /// LifetimeWarranty holds the value of the \"lifetime_warranty\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? lifetimeWarranty;

  /// LowStockThreshold holds the value of the \"low_stock_threshold\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? lowStockThreshold;

  /// Manufacturer holds the value of the \"manufacturer\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? manufacturer;

  /// ModelNumber holds the value of the \"model_number\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? modelNumber;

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

  /// PurchaseFrom holds the value of the \"purchase_from\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchaseFrom;

  /// PurchasePrice holds the value of the \"purchase_price\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? purchasePrice;

  /// PurchaseTime holds the value of the \"purchase_time\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? purchaseTime;

  /// Quantity holds the value of the \"quantity\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// SerialNumber holds the value of the \"serial_number\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? serialNumber;

  /// SoldNotes holds the value of the \"sold_notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldNotes;

  /// SoldPrice holds the value of the \"sold_price\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? soldPrice;

  /// SoldTime holds the value of the \"sold_time\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldTime;

  /// SoldTo holds the value of the \"sold_to\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldTo;

  /// SyncChildItemsLocations holds the value of the \"sync_child_items_locations\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? syncChildItemsLocations;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// WarrantyDetails holds the value of the \"warranty_details\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? warrantyDetails;

  /// WarrantyExpires holds the value of the \"warranty_expires\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? warrantyExpires;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntItem &&
    other.archived == archived &&
    other.assetId == assetId &&
    other.condition == condition &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
    other.importRef == importRef &&
    other.insuranceEndDate == insuranceEndDate &&
    other.insuranceNotes == insuranceNotes &&
    other.insurancePolicyNumber == insurancePolicyNumber &&
    other.insuranceProvider == insuranceProvider &&
    other.insuranceStartDate == insuranceStartDate &&
    other.insuranceValue == insuranceValue &&
    other.insured == insured &&
    other.itemType == itemType &&
    other.lifetimeWarranty == lifetimeWarranty &&
    other.lowStockThreshold == lowStockThreshold &&
    other.manufacturer == manufacturer &&
    other.modelNumber == modelNumber &&
    other.name == name &&
    other.notes == notes &&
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
    other.updatedAt == updatedAt &&
    other.warrantyDetails == warrantyDetails &&
    other.warrantyExpires == warrantyExpires;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archived == null ? 0 : archived!.hashCode) +
    (assetId == null ? 0 : assetId!.hashCode) +
    (condition == null ? 0 : condition!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (importRef == null ? 0 : importRef!.hashCode) +
    (insuranceEndDate == null ? 0 : insuranceEndDate!.hashCode) +
    (insuranceNotes == null ? 0 : insuranceNotes!.hashCode) +
    (insurancePolicyNumber == null ? 0 : insurancePolicyNumber!.hashCode) +
    (insuranceProvider == null ? 0 : insuranceProvider!.hashCode) +
    (insuranceStartDate == null ? 0 : insuranceStartDate!.hashCode) +
    (insuranceValue == null ? 0 : insuranceValue!.hashCode) +
    (insured == null ? 0 : insured!.hashCode) +
    (itemType == null ? 0 : itemType!.hashCode) +
    (lifetimeWarranty == null ? 0 : lifetimeWarranty!.hashCode) +
    (lowStockThreshold == null ? 0 : lowStockThreshold!.hashCode) +
    (manufacturer == null ? 0 : manufacturer!.hashCode) +
    (modelNumber == null ? 0 : modelNumber!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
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
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (warrantyDetails == null ? 0 : warrantyDetails!.hashCode) +
    (warrantyExpires == null ? 0 : warrantyExpires!.hashCode);

  @override
  String toString() => 'EntItem[archived=$archived, assetId=$assetId, condition=$condition, createdAt=$createdAt, description=$description, edges=$edges, id=$id, importRef=$importRef, insuranceEndDate=$insuranceEndDate, insuranceNotes=$insuranceNotes, insurancePolicyNumber=$insurancePolicyNumber, insuranceProvider=$insuranceProvider, insuranceStartDate=$insuranceStartDate, insuranceValue=$insuranceValue, insured=$insured, itemType=$itemType, lifetimeWarranty=$lifetimeWarranty, lowStockThreshold=$lowStockThreshold, manufacturer=$manufacturer, modelNumber=$modelNumber, name=$name, notes=$notes, purchaseFrom=$purchaseFrom, purchasePrice=$purchasePrice, purchaseTime=$purchaseTime, quantity=$quantity, serialNumber=$serialNumber, soldNotes=$soldNotes, soldPrice=$soldPrice, soldTime=$soldTime, soldTo=$soldTo, syncChildItemsLocations=$syncChildItemsLocations, updatedAt=$updatedAt, warrantyDetails=$warrantyDetails, warrantyExpires=$warrantyExpires]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.archived != null) {
      json[r'archived'] = this.archived;
    } else {
      json[r'archived'] = null;
    }
    if (this.assetId != null) {
      json[r'asset_id'] = this.assetId;
    } else {
      json[r'asset_id'] = null;
    }
    if (this.condition != null) {
      json[r'condition'] = this.condition;
    } else {
      json[r'condition'] = null;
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
    if (this.importRef != null) {
      json[r'import_ref'] = this.importRef;
    } else {
      json[r'import_ref'] = null;
    }
    if (this.insuranceEndDate != null) {
      json[r'insurance_end_date'] = this.insuranceEndDate;
    } else {
      json[r'insurance_end_date'] = null;
    }
    if (this.insuranceNotes != null) {
      json[r'insurance_notes'] = this.insuranceNotes;
    } else {
      json[r'insurance_notes'] = null;
    }
    if (this.insurancePolicyNumber != null) {
      json[r'insurance_policy_number'] = this.insurancePolicyNumber;
    } else {
      json[r'insurance_policy_number'] = null;
    }
    if (this.insuranceProvider != null) {
      json[r'insurance_provider'] = this.insuranceProvider;
    } else {
      json[r'insurance_provider'] = null;
    }
    if (this.insuranceStartDate != null) {
      json[r'insurance_start_date'] = this.insuranceStartDate;
    } else {
      json[r'insurance_start_date'] = null;
    }
    if (this.insuranceValue != null) {
      json[r'insurance_value'] = this.insuranceValue;
    } else {
      json[r'insurance_value'] = null;
    }
    if (this.insured != null) {
      json[r'insured'] = this.insured;
    } else {
      json[r'insured'] = null;
    }
    if (this.itemType != null) {
      json[r'item_type'] = this.itemType;
    } else {
      json[r'item_type'] = null;
    }
    if (this.lifetimeWarranty != null) {
      json[r'lifetime_warranty'] = this.lifetimeWarranty;
    } else {
      json[r'lifetime_warranty'] = null;
    }
    if (this.lowStockThreshold != null) {
      json[r'low_stock_threshold'] = this.lowStockThreshold;
    } else {
      json[r'low_stock_threshold'] = null;
    }
    if (this.manufacturer != null) {
      json[r'manufacturer'] = this.manufacturer;
    } else {
      json[r'manufacturer'] = null;
    }
    if (this.modelNumber != null) {
      json[r'model_number'] = this.modelNumber;
    } else {
      json[r'model_number'] = null;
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
    if (this.purchaseFrom != null) {
      json[r'purchase_from'] = this.purchaseFrom;
    } else {
      json[r'purchase_from'] = null;
    }
    if (this.purchasePrice != null) {
      json[r'purchase_price'] = this.purchasePrice;
    } else {
      json[r'purchase_price'] = null;
    }
    if (this.purchaseTime != null) {
      json[r'purchase_time'] = this.purchaseTime;
    } else {
      json[r'purchase_time'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.serialNumber != null) {
      json[r'serial_number'] = this.serialNumber;
    } else {
      json[r'serial_number'] = null;
    }
    if (this.soldNotes != null) {
      json[r'sold_notes'] = this.soldNotes;
    } else {
      json[r'sold_notes'] = null;
    }
    if (this.soldPrice != null) {
      json[r'sold_price'] = this.soldPrice;
    } else {
      json[r'sold_price'] = null;
    }
    if (this.soldTime != null) {
      json[r'sold_time'] = this.soldTime;
    } else {
      json[r'sold_time'] = null;
    }
    if (this.soldTo != null) {
      json[r'sold_to'] = this.soldTo;
    } else {
      json[r'sold_to'] = null;
    }
    if (this.syncChildItemsLocations != null) {
      json[r'sync_child_items_locations'] = this.syncChildItemsLocations;
    } else {
      json[r'sync_child_items_locations'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.warrantyDetails != null) {
      json[r'warranty_details'] = this.warrantyDetails;
    } else {
      json[r'warranty_details'] = null;
    }
    if (this.warrantyExpires != null) {
      json[r'warranty_expires'] = this.warrantyExpires;
    } else {
      json[r'warranty_expires'] = null;
    }
    return json;
  }

  /// Returns a new [EntItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntItem(
        archived: mapValueOfType<bool>(json, r'archived'),
        assetId: mapValueOfType<int>(json, r'asset_id'),
        condition: ItemCondition.fromJson(json[r'condition']),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntItemEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        importRef: mapValueOfType<String>(json, r'import_ref'),
        insuranceEndDate: mapValueOfType<String>(json, r'insurance_end_date'),
        insuranceNotes: mapValueOfType<String>(json, r'insurance_notes'),
        insurancePolicyNumber: mapValueOfType<String>(json, r'insurance_policy_number'),
        insuranceProvider: mapValueOfType<String>(json, r'insurance_provider'),
        insuranceStartDate: mapValueOfType<String>(json, r'insurance_start_date'),
        insuranceValue: num.parse('${json[r'insurance_value']}'),
        insured: mapValueOfType<bool>(json, r'insured'),
        itemType: ItemItemType.fromJson(json[r'item_type']),
        lifetimeWarranty: mapValueOfType<bool>(json, r'lifetime_warranty'),
        lowStockThreshold: mapValueOfType<int>(json, r'low_stock_threshold'),
        manufacturer: mapValueOfType<String>(json, r'manufacturer'),
        modelNumber: mapValueOfType<String>(json, r'model_number'),
        name: mapValueOfType<String>(json, r'name'),
        notes: mapValueOfType<String>(json, r'notes'),
        purchaseFrom: mapValueOfType<String>(json, r'purchase_from'),
        purchasePrice: num.parse('${json[r'purchase_price']}'),
        purchaseTime: mapValueOfType<String>(json, r'purchase_time'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        serialNumber: mapValueOfType<String>(json, r'serial_number'),
        soldNotes: mapValueOfType<String>(json, r'sold_notes'),
        soldPrice: num.parse('${json[r'sold_price']}'),
        soldTime: mapValueOfType<String>(json, r'sold_time'),
        soldTo: mapValueOfType<String>(json, r'sold_to'),
        syncChildItemsLocations: mapValueOfType<bool>(json, r'sync_child_items_locations'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        warrantyDetails: mapValueOfType<String>(json, r'warranty_details'),
        warrantyExpires: mapValueOfType<String>(json, r'warranty_expires'),
      );
    }
    return null;
  }

  static List<EntItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntItem> mapFromJson(dynamic json) {
    final map = <String, EntItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntItem-objects as value to a dart map
  static Map<String, List<EntItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

