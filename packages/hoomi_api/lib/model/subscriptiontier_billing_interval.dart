//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SubscriptiontierBillingInterval {
  /// Instantiate a new enum with the provided [value].
  const SubscriptiontierBillingInterval._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const BillingIntervalMonthly = SubscriptiontierBillingInterval._(r'monthly');
  static const BillingIntervalQuarterly = SubscriptiontierBillingInterval._(r'quarterly');
  static const BillingIntervalAnnual = SubscriptiontierBillingInterval._(r'annual');
  static const BillingIntervalLifetime = SubscriptiontierBillingInterval._(r'lifetime');

  /// List of all possible values in this [enum][SubscriptiontierBillingInterval].
  static const values = <SubscriptiontierBillingInterval>[
    BillingIntervalMonthly,
    BillingIntervalQuarterly,
    BillingIntervalAnnual,
    BillingIntervalLifetime,
  ];

  static SubscriptiontierBillingInterval? fromJson(dynamic value) => SubscriptiontierBillingIntervalTypeTransformer().decode(value);

  static List<SubscriptiontierBillingInterval> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SubscriptiontierBillingInterval>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SubscriptiontierBillingInterval.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SubscriptiontierBillingInterval] to String,
/// and [decode] dynamic data back to [SubscriptiontierBillingInterval].
class SubscriptiontierBillingIntervalTypeTransformer {
  factory SubscriptiontierBillingIntervalTypeTransformer() => _instance ??= const SubscriptiontierBillingIntervalTypeTransformer._();

  const SubscriptiontierBillingIntervalTypeTransformer._();

  String encode(SubscriptiontierBillingInterval data) => data.value;

  /// Decodes a [dynamic value][data] to a SubscriptiontierBillingInterval.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SubscriptiontierBillingInterval? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'monthly': return SubscriptiontierBillingInterval.BillingIntervalMonthly;
        case r'quarterly': return SubscriptiontierBillingInterval.BillingIntervalQuarterly;
        case r'annual': return SubscriptiontierBillingInterval.BillingIntervalAnnual;
        case r'lifetime': return SubscriptiontierBillingInterval.BillingIntervalLifetime;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SubscriptiontierBillingIntervalTypeTransformer] instance.
  static SubscriptiontierBillingIntervalTypeTransformer? _instance;
}

