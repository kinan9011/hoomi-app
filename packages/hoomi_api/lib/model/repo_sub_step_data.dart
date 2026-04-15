//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoSubStepData {
  /// Returns a new [RepoSubStepData] instance.
  RepoSubStepData({
    this.durationMinutes,
    this.position,
    this.text,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? durationMinutes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? position;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? text;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoSubStepData &&
    other.durationMinutes == durationMinutes &&
    other.position == position &&
    other.text == text;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (durationMinutes == null ? 0 : durationMinutes!.hashCode) +
    (position == null ? 0 : position!.hashCode) +
    (text == null ? 0 : text!.hashCode);

  @override
  String toString() => 'RepoSubStepData[durationMinutes=$durationMinutes, position=$position, text=$text]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.durationMinutes != null) {
      json[r'durationMinutes'] = this.durationMinutes;
    } else {
      json[r'durationMinutes'] = null;
    }
    if (this.position != null) {
      json[r'position'] = this.position;
    } else {
      json[r'position'] = null;
    }
    if (this.text != null) {
      json[r'text'] = this.text;
    } else {
      json[r'text'] = null;
    }
    return json;
  }

  /// Returns a new [RepoSubStepData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoSubStepData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoSubStepData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoSubStepData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoSubStepData(
        durationMinutes: mapValueOfType<int>(json, r'durationMinutes'),
        position: mapValueOfType<int>(json, r'position'),
        text: mapValueOfType<String>(json, r'text'),
      );
    }
    return null;
  }

  static List<RepoSubStepData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoSubStepData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoSubStepData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoSubStepData> mapFromJson(dynamic json) {
    final map = <String, RepoSubStepData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoSubStepData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoSubStepData-objects as value to a dart map
  static Map<String, List<RepoSubStepData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoSubStepData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoSubStepData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

