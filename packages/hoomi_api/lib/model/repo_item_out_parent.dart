//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemOutParent {
  /// Returns a new [RepoItemOutParent] instance.
  RepoItemOutParent({
    this.archived,
    this.assetId,
    this.condition,
    this.createdAt,
    this.description,
    this.id,
    this.imageId,
    this.insurancePolicyNumber,
    this.insuranceProvider,
    this.insuranceValue,
    this.insured,
    this.itemType,
    this.location,
    this.lowStockThreshold,
    this.name,
    this.purchasePrice,
    this.quantity,
    this.soldTime,
    this.tags = const [],
    this.thumbnailId,
    this.updatedAt,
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
  String? createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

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
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? purchasePrice;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// Sale details
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? soldTime;

  List<RepoTagSummary> tags;

  String? thumbnailId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemOutParent &&
    other.archived == archived &&
    other.assetId == assetId &&
    other.condition == condition &&
    other.createdAt == createdAt &&
    other.description == description &&
    other.id == id &&
    other.imageId == imageId &&
    other.insurancePolicyNumber == insurancePolicyNumber &&
    other.insuranceProvider == insuranceProvider &&
    other.insuranceValue == insuranceValue &&
    other.insured == insured &&
    other.itemType == itemType &&
    other.location == location &&
    other.lowStockThreshold == lowStockThreshold &&
    other.name == name &&
    other.purchasePrice == purchasePrice &&
    other.quantity == quantity &&
    other.soldTime == soldTime &&
    _deepEquality.equals(other.tags, tags) &&
    other.thumbnailId == thumbnailId &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (archived == null ? 0 : archived!.hashCode) +
    (assetId == null ? 0 : assetId!.hashCode) +
    (condition == null ? 0 : condition!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (imageId == null ? 0 : imageId!.hashCode) +
    (insurancePolicyNumber == null ? 0 : insurancePolicyNumber!.hashCode) +
    (insuranceProvider == null ? 0 : insuranceProvider!.hashCode) +
    (insuranceValue == null ? 0 : insuranceValue!.hashCode) +
    (insured == null ? 0 : insured!.hashCode) +
    (itemType == null ? 0 : itemType!.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (lowStockThreshold == null ? 0 : lowStockThreshold!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (purchasePrice == null ? 0 : purchasePrice!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (soldTime == null ? 0 : soldTime!.hashCode) +
    (tags.hashCode) +
    (thumbnailId == null ? 0 : thumbnailId!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoItemOutParent[archived=$archived, assetId=$assetId, condition=$condition, createdAt=$createdAt, description=$description, id=$id, imageId=$imageId, insurancePolicyNumber=$insurancePolicyNumber, insuranceProvider=$insuranceProvider, insuranceValue=$insuranceValue, insured=$insured, itemType=$itemType, location=$location, lowStockThreshold=$lowStockThreshold, name=$name, purchasePrice=$purchasePrice, quantity=$quantity, soldTime=$soldTime, tags=$tags, thumbnailId=$thumbnailId, updatedAt=$updatedAt]';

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
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.purchasePrice != null) {
      json[r'purchasePrice'] = this.purchasePrice;
    } else {
      json[r'purchasePrice'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.soldTime != null) {
      json[r'soldTime'] = this.soldTime;
    } else {
      json[r'soldTime'] = null;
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
    return json;
  }

  /// Returns a new [RepoItemOutParent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemOutParent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemOutParent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemOutParent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemOutParent(
        archived: mapValueOfType<bool>(json, r'archived'),
        assetId: mapValueOfType<String>(json, r'assetId'),
        condition: mapValueOfType<String>(json, r'condition'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id'),
        imageId: mapValueOfType<String>(json, r'imageId'),
        insurancePolicyNumber: mapValueOfType<String>(json, r'insurancePolicyNumber'),
        insuranceProvider: mapValueOfType<String>(json, r'insuranceProvider'),
        insuranceValue: num.parse('${json[r'insuranceValue']}'),
        insured: mapValueOfType<bool>(json, r'insured'),
        itemType: mapValueOfType<String>(json, r'itemType'),
        location: RepoItemOutLocation.fromJson(json[r'location']),
        lowStockThreshold: mapValueOfType<int>(json, r'lowStockThreshold'),
        name: mapValueOfType<String>(json, r'name'),
        purchasePrice: num.parse('${json[r'purchasePrice']}'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        soldTime: mapValueOfType<String>(json, r'soldTime'),
        tags: RepoTagSummary.listFromJson(json[r'tags']),
        thumbnailId: mapValueOfType<String>(json, r'thumbnailId'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoItemOutParent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemOutParent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemOutParent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemOutParent> mapFromJson(dynamic json) {
    final map = <String, RepoItemOutParent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemOutParent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemOutParent-objects as value to a dart map
  static Map<String, List<RepoItemOutParent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemOutParent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemOutParent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

