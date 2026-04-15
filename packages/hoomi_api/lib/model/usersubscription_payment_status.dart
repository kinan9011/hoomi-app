//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class UsersubscriptionPaymentStatus {
  /// Instantiate a new enum with the provided [value].
  const UsersubscriptionPaymentStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PaymentStatusPaid = UsersubscriptionPaymentStatus._(r'paid');
  static const PaymentStatusPastDue = UsersubscriptionPaymentStatus._(r'past_due');
  static const PaymentStatusUnpaid = UsersubscriptionPaymentStatus._(r'unpaid');

  /// List of all possible values in this [enum][UsersubscriptionPaymentStatus].
  static const values = <UsersubscriptionPaymentStatus>[
    PaymentStatusPaid,
    PaymentStatusPastDue,
    PaymentStatusUnpaid,
  ];

  static UsersubscriptionPaymentStatus? fromJson(dynamic value) => UsersubscriptionPaymentStatusTypeTransformer().decode(value);

  static List<UsersubscriptionPaymentStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UsersubscriptionPaymentStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersubscriptionPaymentStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UsersubscriptionPaymentStatus] to String,
/// and [decode] dynamic data back to [UsersubscriptionPaymentStatus].
class UsersubscriptionPaymentStatusTypeTransformer {
  factory UsersubscriptionPaymentStatusTypeTransformer() => _instance ??= const UsersubscriptionPaymentStatusTypeTransformer._();

  const UsersubscriptionPaymentStatusTypeTransformer._();

  String encode(UsersubscriptionPaymentStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a UsersubscriptionPaymentStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UsersubscriptionPaymentStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'paid': return UsersubscriptionPaymentStatus.PaymentStatusPaid;
        case r'past_due': return UsersubscriptionPaymentStatus.PaymentStatusPastDue;
        case r'unpaid': return UsersubscriptionPaymentStatus.PaymentStatusUnpaid;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UsersubscriptionPaymentStatusTypeTransformer] instance.
  static UsersubscriptionPaymentStatusTypeTransformer? _instance;
}

