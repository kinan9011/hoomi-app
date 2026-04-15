//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BackupscheduleFrequency {
  /// Instantiate a new enum with the provided [value].
  const BackupscheduleFrequency._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultFrequency = BackupscheduleFrequency._(r'daily');
  static const FrequencyDaily = BackupscheduleFrequency._(r'daily');
  static const FrequencyWeekly = BackupscheduleFrequency._(r'weekly');
  static const FrequencyMonthly = BackupscheduleFrequency._(r'monthly');

  /// List of all possible values in this [enum][BackupscheduleFrequency].
  static const values = <BackupscheduleFrequency>[
    DefaultFrequency,
    FrequencyDaily,
    FrequencyWeekly,
    FrequencyMonthly,
  ];

  static BackupscheduleFrequency? fromJson(dynamic value) => BackupscheduleFrequencyTypeTransformer().decode(value);

  static List<BackupscheduleFrequency> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BackupscheduleFrequency>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BackupscheduleFrequency.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BackupscheduleFrequency] to String,
/// and [decode] dynamic data back to [BackupscheduleFrequency].
class BackupscheduleFrequencyTypeTransformer {
  factory BackupscheduleFrequencyTypeTransformer() => _instance ??= const BackupscheduleFrequencyTypeTransformer._();

  const BackupscheduleFrequencyTypeTransformer._();

  String encode(BackupscheduleFrequency data) => data.value;

  /// Decodes a [dynamic value][data] to a BackupscheduleFrequency.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BackupscheduleFrequency? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'daily': return BackupscheduleFrequency.DefaultFrequency;
        case r'daily': return BackupscheduleFrequency.FrequencyDaily;
        case r'weekly': return BackupscheduleFrequency.FrequencyWeekly;
        case r'monthly': return BackupscheduleFrequency.FrequencyMonthly;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BackupscheduleFrequencyTypeTransformer] instance.
  static BackupscheduleFrequencyTypeTransformer? _instance;
}

