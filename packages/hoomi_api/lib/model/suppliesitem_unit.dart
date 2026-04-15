//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SuppliesitemUnit {
  /// Instantiate a new enum with the provided [value].
  const SuppliesitemUnit._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultUnit = SuppliesitemUnit._(r'pieces');
  static const UnitPieces = SuppliesitemUnit._(r'pieces');
  static const UnitGrams = SuppliesitemUnit._(r'grams');
  static const UnitKg = SuppliesitemUnit._(r'kg');
  static const UnitMl = SuppliesitemUnit._(r'ml');
  static const UnitLiters = SuppliesitemUnit._(r'liters');
  static const UnitOz = SuppliesitemUnit._(r'oz');
  static const UnitLbs = SuppliesitemUnit._(r'lbs');

  /// List of all possible values in this [enum][SuppliesitemUnit].
  static const values = <SuppliesitemUnit>[
    DefaultUnit,
    UnitPieces,
    UnitGrams,
    UnitKg,
    UnitMl,
    UnitLiters,
    UnitOz,
    UnitLbs,
  ];

  static SuppliesitemUnit? fromJson(dynamic value) => SuppliesitemUnitTypeTransformer().decode(value);

  static List<SuppliesitemUnit> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SuppliesitemUnit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SuppliesitemUnit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SuppliesitemUnit] to String,
/// and [decode] dynamic data back to [SuppliesitemUnit].
class SuppliesitemUnitTypeTransformer {
  factory SuppliesitemUnitTypeTransformer() => _instance ??= const SuppliesitemUnitTypeTransformer._();

  const SuppliesitemUnitTypeTransformer._();

  String encode(SuppliesitemUnit data) => data.value;

  /// Decodes a [dynamic value][data] to a SuppliesitemUnit.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SuppliesitemUnit? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pieces': return SuppliesitemUnit.DefaultUnit;
        case r'pieces': return SuppliesitemUnit.UnitPieces;
        case r'grams': return SuppliesitemUnit.UnitGrams;
        case r'kg': return SuppliesitemUnit.UnitKg;
        case r'ml': return SuppliesitemUnit.UnitMl;
        case r'liters': return SuppliesitemUnit.UnitLiters;
        case r'oz': return SuppliesitemUnit.UnitOz;
        case r'lbs': return SuppliesitemUnit.UnitLbs;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SuppliesitemUnitTypeTransformer] instance.
  static SuppliesitemUnitTypeTransformer? _instance;
}

