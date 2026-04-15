//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1ItemTemplateCreateItemRequest {
  /// Returns a new [V1ItemTemplateCreateItemRequest] instance.
  V1ItemTemplateCreateItemRequest({
    this.description,
    required this.locationId,
    required this.name,
    this.quantity,
    this.tagIds = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  String locationId;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  List<String> tagIds;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1ItemTemplateCreateItemRequest &&
    other.description == description &&
    other.locationId == locationId &&
    other.name == name &&
    other.quantity == quantity &&
    _deepEquality.equals(other.tagIds, tagIds);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (description == null ? 0 : description!.hashCode) +
    (locationId.hashCode) +
    (name.hashCode) +
    (quantity == null ? 0 : quantity!.hashCode) +
    (tagIds.hashCode);

  @override
  String toString() => 'V1ItemTemplateCreateItemRequest[description=$description, locationId=$locationId, name=$name, quantity=$quantity, tagIds=$tagIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'locationId'] = this.locationId;
      json[r'name'] = this.name;
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
      json[r'tagIds'] = this.tagIds;
    return json;
  }

  /// Returns a new [V1ItemTemplateCreateItemRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1ItemTemplateCreateItemRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1ItemTemplateCreateItemRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1ItemTemplateCreateItemRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1ItemTemplateCreateItemRequest(
        description: mapValueOfType<String>(json, r'description'),
        locationId: mapValueOfType<String>(json, r'locationId')!,
        name: mapValueOfType<String>(json, r'name')!,
        quantity: mapValueOfType<int>(json, r'quantity'),
        tagIds: json[r'tagIds'] is Iterable
            ? (json[r'tagIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<V1ItemTemplateCreateItemRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ItemTemplateCreateItemRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ItemTemplateCreateItemRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1ItemTemplateCreateItemRequest> mapFromJson(dynamic json) {
    final map = <String, V1ItemTemplateCreateItemRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1ItemTemplateCreateItemRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1ItemTemplateCreateItemRequest-objects as value to a dart map
  static Map<String, List<V1ItemTemplateCreateItemRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1ItemTemplateCreateItemRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1ItemTemplateCreateItemRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'locationId',
    'name',
  };
}

