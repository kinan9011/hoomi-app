//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1ItemBulkEditRequest {
  /// Returns a new [V1ItemBulkEditRequest] instance.
  V1ItemBulkEditRequest({
    required this.action,
    this.itemIds = const [],
    required this.value,
  });

  V1ItemBulkEditRequestActionEnum action;

  List<String> itemIds;

  String value;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1ItemBulkEditRequest &&
    other.action == action &&
    _deepEquality.equals(other.itemIds, itemIds) &&
    other.value == value;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (action.hashCode) +
    (itemIds.hashCode) +
    (value.hashCode);

  @override
  String toString() => 'V1ItemBulkEditRequest[action=$action, itemIds=$itemIds, value=$value]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'action'] = this.action;
      json[r'itemIds'] = this.itemIds;
      json[r'value'] = this.value;
    return json;
  }

  /// Returns a new [V1ItemBulkEditRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1ItemBulkEditRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1ItemBulkEditRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1ItemBulkEditRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1ItemBulkEditRequest(
        action: V1ItemBulkEditRequestActionEnum.fromJson(json[r'action'])!,
        itemIds: json[r'itemIds'] is Iterable
            ? (json[r'itemIds'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        value: mapValueOfType<String>(json, r'value')!,
      );
    }
    return null;
  }

  static List<V1ItemBulkEditRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ItemBulkEditRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ItemBulkEditRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1ItemBulkEditRequest> mapFromJson(dynamic json) {
    final map = <String, V1ItemBulkEditRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1ItemBulkEditRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1ItemBulkEditRequest-objects as value to a dart map
  static Map<String, List<V1ItemBulkEditRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1ItemBulkEditRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1ItemBulkEditRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action',
    'itemIds',
    'value',
  };
}


class V1ItemBulkEditRequestActionEnum {
  /// Instantiate a new enum with the provided [value].
  const V1ItemBulkEditRequestActionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const setLocation = V1ItemBulkEditRequestActionEnum._(r'set_location');
  static const addTags = V1ItemBulkEditRequestActionEnum._(r'add_tags');
  static const removeTags = V1ItemBulkEditRequestActionEnum._(r'remove_tags');
  static const setField = V1ItemBulkEditRequestActionEnum._(r'set_field');

  /// List of all possible values in this [enum][V1ItemBulkEditRequestActionEnum].
  static const values = <V1ItemBulkEditRequestActionEnum>[
    setLocation,
    addTags,
    removeTags,
    setField,
  ];

  static V1ItemBulkEditRequestActionEnum? fromJson(dynamic value) => V1ItemBulkEditRequestActionEnumTypeTransformer().decode(value);

  static List<V1ItemBulkEditRequestActionEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1ItemBulkEditRequestActionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1ItemBulkEditRequestActionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [V1ItemBulkEditRequestActionEnum] to String,
/// and [decode] dynamic data back to [V1ItemBulkEditRequestActionEnum].
class V1ItemBulkEditRequestActionEnumTypeTransformer {
  factory V1ItemBulkEditRequestActionEnumTypeTransformer() => _instance ??= const V1ItemBulkEditRequestActionEnumTypeTransformer._();

  const V1ItemBulkEditRequestActionEnumTypeTransformer._();

  String encode(V1ItemBulkEditRequestActionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a V1ItemBulkEditRequestActionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  V1ItemBulkEditRequestActionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'set_location': return V1ItemBulkEditRequestActionEnum.setLocation;
        case r'add_tags': return V1ItemBulkEditRequestActionEnum.addTags;
        case r'remove_tags': return V1ItemBulkEditRequestActionEnum.removeTags;
        case r'set_field': return V1ItemBulkEditRequestActionEnum.setField;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [V1ItemBulkEditRequestActionEnumTypeTransformer] instance.
  static V1ItemBulkEditRequestActionEnumTypeTransformer? _instance;
}


