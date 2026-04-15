//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoValueOverTime {
  /// Returns a new [RepoValueOverTime] instance.
  RepoValueOverTime({
    this.end,
    this.entries = const [],
    this.start,
    this.valueAtEnd,
    this.valueAtStart,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? end;

  List<RepoValueOverTimeEntry> entries;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? start;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? valueAtEnd;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? valueAtStart;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoValueOverTime &&
    other.end == end &&
    _deepEquality.equals(other.entries, entries) &&
    other.start == start &&
    other.valueAtEnd == valueAtEnd &&
    other.valueAtStart == valueAtStart;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (end == null ? 0 : end!.hashCode) +
    (entries.hashCode) +
    (start == null ? 0 : start!.hashCode) +
    (valueAtEnd == null ? 0 : valueAtEnd!.hashCode) +
    (valueAtStart == null ? 0 : valueAtStart!.hashCode);

  @override
  String toString() => 'RepoValueOverTime[end=$end, entries=$entries, start=$start, valueAtEnd=$valueAtEnd, valueAtStart=$valueAtStart]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.end != null) {
      json[r'end'] = this.end;
    } else {
      json[r'end'] = null;
    }
      json[r'entries'] = this.entries;
    if (this.start != null) {
      json[r'start'] = this.start;
    } else {
      json[r'start'] = null;
    }
    if (this.valueAtEnd != null) {
      json[r'valueAtEnd'] = this.valueAtEnd;
    } else {
      json[r'valueAtEnd'] = null;
    }
    if (this.valueAtStart != null) {
      json[r'valueAtStart'] = this.valueAtStart;
    } else {
      json[r'valueAtStart'] = null;
    }
    return json;
  }

  /// Returns a new [RepoValueOverTime] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoValueOverTime? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoValueOverTime[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoValueOverTime[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoValueOverTime(
        end: mapValueOfType<String>(json, r'end'),
        entries: RepoValueOverTimeEntry.listFromJson(json[r'entries']),
        start: mapValueOfType<String>(json, r'start'),
        valueAtEnd: num.parse('${json[r'valueAtEnd']}'),
        valueAtStart: num.parse('${json[r'valueAtStart']}'),
      );
    }
    return null;
  }

  static List<RepoValueOverTime> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoValueOverTime>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoValueOverTime.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoValueOverTime> mapFromJson(dynamic json) {
    final map = <String, RepoValueOverTime>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoValueOverTime.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoValueOverTime-objects as value to a dart map
  static Map<String, List<RepoValueOverTime>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoValueOverTime>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoValueOverTime.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

