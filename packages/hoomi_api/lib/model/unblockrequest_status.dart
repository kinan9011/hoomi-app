//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class UnblockrequestStatus {
  /// Instantiate a new enum with the provided [value].
  const UnblockrequestStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultStatus = UnblockrequestStatus._(r'pending');
  static const StatusPending = UnblockrequestStatus._(r'pending');
  static const StatusApproved = UnblockrequestStatus._(r'approved');
  static const StatusDenied = UnblockrequestStatus._(r'denied');

  /// List of all possible values in this [enum][UnblockrequestStatus].
  static const values = <UnblockrequestStatus>[
    DefaultStatus,
    StatusPending,
    StatusApproved,
    StatusDenied,
  ];

  static UnblockrequestStatus? fromJson(dynamic value) => UnblockrequestStatusTypeTransformer().decode(value);

  static List<UnblockrequestStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UnblockrequestStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UnblockrequestStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UnblockrequestStatus] to String,
/// and [decode] dynamic data back to [UnblockrequestStatus].
class UnblockrequestStatusTypeTransformer {
  factory UnblockrequestStatusTypeTransformer() => _instance ??= const UnblockrequestStatusTypeTransformer._();

  const UnblockrequestStatusTypeTransformer._();

  String encode(UnblockrequestStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a UnblockrequestStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UnblockrequestStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pending': return UnblockrequestStatus.DefaultStatus;
        case r'pending': return UnblockrequestStatus.StatusPending;
        case r'approved': return UnblockrequestStatus.StatusApproved;
        case r'denied': return UnblockrequestStatus.StatusDenied;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UnblockrequestStatusTypeTransformer] instance.
  static UnblockrequestStatusTypeTransformer? _instance;
}

