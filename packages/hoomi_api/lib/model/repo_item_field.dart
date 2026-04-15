//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemField {
  /// Returns a new [RepoItemField] instance.
  RepoItemField({
    this.booleanValue,
    this.id,
    this.name,
    this.numberValue,
    this.textValue,
    this.type,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? booleanValue;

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
  int? numberValue;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? textValue;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemField &&
    other.booleanValue == booleanValue &&
    other.id == id &&
    other.name == name &&
    other.numberValue == numberValue &&
    other.textValue == textValue &&
    other.type == type;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (booleanValue == null ? 0 : booleanValue!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (numberValue == null ? 0 : numberValue!.hashCode) +
    (textValue == null ? 0 : textValue!.hashCode) +
    (type == null ? 0 : type!.hashCode);

  @override
  String toString() => 'RepoItemField[booleanValue=$booleanValue, id=$id, name=$name, numberValue=$numberValue, textValue=$textValue, type=$type]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.booleanValue != null) {
      json[r'booleanValue'] = this.booleanValue;
    } else {
      json[r'booleanValue'] = null;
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
    if (this.numberValue != null) {
      json[r'numberValue'] = this.numberValue;
    } else {
      json[r'numberValue'] = null;
    }
    if (this.textValue != null) {
      json[r'textValue'] = this.textValue;
    } else {
      json[r'textValue'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    return json;
  }

  /// Returns a new [RepoItemField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemField[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemField(
        booleanValue: mapValueOfType<bool>(json, r'booleanValue'),
        id: mapValueOfType<String>(json, r'id'),
        name: mapValueOfType<String>(json, r'name'),
        numberValue: mapValueOfType<int>(json, r'numberValue'),
        textValue: mapValueOfType<String>(json, r'textValue'),
        type: mapValueOfType<String>(json, r'type'),
      );
    }
    return null;
  }

  static List<RepoItemField> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemField> mapFromJson(dynamic json) {
    final map = <String, RepoItemField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemField-objects as value to a dart map
  static Map<String, List<RepoItemField>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemField.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

