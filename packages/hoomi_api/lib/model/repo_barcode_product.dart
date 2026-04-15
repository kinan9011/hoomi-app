//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoBarcodeProduct {
  /// Returns a new [RepoBarcodeProduct] instance.
  RepoBarcodeProduct({
    this.barcode,
    this.imageBase64,
    this.imageURL,
    this.item,
    this.manufacturer,
    this.modelNumber,
    this.notes,
    this.searchEngineName,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? barcode;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? imageBase64;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? imageURL;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoItemCreate? item;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? manufacturer;

  /// Identifications
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? modelNumber;

  /// Extras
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
  String? searchEngineName;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoBarcodeProduct &&
    other.barcode == barcode &&
    other.imageBase64 == imageBase64 &&
    other.imageURL == imageURL &&
    other.item == item &&
    other.manufacturer == manufacturer &&
    other.modelNumber == modelNumber &&
    other.notes == notes &&
    other.searchEngineName == searchEngineName;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (barcode == null ? 0 : barcode!.hashCode) +
    (imageBase64 == null ? 0 : imageBase64!.hashCode) +
    (imageURL == null ? 0 : imageURL!.hashCode) +
    (item == null ? 0 : item!.hashCode) +
    (manufacturer == null ? 0 : manufacturer!.hashCode) +
    (modelNumber == null ? 0 : modelNumber!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (searchEngineName == null ? 0 : searchEngineName!.hashCode);

  @override
  String toString() => 'RepoBarcodeProduct[barcode=$barcode, imageBase64=$imageBase64, imageURL=$imageURL, item=$item, manufacturer=$manufacturer, modelNumber=$modelNumber, notes=$notes, searchEngineName=$searchEngineName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.barcode != null) {
      json[r'barcode'] = this.barcode;
    } else {
      json[r'barcode'] = null;
    }
    if (this.imageBase64 != null) {
      json[r'imageBase64'] = this.imageBase64;
    } else {
      json[r'imageBase64'] = null;
    }
    if (this.imageURL != null) {
      json[r'imageURL'] = this.imageURL;
    } else {
      json[r'imageURL'] = null;
    }
    if (this.item != null) {
      json[r'item'] = this.item;
    } else {
      json[r'item'] = null;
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
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.searchEngineName != null) {
      json[r'search_engine_name'] = this.searchEngineName;
    } else {
      json[r'search_engine_name'] = null;
    }
    return json;
  }

  /// Returns a new [RepoBarcodeProduct] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoBarcodeProduct? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoBarcodeProduct[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoBarcodeProduct[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoBarcodeProduct(
        barcode: mapValueOfType<String>(json, r'barcode'),
        imageBase64: mapValueOfType<String>(json, r'imageBase64'),
        imageURL: mapValueOfType<String>(json, r'imageURL'),
        item: RepoItemCreate.fromJson(json[r'item']),
        manufacturer: mapValueOfType<String>(json, r'manufacturer'),
        modelNumber: mapValueOfType<String>(json, r'modelNumber'),
        notes: mapValueOfType<String>(json, r'notes'),
        searchEngineName: mapValueOfType<String>(json, r'search_engine_name'),
      );
    }
    return null;
  }

  static List<RepoBarcodeProduct> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoBarcodeProduct>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoBarcodeProduct.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoBarcodeProduct> mapFromJson(dynamic json) {
    final map = <String, RepoBarcodeProduct>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoBarcodeProduct.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoBarcodeProduct-objects as value to a dart map
  static Map<String, List<RepoBarcodeProduct>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoBarcodeProduct>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoBarcodeProduct.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

