//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class RecipeingredientUnit {
  /// Instantiate a new enum with the provided [value].
  const RecipeingredientUnit._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultUnit = RecipeingredientUnit._(r'pieces');
  static const UnitPieces = RecipeingredientUnit._(r'pieces');
  static const UnitGrams = RecipeingredientUnit._(r'grams');
  static const UnitKg = RecipeingredientUnit._(r'kg');
  static const UnitMl = RecipeingredientUnit._(r'ml');
  static const UnitLiters = RecipeingredientUnit._(r'liters');
  static const UnitOz = RecipeingredientUnit._(r'oz');
  static const UnitLbs = RecipeingredientUnit._(r'lbs');
  static const UnitCup = RecipeingredientUnit._(r'cup');
  static const UnitTbsp = RecipeingredientUnit._(r'tbsp');
  static const UnitTsp = RecipeingredientUnit._(r'tsp');
  static const UnitFlOz = RecipeingredientUnit._(r'fl_oz');
  static const UnitMg = RecipeingredientUnit._(r'mg');
  static const UnitPinch = RecipeingredientUnit._(r'pinch');
  static const UnitDash = RecipeingredientUnit._(r'dash');
  static const UnitBunch = RecipeingredientUnit._(r'bunch');
  static const UnitSlice = RecipeingredientUnit._(r'slice');
  static const UnitClove = RecipeingredientUnit._(r'clove');
  static const UnitCan = RecipeingredientUnit._(r'can');
  static const UnitPackage = RecipeingredientUnit._(r'package');
  static const UnitStick = RecipeingredientUnit._(r'stick');
  static const UnitHandful = RecipeingredientUnit._(r'handful');

  /// List of all possible values in this [enum][RecipeingredientUnit].
  static const values = <RecipeingredientUnit>[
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

  static RecipeingredientUnit? fromJson(dynamic value) => RecipeingredientUnitTypeTransformer().decode(value);

  static List<RecipeingredientUnit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RecipeingredientUnit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RecipeingredientUnit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RecipeingredientUnit] to String,
/// and [decode] dynamic data back to [RecipeingredientUnit].
class RecipeingredientUnitTypeTransformer {
  factory RecipeingredientUnitTypeTransformer() => _instance ??= const RecipeingredientUnitTypeTransformer._();

  const RecipeingredientUnitTypeTransformer._();

  String encode(RecipeingredientUnit data) => data.value;

  /// Decodes a [dynamic value][data] to a RecipeingredientUnit.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RecipeingredientUnit? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pieces': return RecipeingredientUnit.DefaultUnit;
        case r'pieces': return RecipeingredientUnit.UnitPieces;
        case r'grams': return RecipeingredientUnit.UnitGrams;
        case r'kg': return RecipeingredientUnit.UnitKg;
        case r'ml': return RecipeingredientUnit.UnitMl;
        case r'liters': return RecipeingredientUnit.UnitLiters;
        case r'oz': return RecipeingredientUnit.UnitOz;
        case r'lbs': return RecipeingredientUnit.UnitLbs;
        case r'cup': return RecipeingredientUnit.UnitCup;
        case r'tbsp': return RecipeingredientUnit.UnitTbsp;
        case r'tsp': return RecipeingredientUnit.UnitTsp;
        case r'fl_oz': return RecipeingredientUnit.UnitFlOz;
        case r'mg': return RecipeingredientUnit.UnitMg;
        case r'pinch': return RecipeingredientUnit.UnitPinch;
        case r'dash': return RecipeingredientUnit.UnitDash;
        case r'bunch': return RecipeingredientUnit.UnitBunch;
        case r'slice': return RecipeingredientUnit.UnitSlice;
        case r'clove': return RecipeingredientUnit.UnitClove;
        case r'can': return RecipeingredientUnit.UnitCan;
        case r'package': return RecipeingredientUnit.UnitPackage;
        case r'stick': return RecipeingredientUnit.UnitStick;
        case r'handful': return RecipeingredientUnit.UnitHandful;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RecipeingredientUnitTypeTransformer] instance.
  static RecipeingredientUnitTypeTransformer? _instance;
}

