//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BackupjobSource {
  /// Instantiate a new enum with the provided [value].
  const BackupjobSource._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultSource = BackupjobSource._(r'manual');
  static const SourceManual = BackupjobSource._(r'manual');
  static const SourceScheduled = BackupjobSource._(r'scheduled');

  /// List of all possible values in this [enum][BackupjobSource].
  static const values = <BackupjobSource>[
    DefaultSource,
    SourceManual,
    SourceScheduled,
  ];

  static BackupjobSource? fromJson(dynamic value) => BackupjobSourceTypeTransformer().decode(value);

  static List<BackupjobSource> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BackupjobSource>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BackupjobSource.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BackupjobSource] to String,
/// and [decode] dynamic data back to [BackupjobSource].
class BackupjobSourceTypeTransformer {
  factory BackupjobSourceTypeTransformer() => _instance ??= const BackupjobSourceTypeTransformer._();

  const BackupjobSourceTypeTransformer._();

  String encode(BackupjobSource data) => data.value;

  /// Decodes a [dynamic value][data] to a BackupjobSource.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BackupjobSource? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'manual': return BackupjobSource.DefaultSource;
        case r'manual': return BackupjobSource.SourceManual;
        case r'scheduled': return BackupjobSource.SourceScheduled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BackupjobSourceTypeTransformer] instance.
  static BackupjobSourceTypeTransformer? _instance;
}

