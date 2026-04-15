//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoSpendingPeriod {
  /// Returns a new [RepoSpendingPeriod] instance.
  RepoSpendingPeriod({
    this.itemCount,
    this.period,
    this.total,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? itemCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? period;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? total;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoSpendingPeriod &&
    other.itemCount == itemCount &&
    other.period == period &&
    other.total == total;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (itemCount == null ? 0 : itemCount!.hashCode) +
    (period == null ? 0 : period!.hashCode) +
    (total == null ? 0 : total!.hashCode);

  @override
  String toString() => 'RepoSpendingPeriod[itemCount=$itemCount, period=$period, total=$total]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.itemCount != null) {
      json[r'itemCount'] = this.itemCount;
    } else {
      json[r'itemCount'] = null;
    }
    if (this.period != null) {
      json[r'period'] = this.period;
    } else {
      json[r'period'] = null;
    }
    if (this.total != null) {
      json[r'total'] = this.total;
    } else {
      json[r'total'] = null;
    }
    return json;
  }

  /// Returns a new [RepoSpendingPeriod] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoSpendingPeriod? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoSpendingPeriod[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoSpendingPeriod[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoSpendingPeriod(
        itemCount: mapValueOfType<int>(json, r'itemCount'),
        period: mapValueOfType<String>(json, r'period'),
        total: mapValueOfType<int>(json, r'total'),
      );
    }
    return null;
  }

  static List<RepoSpendingPeriod> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoSpendingPeriod>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoSpendingPeriod.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoSpendingPeriod> mapFromJson(dynamic json) {
    final map = <String, RepoSpendingPeriod>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoSpendingPeriod.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoSpendingPeriod-objects as value to a dart map
  static Map<String, List<RepoSpendingPeriod>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoSpendingPeriod>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoSpendingPeriod.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

