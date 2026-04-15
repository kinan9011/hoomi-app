//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipeReadiness {
  /// Returns a new [RepoRecipeReadiness] instance.
  RepoRecipeReadiness({
    this.availableCount,
    this.coveragePercent,
    this.missingCount,
    this.requiredCount,
    this.status,
    this.unlinkedCount,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? availableCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? coveragePercent;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? missingCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? requiredCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? unlinkedCount;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipeReadiness &&
    other.availableCount == availableCount &&
    other.coveragePercent == coveragePercent &&
    other.missingCount == missingCount &&
    other.requiredCount == requiredCount &&
    other.status == status &&
    other.unlinkedCount == unlinkedCount;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (availableCount == null ? 0 : availableCount!.hashCode) +
    (coveragePercent == null ? 0 : coveragePercent!.hashCode) +
    (missingCount == null ? 0 : missingCount!.hashCode) +
    (requiredCount == null ? 0 : requiredCount!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (unlinkedCount == null ? 0 : unlinkedCount!.hashCode);

  @override
  String toString() => 'RepoRecipeReadiness[availableCount=$availableCount, coveragePercent=$coveragePercent, missingCount=$missingCount, requiredCount=$requiredCount, status=$status, unlinkedCount=$unlinkedCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.availableCount != null) {
      json[r'availableCount'] = this.availableCount;
    } else {
      json[r'availableCount'] = null;
    }
    if (this.coveragePercent != null) {
      json[r'coveragePercent'] = this.coveragePercent;
    } else {
      json[r'coveragePercent'] = null;
    }
    if (this.missingCount != null) {
      json[r'missingCount'] = this.missingCount;
    } else {
      json[r'missingCount'] = null;
    }
    if (this.requiredCount != null) {
      json[r'requiredCount'] = this.requiredCount;
    } else {
      json[r'requiredCount'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.unlinkedCount != null) {
      json[r'unlinkedCount'] = this.unlinkedCount;
    } else {
      json[r'unlinkedCount'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipeReadiness] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipeReadiness? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipeReadiness[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipeReadiness[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipeReadiness(
        availableCount: mapValueOfType<int>(json, r'availableCount'),
        coveragePercent: num.parse('${json[r'coveragePercent']}'),
        missingCount: mapValueOfType<int>(json, r'missingCount'),
        requiredCount: mapValueOfType<int>(json, r'requiredCount'),
        status: mapValueOfType<String>(json, r'status'),
        unlinkedCount: mapValueOfType<int>(json, r'unlinkedCount'),
      );
    }
    return null;
  }

  static List<RepoRecipeReadiness> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipeReadiness>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipeReadiness.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipeReadiness> mapFromJson(dynamic json) {
    final map = <String, RepoRecipeReadiness>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipeReadiness.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipeReadiness-objects as value to a dart map
  static Map<String, List<RepoRecipeReadiness>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipeReadiness>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipeReadiness.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

