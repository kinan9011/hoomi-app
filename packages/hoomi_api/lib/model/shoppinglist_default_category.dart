//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppinglistDefaultCategory {
  /// Instantiate a new enum with the provided [value].
  const ShoppinglistDefaultCategory._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultDefaultCategory = ShoppinglistDefaultCategory._(r'mixed');
  static const DefaultCategoryMixed = ShoppinglistDefaultCategory._(r'mixed');
  static const DefaultCategoryFood = ShoppinglistDefaultCategory._(r'food');
  static const DefaultCategorySupplies = ShoppinglistDefaultCategory._(r'supplies');

  /// List of all possible values in this [enum][ShoppinglistDefaultCategory].
  static const values = <ShoppinglistDefaultCategory>[
    DefaultDefaultCategory,
    DefaultCategoryMixed,
    DefaultCategoryFood,
    DefaultCategorySupplies,
  ];

  static ShoppinglistDefaultCategory? fromJson(dynamic value) => ShoppinglistDefaultCategoryTypeTransformer().decode(value);

  static List<ShoppinglistDefaultCategory> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShoppinglistDefaultCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShoppinglistDefaultCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ShoppinglistDefaultCategory] to String,
/// and [decode] dynamic data back to [ShoppinglistDefaultCategory].
class ShoppinglistDefaultCategoryTypeTransformer {
  factory ShoppinglistDefaultCategoryTypeTransformer() => _instance ??= const ShoppinglistDefaultCategoryTypeTransformer._();

  const ShoppinglistDefaultCategoryTypeTransformer._();

  String encode(ShoppinglistDefaultCategory data) => data.value;

  /// Decodes a [dynamic value][data] to a ShoppinglistDefaultCategory.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ShoppinglistDefaultCategory? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'mixed': return ShoppinglistDefaultCategory.DefaultDefaultCategory;
        case r'mixed': return ShoppinglistDefaultCategory.DefaultCategoryMixed;
        case r'food': return ShoppinglistDefaultCategory.DefaultCategoryFood;
        case r'supplies': return ShoppinglistDefaultCategory.DefaultCategorySupplies;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ShoppinglistDefaultCategoryTypeTransformer] instance.
  static ShoppinglistDefaultCategoryTypeTransformer? _instance;
}

