//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoGroupStatistics {
  /// Returns a new [RepoGroupStatistics] instance.
  RepoGroupStatistics({
    this.totalItemPrice,
    this.totalItems,
    this.totalLocations,
    this.totalTags,
    this.totalUsers,
    this.totalWithWarranty,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? totalItemPrice;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalItems;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalLocations;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalTags;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalUsers;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? totalWithWarranty;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoGroupStatistics &&
    other.totalItemPrice == totalItemPrice &&
    other.totalItems == totalItems &&
    other.totalLocations == totalLocations &&
    other.totalTags == totalTags &&
    other.totalUsers == totalUsers &&
    other.totalWithWarranty == totalWithWarranty;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (totalItemPrice == null ? 0 : totalItemPrice!.hashCode) +
    (totalItems == null ? 0 : totalItems!.hashCode) +
    (totalLocations == null ? 0 : totalLocations!.hashCode) +
    (totalTags == null ? 0 : totalTags!.hashCode) +
    (totalUsers == null ? 0 : totalUsers!.hashCode) +
    (totalWithWarranty == null ? 0 : totalWithWarranty!.hashCode);

  @override
  String toString() => 'RepoGroupStatistics[totalItemPrice=$totalItemPrice, totalItems=$totalItems, totalLocations=$totalLocations, totalTags=$totalTags, totalUsers=$totalUsers, totalWithWarranty=$totalWithWarranty]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.totalItemPrice != null) {
      json[r'totalItemPrice'] = this.totalItemPrice;
    } else {
      json[r'totalItemPrice'] = null;
    }
    if (this.totalItems != null) {
      json[r'totalItems'] = this.totalItems;
    } else {
      json[r'totalItems'] = null;
    }
    if (this.totalLocations != null) {
      json[r'totalLocations'] = this.totalLocations;
    } else {
      json[r'totalLocations'] = null;
    }
    if (this.totalTags != null) {
      json[r'totalTags'] = this.totalTags;
    } else {
      json[r'totalTags'] = null;
    }
    if (this.totalUsers != null) {
      json[r'totalUsers'] = this.totalUsers;
    } else {
      json[r'totalUsers'] = null;
    }
    if (this.totalWithWarranty != null) {
      json[r'totalWithWarranty'] = this.totalWithWarranty;
    } else {
      json[r'totalWithWarranty'] = null;
    }
    return json;
  }

  /// Returns a new [RepoGroupStatistics] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoGroupStatistics? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoGroupStatistics[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoGroupStatistics[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoGroupStatistics(
        totalItemPrice: num.parse('${json[r'totalItemPrice']}'),
        totalItems: mapValueOfType<int>(json, r'totalItems'),
        totalLocations: mapValueOfType<int>(json, r'totalLocations'),
        totalTags: mapValueOfType<int>(json, r'totalTags'),
        totalUsers: mapValueOfType<int>(json, r'totalUsers'),
        totalWithWarranty: mapValueOfType<int>(json, r'totalWithWarranty'),
      );
    }
    return null;
  }

  static List<RepoGroupStatistics> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoGroupStatistics>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoGroupStatistics.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoGroupStatistics> mapFromJson(dynamic json) {
    final map = <String, RepoGroupStatistics>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoGroupStatistics.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoGroupStatistics-objects as value to a dart map
  static Map<String, List<RepoGroupStatistics>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoGroupStatistics>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoGroupStatistics.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

