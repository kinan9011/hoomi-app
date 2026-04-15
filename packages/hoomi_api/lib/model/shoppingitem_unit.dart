//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppingitemUnit {
  /// Instantiate a new enum with the provided [value].
  const ShoppingitemUnit._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultUnit = ShoppingitemUnit._(r'pieces');
  static const UnitPieces = ShoppingitemUnit._(r'pieces');
  static const UnitGrams = ShoppingitemUnit._(r'grams');
  static const UnitKg = ShoppingitemUnit._(r'kg');
  static const UnitMl = ShoppingitemUnit._(r'ml');
  static const UnitLiters = ShoppingitemUnit._(r'liters');
  static const UnitOz = ShoppingitemUnit._(r'oz');
  static const UnitLbs = ShoppingitemUnit._(r'lbs');
  static const UnitCup = ShoppingitemUnit._(r'cup');
  static const UnitTbsp = ShoppingitemUnit._(r'tbsp');
  static const UnitTsp = ShoppingitemUnit._(r'tsp');
  static const UnitFlOz = ShoppingitemUnit._(r'fl_oz');
  static const UnitMg = ShoppingitemUnit._(r'mg');
  static const UnitPinch = ShoppingitemUnit._(r'pinch');
  static const UnitDash = ShoppingitemUnit._(r'dash');
  static const UnitBunch = ShoppingitemUnit._(r'bunch');
  static const UnitSlice = ShoppingitemUnit._(r'slice');
  static const UnitClove = ShoppingitemUnit._(r'clove');
  static const UnitCan = ShoppingitemUnit._(r'can');
  static const UnitPackage = ShoppingitemUnit._(r'package');
  static const UnitStick = ShoppingitemUnit._(r'stick');
  static const UnitHandful = ShoppingitemUnit._(r'handful');

  /// List of all possible values in this [enum][ShoppingitemUnit].
  static const values = <ShoppingitemUnit>[
    DefaultUnit,
    UnitPieces,
    UnitGrams,
    UnitKg,
    UnitMl,
    UnitLiters,
    UnitOz,
    UnitLbs,
    UnitCup,
    UnitTbsp,
    UnitTsp,
    UnitFlOz,
    UnitMg,
    UnitPinch,
    UnitDash,
    UnitBunch,
    UnitSlice,
    UnitClove,
    UnitCan,
    UnitPackage,
    UnitStick,
    UnitHandful,
  ];

  static ShoppingitemUnit? fromJson(dynamic value) => ShoppingitemUnitTypeTransformer().decode(value);

  static List<ShoppingitemUnit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShoppingitemUnit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShoppingitemUnit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ShoppingitemUnit] to String,
/// and [decode] dynamic data back to [ShoppingitemUnit].
class ShoppingitemUnitTypeTransformer {
  factory ShoppingitemUnitTypeTransformer() => _instance ??= const ShoppingitemUnitTypeTransformer._();

  const ShoppingitemUnitTypeTransformer._();

  String encode(ShoppingitemUnit data) => data.value;

  /// Decodes a [dynamic value][data] to a ShoppingitemUnit.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ShoppingitemUnit? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pieces': return ShoppingitemUnit.DefaultUnit;
        case r'pieces': return ShoppingitemUnit.UnitPieces;
        case r'grams': return ShoppingitemUnit.UnitGrams;
        case r'kg': return ShoppingitemUnit.UnitKg;
        case r'ml': return ShoppingitemUnit.UnitMl;
        case r'liters': return ShoppingitemUnit.UnitLiters;
        case r'oz': return ShoppingitemUnit.UnitOz;
        case r'lbs': return ShoppingitemUnit.UnitLbs;
        case r'cup': return ShoppingitemUnit.UnitCup;
        case r'tbsp': return ShoppingitemUnit.UnitTbsp;
        case r'tsp': return ShoppingitemUnit.UnitTsp;
        case r'fl_oz': return ShoppingitemUnit.UnitFlOz;
        case r'mg': return ShoppingitemUnit.UnitMg;
        case r'pinch': return ShoppingitemUnit.UnitPinch;
        case r'dash': return ShoppingitemUnit.UnitDash;
        case r'bunch': return ShoppingitemUnit.UnitBunch;
        case r'slice': return ShoppingitemUnit.UnitSlice;
        case r'clove': return ShoppingitemUnit.UnitClove;
        case r'can': return ShoppingitemUnit.UnitCan;
        case r'package': return ShoppingitemUnit.UnitPackage;
        case r'stick': return ShoppingitemUnit.UnitStick;
        case r'handful': return ShoppingitemUnit.UnitHandful;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ShoppingitemUnitTypeTransformer] instance.
  static ShoppingitemUnitTypeTransformer? _instance;
}

