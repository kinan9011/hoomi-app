//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ServicesUserUsageSummary {
  /// Returns a new [ServicesUserUsageSummary] instance.
  ServicesUserUsageSummary({
    this.aicallsThisPeriod,
    this.apirequestsThisPeriod,
    this.collectionCount,
    this.storageUsedMB,
  });

  /// AICallsThisPeriod is the number of AI calls made this calendar month.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? aicallsThisPeriod;

  /// APIRequestsThisPeriod is the number of API requests made this calendar month.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? apirequestsThisPeriod;

  /// CollectionCount is the number of collections (groups) the user currently owns.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? collectionCount;

  /// StorageUsedMB is the total storage used by the user in MB. TODO(Phase 12): integrate with attachment repo for accurate storage calculation.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? storageUsedMB;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ServicesUserUsageSummary &&
    other.aicallsThisPeriod == aicallsThisPeriod &&
    other.apirequestsThisPeriod == apirequestsThisPeriod &&
    other.collectionCount == collectionCount &&
    other.storageUsedMB == storageUsedMB;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aicallsThisPeriod == null ? 0 : aicallsThisPeriod!.hashCode) +
    (apirequestsThisPeriod == null ? 0 : apirequestsThisPeriod!.hashCode) +
    (collectionCount == null ? 0 : collectionCount!.hashCode) +
    (storageUsedMB == null ? 0 : storageUsedMB!.hashCode);

  @override
  String toString() => 'ServicesUserUsageSummary[aicallsThisPeriod=$aicallsThisPeriod, apirequestsThisPeriod=$apirequestsThisPeriod, collectionCount=$collectionCount, storageUsedMB=$storageUsedMB]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.aicallsThisPeriod != null) {
      json[r'aicallsThisPeriod'] = this.aicallsThisPeriod;
    } else {
      json[r'aicallsThisPeriod'] = null;
    }
    if (this.apirequestsThisPeriod != null) {
      json[r'apirequestsThisPeriod'] = this.apirequestsThisPeriod;
    } else {
      json[r'apirequestsThisPeriod'] = null;
    }
    if (this.collectionCount != null) {
      json[r'collectionCount'] = this.collectionCount;
    } else {
      json[r'collectionCount'] = null;
    }
    if (this.storageUsedMB != null) {
      json[r'storageUsedMB'] = this.storageUsedMB;
    } else {
      json[r'storageUsedMB'] = null;
    }
    return json;
  }

  /// Returns a new [ServicesUserUsageSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ServicesUserUsageSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ServicesUserUsageSummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ServicesUserUsageSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ServicesUserUsageSummary(
        aicallsThisPeriod: mapValueOfType<int>(json, r'aicallsThisPeriod'),
        apirequestsThisPeriod: mapValueOfType<int>(json, r'apirequestsThisPeriod'),
        collectionCount: mapValueOfType<int>(json, r'collectionCount'),
        storageUsedMB: mapValueOfType<int>(json, r'storageUsedMB'),
      );
    }
    return null;
  }

  static List<ServicesUserUsageSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ServicesUserUsageSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ServicesUserUsageSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ServicesUserUsageSummary> mapFromJson(dynamic json) {
    final map = <String, ServicesUserUsageSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ServicesUserUsageSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ServicesUserUsageSummary-objects as value to a dart map
  static Map<String, List<ServicesUserUsageSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ServicesUserUsageSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ServicesUserUsageSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

