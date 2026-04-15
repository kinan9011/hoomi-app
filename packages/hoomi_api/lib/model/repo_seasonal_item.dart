//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoSeasonalItem {
  /// Returns a new [RepoSeasonalItem] instance.
  RepoSeasonalItem({
    this.lastBought,
    this.name,
    this.yearsBought,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? lastBought;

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
  int? yearsBought;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoSeasonalItem &&
    other.lastBought == lastBought &&
    other.name == name &&
    other.yearsBought == yearsBought;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (lastBought == null ? 0 : lastBought!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (yearsBought == null ? 0 : yearsBought!.hashCode);

  @override
  String toString() => 'RepoSeasonalItem[lastBought=$lastBought, name=$name, yearsBought=$yearsBought]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.lastBought != null) {
      json[r'lastBought'] = this.lastBought;
    } else {
      json[r'lastBought'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.yearsBought != null) {
      json[r'yearsBought'] = this.yearsBought;
    } else {
      json[r'yearsBought'] = null;
    }
    return json;
  }

  /// Returns a new [RepoSeasonalItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoSeasonalItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoSeasonalItem[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoSeasonalItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoSeasonalItem(
        lastBought: mapValueOfType<String>(json, r'lastBought'),
        name: mapValueOfType<String>(json, r'name'),
        yearsBought: mapValueOfType<int>(json, r'yearsBought'),
      );
    }
    return null;
  }

  static List<RepoSeasonalItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoSeasonalItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoSeasonalItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoSeasonalItem> mapFromJson(dynamic json) {
    final map = <String, RepoSeasonalItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoSeasonalItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoSeasonalItem-objects as value to a dart map
  static Map<String, List<RepoSeasonalItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoSeasonalItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoSeasonalItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

