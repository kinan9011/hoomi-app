//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntLendingRecord {
  /// Returns a new [EntLendingRecord] instance.
  EntLendingRecord({
    this.borrowerName,
    this.createdAt,
    this.edges,
    this.expectedReturnDate,
    this.id,
    this.itemId,
    this.lentDate,
    this.notes,
    this.returnedDate,
    this.updatedAt,
  });

  /// BorrowerName holds the value of the \"borrower_name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? borrowerName;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the LendingRecordQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntLendingRecordEdges? edges;

  /// ExpectedReturnDate holds the value of the \"expected_return_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expectedReturnDate;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// ItemID holds the value of the \"item_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemId;

  /// LentDate holds the value of the \"lent_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lentDate;

  /// Notes holds the value of the \"notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// ReturnedDate holds the value of the \"returned_date\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? returnedDate;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntLendingRecord &&
    other.borrowerName == borrowerName &&
    other.createdAt == createdAt &&
    other.edges == edges &&
    other.expectedReturnDate == expectedReturnDate &&
    other.id == id &&
    other.itemId == itemId &&
    other.lentDate == lentDate &&
    other.notes == notes &&
    other.returnedDate == returnedDate &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (borrowerName == null ? 0 : borrowerName!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (expectedReturnDate == null ? 0 : expectedReturnDate!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (lentDate == null ? 0 : lentDate!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (returnedDate == null ? 0 : returnedDate!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntLendingRecord[borrowerName=$borrowerName, createdAt=$createdAt, edges=$edges, expectedReturnDate=$expectedReturnDate, id=$id, itemId=$itemId, lentDate=$lentDate, notes=$notes, returnedDate=$returnedDate, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.borrowerName != null) {
      json[r'borrower_name'] = this.borrowerName;
    } else {
      json[r'borrower_name'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.expectedReturnDate != null) {
      json[r'expected_return_date'] = this.expectedReturnDate;
    } else {
      json[r'expected_return_date'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.itemId != null) {
      json[r'item_id'] = this.itemId;
    } else {
      json[r'item_id'] = null;
    }
    if (this.lentDate != null) {
      json[r'lent_date'] = this.lentDate;
    } else {
      json[r'lent_date'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.returnedDate != null) {
      json[r'returned_date'] = this.returnedDate;
    } else {
      json[r'returned_date'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntLendingRecord] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntLendingRecord? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntLendingRecord[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntLendingRecord[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntLendingRecord(
        borrowerName: mapValueOfType<String>(json, r'borrower_name'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        edges: EntLendingRecordEdges.fromJson(json[r'edges']),
        expectedReturnDate: mapValueOfType<String>(json, r'expected_return_date'),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'item_id'),
        lentDate: mapValueOfType<String>(json, r'lent_date'),
        notes: mapValueOfType<String>(json, r'notes'),
        returnedDate: mapValueOfType<String>(json, r'returned_date'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntLendingRecord> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntLendingRecord>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntLendingRecord.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntLendingRecord> mapFromJson(dynamic json) {
    final map = <String, EntLendingRecord>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntLendingRecord.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntLendingRecord-objects as value to a dart map
  static Map<String, List<EntLendingRecord>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntLendingRecord>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntLendingRecord.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

