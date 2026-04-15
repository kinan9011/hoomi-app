//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoLendingRecordOut {
  /// Returns a new [RepoLendingRecordOut] instance.
  RepoLendingRecordOut({
    this.borrowerName,
    this.createdAt,
    this.expectedReturnDate,
    this.id,
    this.itemId,
    this.lentDate,
    this.notes,
    this.returnedDate,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? borrowerName;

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
  String? expectedReturnDate;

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
  String? itemId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lentDate;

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
  String? returnedDate;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoLendingRecordOut &&
    other.borrowerName == borrowerName &&
    other.createdAt == createdAt &&
    other.expectedReturnDate == expectedReturnDate &&
    other.id == id &&
    other.itemId == itemId &&
    other.lentDate == lentDate &&
    other.notes == notes &&
    other.returnedDate == returnedDate;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (borrowerName == null ? 0 : borrowerName!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (expectedReturnDate == null ? 0 : expectedReturnDate!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (lentDate == null ? 0 : lentDate!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (returnedDate == null ? 0 : returnedDate!.hashCode);

  @override
  String toString() => 'RepoLendingRecordOut[borrowerName=$borrowerName, createdAt=$createdAt, expectedReturnDate=$expectedReturnDate, id=$id, itemId=$itemId, lentDate=$lentDate, notes=$notes, returnedDate=$returnedDate]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.borrowerName != null) {
      json[r'borrowerName'] = this.borrowerName;
    } else {
      json[r'borrowerName'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.expectedReturnDate != null) {
      json[r'expectedReturnDate'] = this.expectedReturnDate;
    } else {
      json[r'expectedReturnDate'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.itemId != null) {
      json[r'itemId'] = this.itemId;
    } else {
      json[r'itemId'] = null;
    }
    if (this.lentDate != null) {
      json[r'lentDate'] = this.lentDate;
    } else {
      json[r'lentDate'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.returnedDate != null) {
      json[r'returnedDate'] = this.returnedDate;
    } else {
      json[r'returnedDate'] = null;
    }
    return json;
  }

  /// Returns a new [RepoLendingRecordOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoLendingRecordOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoLendingRecordOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoLendingRecordOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoLendingRecordOut(
        borrowerName: mapValueOfType<String>(json, r'borrowerName'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        expectedReturnDate: mapValueOfType<String>(json, r'expectedReturnDate'),
        id: mapValueOfType<String>(json, r'id'),
        itemId: mapValueOfType<String>(json, r'itemId'),
        lentDate: mapValueOfType<String>(json, r'lentDate'),
        notes: mapValueOfType<String>(json, r'notes'),
        returnedDate: mapValueOfType<String>(json, r'returnedDate'),
      );
    }
    return null;
  }

  static List<RepoLendingRecordOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoLendingRecordOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoLendingRecordOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoLendingRecordOut> mapFromJson(dynamic json) {
    final map = <String, RepoLendingRecordOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoLendingRecordOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoLendingRecordOut-objects as value to a dart map
  static Map<String, List<RepoLendingRecordOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoLendingRecordOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoLendingRecordOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

