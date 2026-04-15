//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemItemType {
  /// Instantiate a new enum with the provided [value].
  const ItemItemType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultItemType = ItemItemType._(r'durable');
  static const ItemTypeDurable = ItemItemType._(r'durable');
  static const ItemTypeConsumable = ItemItemType._(r'consumable');

  /// List of all possible values in this [enum][ItemItemType].
  static const values = <ItemItemType>[
    DefaultItemType,
    ItemTypeDurable,
    ItemTypeConsumable,
  ];

  static ItemItemType? fromJson(dynamic value) => ItemItemTypeTypeTransformer().decode(value);

  static List<ItemItemType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ItemItemType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ItemItemType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ItemItemType] to String,
/// and [decode] dynamic data back to [ItemItemType].
class ItemItemTypeTypeTransformer {
  factory ItemItemTypeTypeTransformer() => _instance ??= const ItemItemTypeTypeTransformer._();

  const ItemItemTypeTypeTransformer._();

  String encode(ItemItemType data) => data.value;

  /// Decodes a [dynamic value][data] to a ItemItemType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ItemItemType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'durable': return ItemItemType.DefaultItemType;
        case r'durable': return ItemItemType.ItemTypeDurable;
        case r'consumable': return ItemItemType.ItemTypeConsumable;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ItemItemTypeTypeTransformer] instance.
  static ItemItemTypeTypeTransformer? _instance;
}

