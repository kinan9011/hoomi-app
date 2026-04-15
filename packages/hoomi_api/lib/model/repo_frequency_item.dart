//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoFrequencyItem {
  /// Returns a new [RepoFrequencyItem] instance.
  RepoFrequencyItem({
    this.avgDaysBetween,
    this.lastPurchased,
    this.name,
    this.predictedNext,
    this.purchaseCount,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? avgDaysBetween;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastPurchased;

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
  String? predictedNext;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? purchaseCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoFrequencyItem &&
    other.avgDaysBetween == avgDaysBetween &&
    other.lastPurchased == lastPurchased &&
    other.name == name &&
    other.predictedNext == predictedNext &&
    other.purchaseCount == purchaseCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (avgDaysBetween == null ? 0 : avgDaysBetween!.hashCode) +
    (lastPurchased == null ? 0 : lastPurchased!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (predictedNext == null ? 0 : predictedNext!.hashCode) +
    (purchaseCount == null ? 0 : purchaseCount!.hashCode);

  @override
  String toString() => 'RepoFrequencyItem[avgDaysBetween=$avgDaysBetween, lastPurchased=$lastPurchased, name=$name, predictedNext=$predictedNext, purchaseCount=$purchaseCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.avgDaysBetween != null) {
      json[r'avgDaysBetween'] = this.avgDaysBetween;
    } else {
      json[r'avgDaysBetween'] = null;
    }
    if (this.lastPurchased != null) {
      json[r'lastPurchased'] = this.lastPurchased;
    } else {
      json[r'lastPurchased'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.predictedNext != null) {
      json[r'predictedNext'] = this.predictedNext;
    } else {
      json[r'predictedNext'] = null;
    }
    if (this.purchaseCount != null) {
      json[r'purchaseCount'] = this.purchaseCount;
    } else {
      json[r'purchaseCount'] = null;
    }
    return json;
  }

  /// Returns a new [RepoFrequencyItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoFrequencyItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoFrequencyItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoFrequencyItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoFrequencyItem(
        avgDaysBetween: mapValueOfType<int>(json, r'avgDaysBetween'),
        lastPurchased: mapValueOfType<String>(json, r'lastPurchased'),
        name: mapValueOfType<String>(json, r'name'),
        predictedNext: mapValueOfType<String>(json, r'predictedNext'),
        purchaseCount: mapValueOfType<int>(json, r'purchaseCount'),
      );
    }
    return null;
  }

  static List<RepoFrequencyItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoFrequencyItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoFrequencyItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoFrequencyItem> mapFromJson(dynamic json) {
    final map = <String, RepoFrequencyItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoFrequencyItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoFrequencyItem-objects as value to a dart map
  static Map<String, List<RepoFrequencyItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoFrequencyItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoFrequencyItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

