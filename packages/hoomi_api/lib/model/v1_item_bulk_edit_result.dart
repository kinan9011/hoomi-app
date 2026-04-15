//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1ItemBulkEditResult {
  /// Returns a new [V1ItemBulkEditResult] instance.
  V1ItemBulkEditResult({
    this.errors = const [],
    this.updated,
  });

  List<String> errors;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? updated;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1ItemBulkEditResult &&
    _deepEquality.equals(other.errors, errors) &&
    other.updated == updated;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (errors.hashCode) +
    (updated == null ? 0 : updated!.hashCode);

  @override
  String toString() => 'V1ItemBulkEditResult[errors=$errors, updated=$updated]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'errors'] = this.errors;
    if (this.updated != null) {
      json[r'updated'] = this.updated;
    } else {
      json[r'updated'] = null;
    }
    return json;
  }

  /// Returns a new [V1ItemBulkEditResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1ItemBulkEditResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1ItemBulkEditResult[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1ItemBulkEditResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1ItemBulkEditResult(
        errors: json[r'errors'] is Iterable
            ? (json[r'errors'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        updated: mapValueOfType<int>(json, r'updated'),
      );
    }
    return null;
  }

  static List<V1ItemBulkEditResult> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ItemBulkEditResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ItemBulkEditResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1ItemBulkEditResult> mapFromJson(dynamic json) {
    final map = <String, V1ItemBulkEditResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1ItemBulkEditResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1ItemBulkEditResult-objects as value to a dart map
  static Map<String, List<V1ItemBulkEditResult>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1ItemBulkEditResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1ItemBulkEditResult.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

