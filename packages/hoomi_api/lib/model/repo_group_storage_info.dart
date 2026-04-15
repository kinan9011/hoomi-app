//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoGroupStorageInfo {
  /// Returns a new [RepoGroupStorageInfo] instance.
  RepoGroupStorageInfo({
    this.limitBytes,
    this.percentUsed,
    this.usedBytes,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? limitBytes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? percentUsed;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? usedBytes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoGroupStorageInfo &&
    other.limitBytes == limitBytes &&
    other.percentUsed == percentUsed &&
    other.usedBytes == usedBytes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (limitBytes == null ? 0 : limitBytes!.hashCode) +
    (percentUsed == null ? 0 : percentUsed!.hashCode) +
    (usedBytes == null ? 0 : usedBytes!.hashCode);

  @override
  String toString() => 'RepoGroupStorageInfo[limitBytes=$limitBytes, percentUsed=$percentUsed, usedBytes=$usedBytes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.limitBytes != null) {
      json[r'limitBytes'] = this.limitBytes;
    } else {
      json[r'limitBytes'] = null;
    }
    if (this.percentUsed != null) {
      json[r'percentUsed'] = this.percentUsed;
    } else {
      json[r'percentUsed'] = null;
    }
    if (this.usedBytes != null) {
      json[r'usedBytes'] = this.usedBytes;
    } else {
      json[r'usedBytes'] = null;
    }
    return json;
  }

  /// Returns a new [RepoGroupStorageInfo] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoGroupStorageInfo? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoGroupStorageInfo[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoGroupStorageInfo[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoGroupStorageInfo(
        limitBytes: mapValueOfType<int>(json, r'limitBytes'),
        percentUsed: num.parse('${json[r'percentUsed']}'),
        usedBytes: mapValueOfType<int>(json, r'usedBytes'),
      );
    }
    return null;
  }

  static List<RepoGroupStorageInfo> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoGroupStorageInfo>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoGroupStorageInfo.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoGroupStorageInfo> mapFromJson(dynamic json) {
    final map = <String, RepoGroupStorageInfo>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoGroupStorageInfo.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoGroupStorageInfo-objects as value to a dart map
  static Map<String, List<RepoGroupStorageInfo>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoGroupStorageInfo>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoGroupStorageInfo.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

