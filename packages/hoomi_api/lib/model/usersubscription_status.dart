//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class UsersubscriptionStatus {
  /// Instantiate a new enum with the provided [value].
  const UsersubscriptionStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const StatusActive = UsersubscriptionStatus._(r'active');
  static const StatusTrial = UsersubscriptionStatus._(r'trial');
  static const StatusExpired = UsersubscriptionStatus._(r'expired');
  static const StatusCancelled = UsersubscriptionStatus._(r'cancelled');
  static const StatusSuspended = UsersubscriptionStatus._(r'suspended');

  /// List of all possible values in this [enum][UsersubscriptionStatus].
  static const values = <UsersubscriptionStatus>[
    StatusActive,
    StatusTrial,
    StatusExpired,
    StatusCancelled,
    StatusSuspended,
  ];

  static UsersubscriptionStatus? fromJson(dynamic value) => UsersubscriptionStatusTypeTransformer().decode(value);

  static List<UsersubscriptionStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UsersubscriptionStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersubscriptionStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UsersubscriptionStatus] to String,
/// and [decode] dynamic data back to [UsersubscriptionStatus].
class UsersubscriptionStatusTypeTransformer {
  factory UsersubscriptionStatusTypeTransformer() => _instance ??= const UsersubscriptionStatusTypeTransformer._();

  const UsersubscriptionStatusTypeTransformer._();

  String encode(UsersubscriptionStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a UsersubscriptionStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UsersubscriptionStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'active': return UsersubscriptionStatus.StatusActive;
        case r'trial': return UsersubscriptionStatus.StatusTrial;
        case r'expired': return UsersubscriptionStatus.StatusExpired;
        case r'cancelled': return UsersubscriptionStatus.StatusCancelled;
        case r'suspended': return UsersubscriptionStatus.StatusSuspended;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UsersubscriptionStatusTypeTransformer] instance.
  static UsersubscriptionStatusTypeTransformer? _instance;
}

