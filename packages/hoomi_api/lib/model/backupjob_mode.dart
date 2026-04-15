//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BackupjobMode {
  /// Instantiate a new enum with the provided [value].
  const BackupjobMode._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultMode = BackupjobMode._(r'full');
  static const ModeFull = BackupjobMode._(r'full');
  static const ModeSelective = BackupjobMode._(r'selective');

  /// List of all possible values in this [enum][BackupjobMode].
  static const values = <BackupjobMode>[
    DefaultMode,
    ModeFull,
    ModeSelective,
  ];

  static BackupjobMode? fromJson(dynamic value) => BackupjobModeTypeTransformer().decode(value);

  static List<BackupjobMode> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BackupjobMode>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BackupjobMode.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BackupjobMode] to String,
/// and [decode] dynamic data back to [BackupjobMode].
class BackupjobModeTypeTransformer {
  factory BackupjobModeTypeTransformer() => _instance ??= const BackupjobModeTypeTransformer._();

  const BackupjobModeTypeTransformer._();

  String encode(BackupjobMode data) => data.value;

  /// Decodes a [dynamic value][data] to a BackupjobMode.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BackupjobMode? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'full': return BackupjobMode.DefaultMode;
        case r'full': return BackupjobMode.ModeFull;
        case r'selective': return BackupjobMode.ModeSelective;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BackupjobModeTypeTransformer] instance.
  static BackupjobModeTypeTransformer? _instance;
}

