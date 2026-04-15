//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class AuthrolesRole {
  /// Instantiate a new enum with the provided [value].
  const AuthrolesRole._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultRole = AuthrolesRole._(r'user');
  static const RoleAdmin = AuthrolesRole._(r'admin');
  static const RoleUser = AuthrolesRole._(r'user');
  static const RoleAttachments = AuthrolesRole._(r'attachments');
  static const RoleTfaPending = AuthrolesRole._(r'tfa_pending');

  /// List of all possible values in this [enum][AuthrolesRole].
  static const values = <AuthrolesRole>[
    DefaultRole,
    RoleAdmin,
    RoleUser,
    RoleAttachments,
    RoleTfaPending,
  ];

  static AuthrolesRole? fromJson(dynamic value) => AuthrolesRoleTypeTransformer().decode(value);

  static List<AuthrolesRole> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuthrolesRole>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuthrolesRole.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AuthrolesRole] to String,
/// and [decode] dynamic data back to [AuthrolesRole].
class AuthrolesRoleTypeTransformer {
  factory AuthrolesRoleTypeTransformer() => _instance ??= const AuthrolesRoleTypeTransformer._();

  const AuthrolesRoleTypeTransformer._();

  String encode(AuthrolesRole data) => data.value;

  /// Decodes a [dynamic value][data] to a AuthrolesRole.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AuthrolesRole? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'user': return AuthrolesRole.DefaultRole;
        case r'admin': return AuthrolesRole.RoleAdmin;
        case r'user': return AuthrolesRole.RoleUser;
        case r'attachments': return AuthrolesRole.RoleAttachments;
        case r'tfa_pending': return AuthrolesRole.RoleTfaPending;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AuthrolesRoleTypeTransformer] instance.
  static AuthrolesRoleTypeTransformer? _instance;
}

