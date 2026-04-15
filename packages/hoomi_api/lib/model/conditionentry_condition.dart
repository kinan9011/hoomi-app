//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ConditionentryCondition {
  /// Instantiate a new enum with the provided [value].
  const ConditionentryCondition._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ConditionNew = ConditionentryCondition._(r'new');
  static const ConditionGood = ConditionentryCondition._(r'good');
  static const ConditionFair = ConditionentryCondition._(r'fair');
  static const ConditionPoor = ConditionentryCondition._(r'poor');

  /// List of all possible values in this [enum][ConditionentryCondition].
  static const values = <ConditionentryCondition>[
    ConditionNew,
    ConditionGood,
    ConditionFair,
    ConditionPoor,
  ];

  static ConditionentryCondition? fromJson(dynamic value) => ConditionentryConditionTypeTransformer().decode(value);

  static List<ConditionentryCondition> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ConditionentryCondition>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ConditionentryCondition.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ConditionentryCondition] to String,
/// and [decode] dynamic data back to [ConditionentryCondition].
class ConditionentryConditionTypeTransformer {
  factory ConditionentryConditionTypeTransformer() => _instance ??= const ConditionentryConditionTypeTransformer._();

  const ConditionentryConditionTypeTransformer._();

  String encode(ConditionentryCondition data) => data.value;

  /// Decodes a [dynamic value][data] to a ConditionentryCondition.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ConditionentryCondition? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'new': return ConditionentryCondition.ConditionNew;
        case r'good': return ConditionentryCondition.ConditionGood;
        case r'fair': return ConditionentryCondition.ConditionFair;
        case r'poor': return ConditionentryCondition.ConditionPoor;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ConditionentryConditionTypeTransformer] instance.
  static ConditionentryConditionTypeTransformer? _instance;
}

