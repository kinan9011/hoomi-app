//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoGroup {
  /// Returns a new [RepoGroup] instance.
  RepoGroup({
    this.createdAt,
    this.currency,
    this.id,
    this.name,
    this.require2fa,
    this.timezone,
    this.updatedAt,
    this.warrantyAlertDays,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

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
  bool? require2fa;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? timezone;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? warrantyAlertDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoGroup &&
    other.createdAt == createdAt &&
    other.currency == currency &&
    other.id == id &&
    other.name == name &&
    other.require2fa == require2fa &&
    other.timezone == timezone &&
    other.updatedAt == updatedAt &&
    other.warrantyAlertDays == warrantyAlertDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (require2fa == null ? 0 : require2fa!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (warrantyAlertDays == null ? 0 : warrantyAlertDays!.hashCode);

  @override
  String toString() => 'RepoGroup[createdAt=$createdAt, currency=$currency, id=$id, name=$name, require2fa=$require2fa, timezone=$timezone, updatedAt=$updatedAt, warrantyAlertDays=$warrantyAlertDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.require2fa != null) {
      json[r'require2fa'] = this.require2fa;
    } else {
      json[r'require2fa'] = null;
    }
    if (this.timezone != null) {
      json[r'timezone'] = this.timezone;
    } else {
      json[r'timezone'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    if (this.warrantyAlertDays != null) {
      json[r'warrantyAlertDays'] = this.warrantyAlertDays;
    } else {
      json[r'warrantyAlertDays'] = null;
    }
    return json;
  }

  /// Returns a new [RepoGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoGroup[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoGroup(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        currency: mapValueOfType<String>(json, r'currency'),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        require2fa: mapValueOfType<bool>(json, r'require2fa'),
        timezone: mapValueOfType<String>(json, r'timezone'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
        warrantyAlertDays: mapValueOfType<int>(json, r'warrantyAlertDays'),
      );
    }
    return null;
  }

  static List<RepoGroup> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoGroup> mapFromJson(dynamic json) {
    final map = <String, RepoGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoGroup-objects as value to a dart map
  static Map<String, List<RepoGroup>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoGroup.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

