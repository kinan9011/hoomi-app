//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class FoodauditlogAction {
  /// Instantiate a new enum with the provided [value].
  const FoodauditlogAction._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ActionAdded = FoodauditlogAction._(r'added');
  static const ActionConsumed = FoodauditlogAction._(r'consumed');
  static const ActionRestocked = FoodauditlogAction._(r'restocked');
  static const ActionDeleted = FoodauditlogAction._(r'deleted');

  /// List of all possible values in this [enum][FoodauditlogAction].
  static const values = <FoodauditlogAction>[
    ActionAdded,
    ActionConsumed,
    ActionRestocked,
    ActionDeleted,
  ];

  static FoodauditlogAction? fromJson(dynamic value) => FoodauditlogActionTypeTransformer().decode(value);

  static List<FoodauditlogAction> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <FoodauditlogAction>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FoodauditlogAction.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [FoodauditlogAction] to String,
/// and [decode] dynamic data back to [FoodauditlogAction].
class FoodauditlogActionTypeTransformer {
  factory FoodauditlogActionTypeTransformer() => _instance ??= const FoodauditlogActionTypeTransformer._();

  const FoodauditlogActionTypeTransformer._();

  String encode(FoodauditlogAction data) => data.value;

  /// Decodes a [dynamic value][data] to a FoodauditlogAction.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  FoodauditlogAction? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'added': return FoodauditlogAction.ActionAdded;
        case r'consumed': return FoodauditlogAction.ActionConsumed;
        case r'restocked': return FoodauditlogAction.ActionRestocked;
        case r'deleted': return FoodauditlogAction.ActionDeleted;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [FoodauditlogActionTypeTransformer] instance.
  static FoodauditlogActionTypeTransformer? _instance;
}

