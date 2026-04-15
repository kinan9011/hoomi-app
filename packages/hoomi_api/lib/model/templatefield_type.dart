//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class TemplatefieldType {
  /// Instantiate a new enum with the provided [value].
  const TemplatefieldType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const TypeText = TemplatefieldType._(r'text');
  static const TypeNumber = TemplatefieldType._(r'number');
  static const TypeBoolean = TemplatefieldType._(r'boolean');
  static const TypeTime = TemplatefieldType._(r'time');

  /// List of all possible values in this [enum][TemplatefieldType].
  static const values = <TemplatefieldType>[
    TypeText,
    TypeNumber,
    TypeBoolean,
    TypeTime,
  ];

  static TemplatefieldType? fromJson(dynamic value) => TemplatefieldTypeTypeTransformer().decode(value);

  static List<TemplatefieldType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TemplatefieldType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TemplatefieldType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [TemplatefieldType] to String,
/// and [decode] dynamic data back to [TemplatefieldType].
class TemplatefieldTypeTypeTransformer {
  factory TemplatefieldTypeTypeTransformer() => _instance ??= const TemplatefieldTypeTypeTransformer._();

  const TemplatefieldTypeTypeTransformer._();

  String encode(TemplatefieldType data) => data.value;

  /// Decodes a [dynamic value][data] to a TemplatefieldType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  TemplatefieldType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'text': return TemplatefieldType.TypeText;
        case r'number': return TemplatefieldType.TypeNumber;
        case r'boolean': return TemplatefieldType.TypeBoolean;
        case r'time': return TemplatefieldType.TypeTime;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [TemplatefieldTypeTypeTransformer] instance.
  static TemplatefieldTypeTypeTransformer? _instance;
}

