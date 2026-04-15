//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SuppliesauditlogAction {
  /// Instantiate a new enum with the provided [value].
  const SuppliesauditlogAction._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ActionAdded = SuppliesauditlogAction._(r'added');
  static const ActionConsumed = SuppliesauditlogAction._(r'consumed');
  static const ActionRestocked = SuppliesauditlogAction._(r'restocked');
  static const ActionDeleted = SuppliesauditlogAction._(r'deleted');

  /// List of all possible values in this [enum][SuppliesauditlogAction].
  static const values = <SuppliesauditlogAction>[
    ActionAdded,
    ActionConsumed,
    ActionRestocked,
    ActionDeleted,
  ];

  static SuppliesauditlogAction? fromJson(dynamic value) => SuppliesauditlogActionTypeTransformer().decode(value);

  static List<SuppliesauditlogAction> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SuppliesauditlogAction>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SuppliesauditlogAction.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SuppliesauditlogAction] to String,
/// and [decode] dynamic data back to [SuppliesauditlogAction].
class SuppliesauditlogActionTypeTransformer {
  factory SuppliesauditlogActionTypeTransformer() => _instance ??= const SuppliesauditlogActionTypeTransformer._();

  const SuppliesauditlogActionTypeTransformer._();

  String encode(SuppliesauditlogAction data) => data.value;

  /// Decodes a [dynamic value][data] to a SuppliesauditlogAction.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SuppliesauditlogAction? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'added': return SuppliesauditlogAction.ActionAdded;
        case r'consumed': return SuppliesauditlogAction.ActionConsumed;
        case r'restocked': return SuppliesauditlogAction.ActionRestocked;
        case r'deleted': return SuppliesauditlogAction.ActionDeleted;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SuppliesauditlogActionTypeTransformer] instance.
  static SuppliesauditlogActionTypeTransformer? _instance;
}

