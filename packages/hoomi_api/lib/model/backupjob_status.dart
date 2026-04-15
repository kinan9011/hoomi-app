//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BackupjobStatus {
  /// Instantiate a new enum with the provided [value].
  const BackupjobStatus._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultStatus = BackupjobStatus._(r'pending');
  static const StatusPending = BackupjobStatus._(r'pending');
  static const StatusRunning = BackupjobStatus._(r'running');
  static const StatusCompleted = BackupjobStatus._(r'completed');
  static const StatusFailed = BackupjobStatus._(r'failed');
  static const StatusCompletedWithWarnings = BackupjobStatus._(r'completed_with_warnings');
  static const StatusPendingCleanup = BackupjobStatus._(r'pending_cleanup');

  /// List of all possible values in this [enum][BackupjobStatus].
  static const values = <BackupjobStatus>[
    DefaultStatus,
    StatusPending,
    StatusRunning,
    StatusCompleted,
    StatusFailed,
    StatusCompletedWithWarnings,
    StatusPendingCleanup,
  ];

  static BackupjobStatus? fromJson(dynamic value) => BackupjobStatusTypeTransformer().decode(value);

  static List<BackupjobStatus> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BackupjobStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BackupjobStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BackupjobStatus] to String,
/// and [decode] dynamic data back to [BackupjobStatus].
class BackupjobStatusTypeTransformer {
  factory BackupjobStatusTypeTransformer() => _instance ??= const BackupjobStatusTypeTransformer._();

  const BackupjobStatusTypeTransformer._();

  String encode(BackupjobStatus data) => data.value;

  /// Decodes a [dynamic value][data] to a BackupjobStatus.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BackupjobStatus? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pending': return BackupjobStatus.DefaultStatus;
        case r'pending': return BackupjobStatus.StatusPending;
        case r'running': return BackupjobStatus.StatusRunning;
        case r'completed': return BackupjobStatus.StatusCompleted;
        case r'failed': return BackupjobStatus.StatusFailed;
        case r'completed_with_warnings': return BackupjobStatus.StatusCompletedWithWarnings;
        case r'pending_cleanup': return BackupjobStatus.StatusPendingCleanup;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BackupjobStatusTypeTransformer] instance.
  static BackupjobStatusTypeTransformer? _instance;
}

