//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppingitemOrigin {
  /// Instantiate a new enum with the provided [value].
  const ShoppingitemOrigin._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultOrigin = ShoppingitemOrigin._(r'manual');
  static const OriginManual = ShoppingitemOrigin._(r'manual');
  static const OriginAuto = ShoppingitemOrigin._(r'auto');

  /// List of all possible values in this [enum][ShoppingitemOrigin].
  static const values = <ShoppingitemOrigin>[
    DefaultOrigin,
    OriginManual,
    OriginAuto,
  ];

  static ShoppingitemOrigin? fromJson(dynamic value) => ShoppingitemOriginTypeTransformer().decode(value);

  static List<ShoppingitemOrigin> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShoppingitemOrigin>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShoppingitemOrigin.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ShoppingitemOrigin] to String,
/// and [decode] dynamic data back to [ShoppingitemOrigin].
class ShoppingitemOriginTypeTransformer {
  factory ShoppingitemOriginTypeTransformer() => _instance ??= const ShoppingitemOriginTypeTransformer._();

  const ShoppingitemOriginTypeTransformer._();

  String encode(ShoppingitemOrigin data) => data.value;

  /// Decodes a [dynamic value][data] to a ShoppingitemOrigin.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ShoppingitemOrigin? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'manual': return ShoppingitemOrigin.DefaultOrigin;
        case r'manual': return ShoppingitemOrigin.OriginManual;
        case r'auto': return ShoppingitemOrigin.OriginAuto;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ShoppingitemOriginTypeTransformer] instance.
  static ShoppingitemOriginTypeTransformer? _instance;
}

