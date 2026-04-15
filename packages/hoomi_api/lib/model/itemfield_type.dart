//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemfieldType {
  /// Instantiate a new enum with the provided [value].
  const ItemfieldType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const TypeText = ItemfieldType._(r'text');
  static const TypeNumber = ItemfieldType._(r'number');
  static const TypeBoolean = ItemfieldType._(r'boolean');
  static const TypeTime = ItemfieldType._(r'time');

  /// List of all possible values in this [enum][ItemfieldType].
  static const values = <ItemfieldType>[
    TypeText,
    TypeNumber,
    TypeBoolean,
    TypeTime,
  ];

  static ItemfieldType? fromJson(dynamic value) => ItemfieldTypeTypeTransformer().decode(value);

  static List<ItemfieldType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ItemfieldType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ItemfieldType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ItemfieldType] to String,
/// and [decode] dynamic data back to [ItemfieldType].
class ItemfieldTypeTypeTransformer {
  factory ItemfieldTypeTypeTransformer() => _instance ??= const ItemfieldTypeTypeTransformer._();

  const ItemfieldTypeTypeTransformer._();

  String encode(ItemfieldType data) => data.value;

  /// Decodes a [dynamic value][data] to a ItemfieldType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ItemfieldType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'text': return ItemfieldType.TypeText;
        case r'number': return ItemfieldType.TypeNumber;
        case r'boolean': return ItemfieldType.TypeBoolean;
        case r'time': return ItemfieldType.TypeTime;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ItemfieldTypeTypeTransformer] instance.
  static ItemfieldTypeTypeTransformer? _instance;
}

