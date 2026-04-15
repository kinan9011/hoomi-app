//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1AdminCollectionSummary {
  /// Returns a new [V1AdminCollectionSummary] instance.
  V1AdminCollectionSummary({
    this.createdAt,
    this.currency,
    this.id,
    this.memberCount,
    this.name,
    this.owners = const [],
    this.require2fa,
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
  int? memberCount;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  List<String> owners;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? require2fa;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1AdminCollectionSummary &&
    other.createdAt == createdAt &&
    other.currency == currency &&
    other.id == id &&
    other.memberCount == memberCount &&
    other.name == name &&
    _deepEquality.equals(other.owners, owners) &&
    other.require2fa == require2fa;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (memberCount == null ? 0 : memberCount!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (owners.hashCode) +
    (require2fa == null ? 0 : require2fa!.hashCode);

  @override
  String toString() => 'V1AdminCollectionSummary[createdAt=$createdAt, currency=$currency, id=$id, memberCount=$memberCount, name=$name, owners=$owners, require2fa=$require2fa]';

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
    if (this.memberCount != null) {
      json[r'memberCount'] = this.memberCount;
    } else {
      json[r'memberCount'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
      json[r'owners'] = this.owners;
    if (this.require2fa != null) {
      json[r'require2fa'] = this.require2fa;
    } else {
      json[r'require2fa'] = null;
    }
    return json;
  }

  /// Returns a new [V1AdminCollectionSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1AdminCollectionSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1AdminCollectionSummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1AdminCollectionSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1AdminCollectionSummary(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        currency: mapValueOfType<String>(json, r'currency'),
        id: mapValueOfType<String>(json, r'id'),
        memberCount: mapValueOfType<int>(json, r'memberCount'),
        name: mapValueOfType<String>(json, r'name'),
        owners: json[r'owners'] is Iterable
            ? (json[r'owners'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        require2fa: mapValueOfType<bool>(json, r'require2fa'),
      );
    }
    return null;
  }

  static List<V1AdminCollectionSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1AdminCollectionSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1AdminCollectionSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1AdminCollectionSummary> mapFromJson(dynamic json) {
    final map = <String, V1AdminCollectionSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1AdminCollectionSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1AdminCollectionSummary-objects as value to a dart map
  static Map<String, List<V1AdminCollectionSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1AdminCollectionSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1AdminCollectionSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

