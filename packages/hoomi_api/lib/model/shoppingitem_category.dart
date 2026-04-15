//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppingitemCategory {
  /// Instantiate a new enum with the provided [value].
  const ShoppingitemCategory._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultCategory = ShoppingitemCategory._(r'food');
  static const CategoryFood = ShoppingitemCategory._(r'food');
  static const CategorySupplies = ShoppingitemCategory._(r'supplies');

  /// List of all possible values in this [enum][ShoppingitemCategory].
  static const values = <ShoppingitemCategory>[
    DefaultCategory,
    CategoryFood,
    CategorySupplies,
  ];

  static ShoppingitemCategory? fromJson(dynamic value) => ShoppingitemCategoryTypeTransformer().decode(value);

  static List<ShoppingitemCategory> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShoppingitemCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShoppingitemCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ShoppingitemCategory] to String,
/// and [decode] dynamic data back to [ShoppingitemCategory].
class ShoppingitemCategoryTypeTransformer {
  factory ShoppingitemCategoryTypeTransformer() => _instance ??= const ShoppingitemCategoryTypeTransformer._();

  const ShoppingitemCategoryTypeTransformer._();

  String encode(ShoppingitemCategory data) => data.value;

  /// Decodes a [dynamic value][data] to a ShoppingitemCategory.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ShoppingitemCategory? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'food': return ShoppingitemCategory.DefaultCategory;
        case r'food': return ShoppingitemCategory.CategoryFood;
        case r'supplies': return ShoppingitemCategory.CategorySupplies;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ShoppingitemCategoryTypeTransformer] instance.
  static ShoppingitemCategoryTypeTransformer? _instance;
}

