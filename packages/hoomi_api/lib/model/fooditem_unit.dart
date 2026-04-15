//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class FooditemUnit {
  /// Instantiate a new enum with the provided [value].
  const FooditemUnit._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultUnit = FooditemUnit._(r'pieces');
  static const UnitPieces = FooditemUnit._(r'pieces');
  static const UnitGrams = FooditemUnit._(r'grams');
  static const UnitKg = FooditemUnit._(r'kg');
  static const UnitMl = FooditemUnit._(r'ml');
  static const UnitLiters = FooditemUnit._(r'liters');
  static const UnitOz = FooditemUnit._(r'oz');
  static const UnitLbs = FooditemUnit._(r'lbs');

  /// List of all possible values in this [enum][FooditemUnit].
  static const values = <FooditemUnit>[
    DefaultUnit,
    UnitPieces,
    UnitGrams,
    UnitKg,
    UnitMl,
    UnitLiters,
    UnitOz,
    UnitLbs,
  ];

  static FooditemUnit? fromJson(dynamic value) => FooditemUnitTypeTransformer().decode(value);

  static List<FooditemUnit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <FooditemUnit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FooditemUnit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [FooditemUnit] to String,
/// and [decode] dynamic data back to [FooditemUnit].
class FooditemUnitTypeTransformer {
  factory FooditemUnitTypeTransformer() => _instance ??= const FooditemUnitTypeTransformer._();

  const FooditemUnitTypeTransformer._();

  String encode(FooditemUnit data) => data.value;

  /// Decodes a [dynamic value][data] to a FooditemUnit.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  FooditemUnit? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pieces': return FooditemUnit.DefaultUnit;
        case r'pieces': return FooditemUnit.UnitPieces;
        case r'grams': return FooditemUnit.UnitGrams;
        case r'kg': return FooditemUnit.UnitKg;
        case r'ml': return FooditemUnit.UnitMl;
        case r'liters': return FooditemUnit.UnitLiters;
        case r'oz': return FooditemUnit.UnitOz;
        case r'lbs': return FooditemUnit.UnitLbs;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [FooditemUnitTypeTransformer] instance.
  static FooditemUnitTypeTransformer? _instance;
}

