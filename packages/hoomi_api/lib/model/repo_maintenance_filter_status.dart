//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class RepoMaintenanceFilterStatus {
  /// Instantiate a new enum with the provided [value].
  const RepoMaintenanceFilterStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const MaintenanceFilterStatusScheduled = RepoMaintenanceFilterStatus._(r'scheduled');
  static const MaintenanceFilterStatusCompleted = RepoMaintenanceFilterStatus._(r'completed');
  static const MaintenanceFilterStatusBoth = RepoMaintenanceFilterStatus._(r'both');

  /// List of all possible values in this [enum][RepoMaintenanceFilterStatus].
  static const values = <RepoMaintenanceFilterStatus>[
    MaintenanceFilterStatusScheduled,
    MaintenanceFilterStatusCompleted,
    MaintenanceFilterStatusBoth,
  ];

  static RepoMaintenanceFilterStatus? fromJson(dynamic value) => RepoMaintenanceFilterStatusTypeTransformer().decode(value);

  static List<RepoMaintenanceFilterStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoMaintenanceFilterStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoMaintenanceFilterStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RepoMaintenanceFilterStatus] to String,
/// and [decode] dynamic data back to [RepoMaintenanceFilterStatus].
class RepoMaintenanceFilterStatusTypeTransformer {
  factory RepoMaintenanceFilterStatusTypeTransformer() => _instance ??= const RepoMaintenanceFilterStatusTypeTransformer._();

  const RepoMaintenanceFilterStatusTypeTransformer._();

  String encode(RepoMaintenanceFilterStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a RepoMaintenanceFilterStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RepoMaintenanceFilterStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'scheduled': return RepoMaintenanceFilterStatus.MaintenanceFilterStatusScheduled;
        case r'completed': return RepoMaintenanceFilterStatus.MaintenanceFilterStatusCompleted;
        case r'both': return RepoMaintenanceFilterStatus.MaintenanceFilterStatusBoth;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RepoMaintenanceFilterStatusTypeTransformer] instance.
  static RepoMaintenanceFilterStatusTypeTransformer? _instance;
}

