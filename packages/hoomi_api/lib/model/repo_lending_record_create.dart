//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoLendingRecordCreate {
  /// Returns a new [RepoLendingRecordCreate] instance.
  RepoLendingRecordCreate({
    this.borrowerName,
    this.expectedReturnDate,
    this.itemId,
    this.lentDate,
    this.notes,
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
  String? expectedReturnDate;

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoLendingRecordCreate &&
    other.borrowerName == borrowerName &&
    other.expectedReturnDate == expectedReturnDate &&
    other.itemId == itemId &&
    other.lentDate == lentDate &&
    other.notes == notes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (borrowerName == null ? 0 : borrowerName!.hashCode) +
    (expectedReturnDate == null ? 0 : expectedReturnDate!.hashCode) +
    (itemId == null ? 0 : itemId!.hashCode) +
    (lentDate == null ? 0 : lentDate!.hashCode) +
    (notes == null ? 0 : notes!.hashCode);

  @override
  String toString() => 'RepoLendingRecordCreate[borrowerName=$borrowerName, expectedReturnDate=$expectedReturnDate, itemId=$itemId, lentDate=$lentDate, notes=$notes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.borrowerName != null) {
      json[r'borrowerName'] = this.borrowerName;
    } else {
      json[r'borrowerName'] = null;
    }
    if (this.expectedReturnDate != null) {
      json[r'expectedReturnDate'] = this.expectedReturnDate;
    } else {
      json[r'expectedReturnDate'] = null;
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
    return json;
  }

  /// Returns a new [RepoLendingRecordCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoLendingRecordCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoLendingRecordCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoLendingRecordCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoLendingRecordCreate(
        borrowerName: mapValueOfType<String>(json, r'borrowerName'),
        expectedReturnDate: mapValueOfType<String>(json, r'expectedReturnDate'),
        itemId: mapValueOfType<String>(json, r'itemId'),
        lentDate: mapValueOfType<String>(json, r'lentDate'),
        notes: mapValueOfType<String>(json, r'notes'),
      );
    }
    return null;
  }

  static List<RepoLendingRecordCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoLendingRecordCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoLendingRecordCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoLendingRecordCreate> mapFromJson(dynamic json) {
    final map = <String, RepoLendingRecordCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoLendingRecordCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoLendingRecordCreate-objects as value to a dart map
  static Map<String, List<RepoLendingRecordCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoLendingRecordCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoLendingRecordCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

