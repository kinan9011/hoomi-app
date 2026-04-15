//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoNotifierUpdate {
  /// Returns a new [RepoNotifierUpdate] instance.
  RepoNotifierUpdate({
    this.isActive,
    required this.name,
    this.url,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  String name;

  String? url;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoNotifierUpdate &&
    other.isActive == isActive &&
    other.name == name &&
    other.url == url;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (isActive == null ? 0 : isActive!.hashCode) +
    (name.hashCode) +
    (url == null ? 0 : url!.hashCode);

  @override
  String toString() => 'RepoNotifierUpdate[isActive=$isActive, name=$name, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.isActive != null) {
      json[r'isActive'] = this.isActive;
    } else {
      json[r'isActive'] = null;
    }
      json[r'name'] = this.name;
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    return json;
  }

  /// Returns a new [RepoNotifierUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoNotifierUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoNotifierUpdate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoNotifierUpdate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoNotifierUpdate(
        isActive: mapValueOfType<bool>(json, r'isActive'),
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url'),
      );
    }
    return null;
  }

  static List<RepoNotifierUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoNotifierUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoNotifierUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoNotifierUpdate> mapFromJson(dynamic json) {
    final map = <String, RepoNotifierUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoNotifierUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoNotifierUpdate-objects as value to a dart map
  static Map<String, List<RepoNotifierUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoNotifierUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoNotifierUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

