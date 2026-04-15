//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class RepoItemType {
  /// Instantiate a new enum with the provided [value].
  const RepoItemType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ItemTypeLocation = RepoItemType._(r'location');
  static const ItemTypeItem = RepoItemType._(r'item');

  /// List of all possible values in this [enum][RepoItemType].
  static const values = <RepoItemType>[
    ItemTypeLocation,
    ItemTypeItem,
  ];

  static RepoItemType? fromJson(dynamic value) => RepoItemTypeTypeTransformer().decode(value);

  static List<RepoItemType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoItemType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoItemType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RepoItemType] to String,
/// and [decode] dynamic data back to [RepoItemType].
class RepoItemTypeTypeTransformer {
  factory RepoItemTypeTypeTransformer() => _instance ??= const RepoItemTypeTypeTransformer._();

  const RepoItemTypeTypeTransformer._();

  String encode(RepoItemType data) => data.value;

  /// Decodes a [dynamic value][data] to a RepoItemType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RepoItemType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'location': return RepoItemType.ItemTypeLocation;
        case r'item': return RepoItemType.ItemTypeItem;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RepoItemTypeTypeTransformer] instance.
  static RepoItemTypeTypeTransformer? _instance;
}

