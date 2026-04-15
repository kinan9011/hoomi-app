//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppinglistStatus {
  /// Instantiate a new enum with the provided [value].
  const ShoppinglistStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultStatus = ShoppinglistStatus._(r'active');
  static const StatusActive = ShoppinglistStatus._(r'active');
  static const StatusCompleted = ShoppinglistStatus._(r'completed');
  static const StatusArchived = ShoppinglistStatus._(r'archived');

  /// List of all possible values in this [enum][ShoppinglistStatus].
  static const values = <ShoppinglistStatus>[
    DefaultStatus,
    StatusActive,
    StatusCompleted,
    StatusArchived,
  ];

  static ShoppinglistStatus? fromJson(dynamic value) => ShoppinglistStatusTypeTransformer().decode(value);

  static List<ShoppinglistStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ShoppinglistStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ShoppinglistStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ShoppinglistStatus] to String,
/// and [decode] dynamic data back to [ShoppinglistStatus].
class ShoppinglistStatusTypeTransformer {
  factory ShoppinglistStatusTypeTransformer() => _instance ??= const ShoppinglistStatusTypeTransformer._();

  const ShoppinglistStatusTypeTransformer._();

  String encode(ShoppinglistStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a ShoppinglistStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ShoppinglistStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'active': return ShoppinglistStatus.DefaultStatus;
        case r'active': return ShoppinglistStatus.StatusActive;
        case r'completed': return ShoppinglistStatus.StatusCompleted;
        case r'archived': return ShoppinglistStatus.StatusArchived;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ShoppinglistStatusTypeTransformer] instance.
  static ShoppinglistStatusTypeTransformer? _instance;
}

