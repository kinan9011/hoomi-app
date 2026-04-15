//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class GroupmoduleStatus {
  /// Instantiate a new enum with the provided [value].
  const GroupmoduleStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultStatus = GroupmoduleStatus._(r'disabled');
  static const StatusEnabled = GroupmoduleStatus._(r'enabled');
  static const StatusDisabling = GroupmoduleStatus._(r'disabling');
  static const StatusDisabled = GroupmoduleStatus._(r'disabled');
  static const StatusError = GroupmoduleStatus._(r'error');

  /// List of all possible values in this [enum][GroupmoduleStatus].
  static const values = <GroupmoduleStatus>[
    DefaultStatus,
    StatusEnabled,
    StatusDisabling,
    StatusDisabled,
    StatusError,
  ];

  static GroupmoduleStatus? fromJson(dynamic value) => GroupmoduleStatusTypeTransformer().decode(value);

  static List<GroupmoduleStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <GroupmoduleStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GroupmoduleStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [GroupmoduleStatus] to String,
/// and [decode] dynamic data back to [GroupmoduleStatus].
class GroupmoduleStatusTypeTransformer {
  factory GroupmoduleStatusTypeTransformer() => _instance ??= const GroupmoduleStatusTypeTransformer._();

  const GroupmoduleStatusTypeTransformer._();

  String encode(GroupmoduleStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a GroupmoduleStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  GroupmoduleStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'disabled': return GroupmoduleStatus.DefaultStatus;
        case r'enabled': return GroupmoduleStatus.StatusEnabled;
        case r'disabling': return GroupmoduleStatus.StatusDisabling;
        case r'disabled': return GroupmoduleStatus.StatusDisabled;
        case r'error': return GroupmoduleStatus.StatusError;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [GroupmoduleStatusTypeTransformer] instance.
  static GroupmoduleStatusTypeTransformer? _instance;
}

