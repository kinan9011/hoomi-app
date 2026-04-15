//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoStoreUpdate {
  /// Returns a new [RepoStoreUpdate] instance.
  RepoStoreUpdate({
    this.address,
    this.aisleCategoryMap = const {},
    this.aisles = const [],
    this.color,
    this.description,
    this.name,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? address;

  Map<String, List<String>> aisleCategoryMap;

  List<RepoStoreAisle> aisles;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? color;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoStoreUpdate &&
    other.address == address &&
    _deepEquality.equals(other.aisleCategoryMap, aisleCategoryMap) &&
    _deepEquality.equals(other.aisles, aisles) &&
    other.color == color &&
    other.description == description &&
    other.name == name;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (address == null ? 0 : address!.hashCode) +
    (aisleCategoryMap.hashCode) +
    (aisles.hashCode) +
    (color == null ? 0 : color!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (name == null ? 0 : name!.hashCode);

  @override
  String toString() => 'RepoStoreUpdate[address=$address, aisleCategoryMap=$aisleCategoryMap, aisles=$aisles, color=$color, description=$description, name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.address != null) {
      json[r'address'] = this.address;
    } else {
      json[r'address'] = null;
    }
      json[r'aisleCategoryMap'] = this.aisleCategoryMap;
      json[r'aisles'] = this.aisles;
    if (this.color != null) {
      json[r'color'] = this.color;
    } else {
      json[r'color'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    return json;
  }

  /// Returns a new [RepoStoreUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoStoreUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoStoreUpdate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoStoreUpdate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoStoreUpdate(
        address: mapValueOfType<String>(json, r'address'),
        aisleCategoryMap: json[r'aisleCategoryMap'] == null
          ? const {}
            : (json[r'aisleCategoryMap'] as Map?)?.cast<String, dynamic>().map((k, v) => MapEntry(k, (v as List).cast<String>())) ?? const {},
        aisles: RepoStoreAisle.listFromJson(json[r'aisles']),
        color: mapValueOfType<String>(json, r'color'),
        description: mapValueOfType<String>(json, r'description'),
        name: mapValueOfType<String>(json, r'name'),
      );
    }
    return null;
  }

  static List<RepoStoreUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoStoreUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoStoreUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoStoreUpdate> mapFromJson(dynamic json) {
    final map = <String, RepoStoreUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoStoreUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoStoreUpdate-objects as value to a dart map
  static Map<String, List<RepoStoreUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoStoreUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoStoreUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

