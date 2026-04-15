//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemCondition {
  /// Instantiate a new enum with the provided [value].
  const ItemCondition._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultCondition = ItemCondition._(r'new');
  static const ConditionNew = ItemCondition._(r'new');
  static const ConditionGood = ItemCondition._(r'good');
  static const ConditionFair = ItemCondition._(r'fair');
  static const ConditionPoor = ItemCondition._(r'poor');

  /// List of all possible values in this [enum][ItemCondition].
  static const values = <ItemCondition>[
    DefaultCondition,
    ConditionNew,
    ConditionGood,
    ConditionFair,
    ConditionPoor,
  ];

  static ItemCondition? fromJson(dynamic value) => ItemConditionTypeTransformer().decode(value);

  static List<ItemCondition> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ItemCondition>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ItemCondition.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ItemCondition] to String,
/// and [decode] dynamic data back to [ItemCondition].
class ItemConditionTypeTransformer {
  factory ItemConditionTypeTransformer() => _instance ??= const ItemConditionTypeTransformer._();

  const ItemConditionTypeTransformer._();

  String encode(ItemCondition data) => data.value;

  /// Decodes a [dynamic value][data] to a ItemCondition.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ItemCondition? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'new': return ItemCondition.DefaultCondition;
        case r'new': return ItemCondition.ConditionNew;
        case r'good': return ItemCondition.ConditionGood;
        case r'fair': return ItemCondition.ConditionFair;
        case r'poor': return ItemCondition.ConditionPoor;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ItemConditionTypeTransformer] instance.
  static ItemConditionTypeTransformer? _instance;
}

