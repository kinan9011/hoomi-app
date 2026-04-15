//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoItemCreate {
  /// Returns a new [RepoItemCreate] instance.
  RepoItemCreate({
    this.condition,
    this.description,
    this.itemType,
    this.locationId,
    required this.name,
    this.parentId,
    this.quantity,
    this.serialNumber,
    this.skipDuplicateCheck,
    this.tagIds = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? condition;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Classification
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? itemType;

  /// Edges
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? locationId;

  String name;

  String? parentId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// Identifications
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? serialNumber;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? skipDuplicateCheck;

  List<String> tagIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoItemCreate &&
    other.condition == condition &&
    other.description == description &&
    other.itemType == itemType &&
    other.locationId == locationId &&
    other.name == name &&
    other.parentId == parentId &&
    other.quantity == quantity &&
    other.serialNumber == serialNumber &&
    other.skipDuplicateCheck == skipDuplicateCheck &&
    _deepEquality.equals(other.tagIds, tagIds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (condition == null ? 0 : condition!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (itemType == null ? 0 : itemType!.hashCode) +
    (locationId == null ? 0 : locationId!.hashCode) +
    (name.hashCode) +
    (parentId == null ? 0 : parentId!.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (serialNumber == null ? 0 : serialNumber!.hashCode) +
    (skipDuplicateCheck == null ? 0 : skipDuplicateCheck!.hashCode) +
    (tagIds.hashCode);

  @override
  String toString() => 'RepoItemCreate[condition=$condition, description=$description, itemType=$itemType, locationId=$locationId, name=$name, parentId=$parentId, quantity=$quantity, serialNumber=$serialNumber, skipDuplicateCheck=$skipDuplicateCheck, tagIds=$tagIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.condition != null) {
      json[r'condition'] = this.condition;
    } else {
      json[r'condition'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.itemType != null) {
      json[r'itemType'] = this.itemType;
    } else {
      json[r'itemType'] = null;
    }
    if (this.locationId != null) {
      json[r'locationId'] = this.locationId;
    } else {
      json[r'locationId'] = null;
    }
      json[r'name'] = this.name;
    if (this.parentId != null) {
      json[r'parentId'] = this.parentId;
    } else {
      json[r'parentId'] = null;
    }
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.serialNumber != null) {
      json[r'serialNumber'] = this.serialNumber;
    } else {
      json[r'serialNumber'] = null;
    }
    if (this.skipDuplicateCheck != null) {
      json[r'skipDuplicateCheck'] = this.skipDuplicateCheck;
    } else {
      json[r'skipDuplicateCheck'] = null;
    }
      json[r'tagIds'] = this.tagIds;
    return json;
  }

  /// Returns a new [RepoItemCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoItemCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoItemCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoItemCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoItemCreate(
        condition: mapValueOfType<String>(json, r'condition'),
        description: mapValueOfType<String>(json, r'description'),
        itemType: mapValueOfType<String>(json, r'itemType'),
        locationId: mapValueOfType<String>(json, r'locationId'),
        name: mapValueOfType<String>(json, r'name')!,
        parentId: mapValueOfType<String>(json, r'parentId'),
        quantity: mapValueOfType<int>(json, r'quantity'),
        serialNumber: mapValueOfType<String>(json, r'serialNumber'),
        skipDuplicateCheck: mapValueOfType<bool>(json, r'skipDuplicateCheck'),
        tagIds: json[r'tagIds'] is Iterable
            ? (json[r'tagIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<RepoItemCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoItemCreate> mapFromJson(dynamic json) {
    final map = <String, RepoItemCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoItemCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoItemCreate-objects as value to a dart map
  static Map<String, List<RepoItemCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoItemCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoItemCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

